# Requerimientos de consulta (RFC1-RFC3) y analítica (RFA1-RFA2)
# Son los mismos pipelines de la carpeta consultas/, con los parámetros
# recibidos desde APEX.
from fastapi import APIRouter
from datetime import datetime, timedelta
from db import db, rango_fechas

router = APIRouter()

NO_ELIMINADA = {"$ne": "eliminada"}


def porcentaje(parte, total):
    return {"$cond": [{"$gt": [{"$ifNull": [total, 0]}, 0]},
                      {"$round": [{"$multiply": [{"$divide": [parte, total]}, 100]}, 1]}, 0]}


@router.get("/consultas/top-conductores")
def rfc1_top_conductores(desde: str = "", hasta: str = "", zona: str = ""):
    """RFC1 - Top 10 conductores por calificación promedio en un período (filtro opcional por zona)."""
    inicio, fin = rango_fechas(desde, hasta)
    filtro = {"fecha_creacion": {"$gte": inicio, "$lt": fin}, "estado": NO_ELIMINADA}
    if zona:
        filtro["conductor.zona_tarifaria"] = zona
    pipeline = [
        {"$match": filtro},
        {"$group": {"_id": "$conductor.id", "nombre": {"$first": "$conductor.nombre"},
                    "zona_tarifaria": {"$first": "$conductor.zona_tarifaria"},
                    "promedio": {"$avg": "$calificacion"}, "total_resenas": {"$sum": 1}}},
        {"$sort": {"promedio": -1, "total_resenas": -1}},
        {"$limit": 10},
        {"$lookup": {"from": "recorridos", "let": {"cid": "$_id"}, "pipeline": [
            {"$match": {"$expr": {"$and": [
                {"$eq": ["$conductor.id", "$$cid"]}, {"$eq": ["$estado", "completado"]},
                {"$gte": ["$fecha", inicio]}, {"$lt": ["$fecha", fin]}]}}},
            {"$count": "n"}], "as": "viajes"}},
        {"$project": {"_id": 0, "conductor_id": "$_id", "nombre": 1, "zona_tarifaria": 1,
                      "promedio": {"$round": ["$promedio", 2]}, "total_resenas": 1,
                      "viajes_completados": {"$ifNull": [{"$first": "$viajes.n"}, 0]}}}
    ]
    return list(db["resenas"].aggregate(pipeline))


@router.get("/consultas/evolucion/{conductor_id}")
def rfc2_evolucion(conductor_id: int, anio: int):
    """RFC2 - Calificación promedio mes a mes de un conductor en un año."""
    pipeline = [
        {"$match": {"conductor.id": conductor_id, "estado": NO_ELIMINADA,
                    "fecha_creacion": {"$gte": datetime(anio, 1, 1), "$lt": datetime(anio + 1, 1, 1)}}},
        {"$group": {"_id": {"$month": "$fecha_creacion"},
                    "promedio": {"$avg": "$calificacion"}, "total_resenas": {"$sum": 1}}},
        {"$sort": {"_id": 1}},
        {"$project": {"_id": 0, "mes": "$_id", "promedio": {"$round": ["$promedio", 2]}, "total_resenas": 1}}
    ]
    return list(db["resenas"].aggregate(pipeline))


@router.get("/consultas/universidad")
def rfc3_comparativo_universidad(universidad: str):
    """RFC3 - Conductores activos (recorrido completado en los últimos 12 meses) de una universidad."""
    hace_un_anio = datetime.now() - timedelta(days=365)
    pipeline = [
        {"$match": {"conductor.universidad": universidad, "estado": "completado", "fecha": {"$gte": hace_un_anio}}},
        {"$group": {"_id": "$conductor.id", "nombre": {"$first": "$conductor.nombre"},
                    "zona_tarifaria": {"$first": "$conductor.zona_tarifaria"}}},
        {"$lookup": {"from": "resenas", "let": {"cid": "$_id"}, "pipeline": [
            {"$match": {"$expr": {"$and": [{"$eq": ["$conductor.id", "$$cid"]}, {"$ne": ["$estado", "eliminada"]}]}}},
            {"$group": {"_id": None, "promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1},
                        "con_respuesta": {"$sum": {"$cond": [{"$ifNull": ["$respuesta", False]}, 1, 0]}}}}],
            "as": "stats"}},
        {"$lookup": {"from": "resenas", "let": {"zona": "$zona_tarifaria"}, "pipeline": [
            {"$match": {"$expr": {"$and": [{"$eq": ["$conductor.zona_tarifaria", "$$zona"]},
                                           {"$ne": ["$estado", "eliminada"]}]}}},
            {"$group": {"_id": None, "promedio": {"$avg": "$calificacion"}}}], "as": "zona"}},
        {"$set": {"stats": {"$first": "$stats"}, "promedio_zonal": {"$first": "$zona.promedio"}}},
        {"$project": {"_id": 0, "conductor_id": "$_id", "nombre": 1, "zona_tarifaria": 1,
                      "promedio": {"$round": [{"$ifNull": ["$stats.promedio", 0]}, 2]},
                      "total_resenas": {"$ifNull": ["$stats.total", 0]},
                      "porcentaje_con_respuesta": porcentaje("$stats.con_respuesta", "$stats.total"),
                      "promedio_zonal": {"$round": ["$promedio_zonal", 2]},
                      "debajo_promedio_zonal": {"$lt": [{"$ifNull": ["$stats.promedio", 0]}, "$promedio_zonal"]}}},
        {"$sort": {"promedio": -1}}
    ]
    return list(db["recorridos"].aggregate(pipeline))


@router.get("/analitica/conductor/{conductor_id}")
def rfa1_tablero_conductor(conductor_id: int, desde: str = "", hasta: str = ""):
    """RFA1 - Tablero de reputación del conductor."""
    inicio, fin = rango_fechas(desde, hasta)
    pipeline = [
        {"$match": {"conductor.id": conductor_id, "fecha_creacion": {"$gte": inicio, "$lt": fin}}},
        {"$facet": {
            "resumen": [{"$group": {
                "_id": None, "total_recibidas": {"$sum": 1},
                "eliminadas": {"$sum": {"$cond": [{"$eq": ["$estado", "eliminada"]}, 1, 0]}},
                "respondidas": {"$sum": {"$cond": [{"$ifNull": ["$respuesta", False]}, 1, 0]}},
                "promedio": {"$avg": {"$cond": [{"$ne": ["$estado", "eliminada"]}, "$calificacion", None]}}}}],
            "evolucion": [
                {"$match": {"estado": NO_ELIMINADA}},
                {"$group": {"_id": {"$dateToString": {"format": "%Y-%m", "date": "$fecha_creacion"}},
                            "promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1}}},
                {"$sort": {"_id": 1}},
                {"$project": {"_id": 0, "mes": "$_id", "promedio": {"$round": ["$promedio", 2]}, "total": 1}}]
        }},
        {"$set": {"resumen": {"$first": "$resumen"}}},
        {"$project": {"_id": 0,
                      "calificacion_promedio": {"$round": [{"$ifNull": ["$resumen.promedio", 0]}, 2]},
                      "total_resenas": {"$ifNull": ["$resumen.total_recibidas", 0]},
                      "porcentaje_respondidas": porcentaje("$resumen.respondidas", "$resumen.total_recibidas"),
                      "resenas_eliminadas": {"$ifNull": ["$resumen.eliminadas", 0]},
                      "evolucion": 1}}
    ]
    return list(db["resenas"].aggregate(pipeline))[0]


@router.get("/analitica/pasajero/{pasajero_id}")
def rfa2_tablero_pasajero(pasajero_id: int, desde: str = "", hasta: str = ""):
    """RFA2 - Tablero de reputación del pasajero."""
    inicio, fin = rango_fechas(desde, hasta)
    pipeline = [
        {"$match": {"pasajero.id": pasajero_id, "fecha_creacion": {"$gte": inicio, "$lt": fin}}},
        {"$facet": {"escritas": [{"$group": {
            "_id": None, "total": {"$sum": 1}, "promedio_otorgado": {"$avg": "$calificacion"},
            "con_respuesta": {"$sum": {"$cond": [{"$ifNull": ["$respuesta", False]}, 1, 0]}}}}]}},
        {"$lookup": {"from": "calificaciones_pasajeros", "pipeline": [
            {"$match": {"pasajero.id": pasajero_id, "fecha_creacion": {"$gte": inicio, "$lt": fin}}},
            {"$group": {"_id": None, "promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1}}}],
            "as": "recibidas"}},
        {"$set": {"escritas": {"$first": "$escritas"}, "recibidas": {"$first": "$recibidas"}}},
        {"$project": {"_id": 0,
                      "total_resenas_escritas": {"$ifNull": ["$escritas.total", 0]},
                      "promedio_otorgado": {"$round": [{"$ifNull": ["$escritas.promedio_otorgado", 0]}, 2]},
                      "resenas_con_respuesta": {"$ifNull": ["$escritas.con_respuesta", 0]},
                      "promedio_recibido": {"$round": [{"$ifNull": ["$recibidas.promedio", 0]}, 2]},
                      "total_calificaciones_recibidas": {"$ifNull": ["$recibidas.total", 0]}}}
    ]
    return list(db["resenas"].aggregate(pipeline))[0]
