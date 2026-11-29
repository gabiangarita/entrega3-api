# Requerimientos de consulta (RFC1-RFC3) y analítica (RFA1-RFA2)
# Son las mismas consultas de la carpeta consultas/, con los parámetros
# recibidos desde APEX. Se usan $match, $group, $sort, $limit, $project, $lookup y
# $unwind; cuando hay varias agregaciones, la API une los resultados.
from fastapi import APIRouter
from datetime import datetime, timedelta
from db import db, rango_fechas

router = APIRouter()


def porcentaje(parte, total):
    return round(parte * 100 / total, 1) if total else 0


@router.get("/consultas/top-conductores")
def rfc1_top_conductores(desde: str = "", hasta: str = "", zona: str = ""):
    """RFC1 - Top 10 conductores por calificación promedio en un período (filtro opcional por zona)."""
    inicio, fin = rango_fechas(desde, hasta)
    filtro = {"fecha_creacion": {"$gte": inicio, "$lt": fin}, "estado": {"$ne": "eliminada"}}
    if zona:
        filtro["conductor.zona_tarifaria"] = zona
    return list(db["resenas"].aggregate([
        {"$match": filtro},
        {"$group": {"_id": "$conductor.id", "nombre": {"$first": "$conductor.nombre"},
                    "zona_tarifaria": {"$first": "$conductor.zona_tarifaria"},
                    "promedio": {"$avg": "$calificacion"}, "total_resenas": {"$sum": 1}}},
        {"$sort": {"promedio": -1, "total_resenas": -1}},
        {"$limit": 10},
        {"$lookup": {"from": "recorridos", "localField": "_id", "foreignField": "conductor.id", "as": "viajes"}},
        {"$unwind": "$viajes"},
        {"$match": {"viajes.estado": "completado", "viajes.fecha": {"$gte": inicio, "$lt": fin}}},
        {"$group": {"_id": "$_id", "nombre": {"$first": "$nombre"}, "zona_tarifaria": {"$first": "$zona_tarifaria"},
                    "promedio": {"$first": "$promedio"}, "total_resenas": {"$first": "$total_resenas"},
                    "viajes_completados": {"$sum": 1}}},
        {"$sort": {"promedio": -1, "total_resenas": -1}},
        {"$project": {"_id": 0, "conductor_id": "$_id", "nombre": 1, "zona_tarifaria": 1,
                      "promedio": {"$round": ["$promedio", 2]}, "total_resenas": 1, "viajes_completados": 1}}
    ]))


@router.get("/consultas/evolucion/{conductor_id}")
def rfc2_evolucion(conductor_id: int, anio: int):
    """RFC2 - Calificación promedio mes a mes de un conductor en un año."""
    return list(db["resenas"].aggregate([
        {"$match": {"conductor.id": conductor_id, "estado": {"$ne": "eliminada"},
                    "fecha_creacion": {"$gte": datetime(anio, 1, 1), "$lt": datetime(anio + 1, 1, 1)}}},
        {"$group": {"_id": {"mes": {"$month": "$fecha_creacion"}},
                    "promedio": {"$avg": "$calificacion"}, "total_resenas": {"$sum": 1}}},
        {"$project": {"_id": 0, "mes": "$_id.mes", "promedio": {"$round": ["$promedio", 2]}, "total_resenas": 1}},
        {"$sort": {"mes": 1}}
    ]))


@router.get("/consultas/universidad")
def rfc3_comparativo_universidad(universidad: str):
    """RFC3 - Conductores activos (recorrido completado en los últimos 12 meses) de una universidad."""
    hace_un_anio = datetime.now() - timedelta(days=365)
    # Consulta 1: conductores activos + $lookup a sus reseñas (promedio y total)
    conductores = list(db["recorridos"].aggregate([
        {"$match": {"conductor.universidad": universidad, "estado": "completado", "fecha": {"$gte": hace_un_anio}}},
        {"$group": {"_id": "$conductor.id", "nombre": {"$first": "$conductor.nombre"},
                    "zona_tarifaria": {"$first": "$conductor.zona_tarifaria"}}},
        {"$lookup": {"from": "resenas", "localField": "_id", "foreignField": "conductor.id", "as": "resenas"}},
        {"$unwind": "$resenas"},
        {"$match": {"resenas.estado": {"$ne": "eliminada"}}},
        {"$group": {"_id": "$_id", "nombre": {"$first": "$nombre"}, "zona_tarifaria": {"$first": "$zona_tarifaria"},
                    "promedio": {"$avg": "$resenas.calificacion"}, "total_resenas": {"$sum": 1}}},
        {"$project": {"_id": 0, "conductor_id": "$_id", "nombre": 1, "zona_tarifaria": 1,
                      "promedio": {"$round": ["$promedio", 2]}, "total_resenas": 1}},
        {"$sort": {"promedio": -1}}
    ]))
    # Consulta 2: reseñas con respuesta por conductor
    respondidas = {s["_id"]: s["con_respuesta"] for s in db["resenas"].aggregate([
        {"$match": {"conductor.universidad": universidad, "estado": {"$ne": "eliminada"}, "respuesta": {"$ne": None}}},
        {"$group": {"_id": "$conductor.id", "con_respuesta": {"$sum": 1}}}
    ])}
    # Consulta 3: promedio de cada zona tarifaria
    zonas = {z["_id"]: z["promedio_zonal"] for z in db["resenas"].aggregate([
        {"$match": {"estado": {"$ne": "eliminada"}}},
        {"$group": {"_id": "$conductor.zona_tarifaria", "promedio_zonal": {"$avg": "$calificacion"}}}
    ])}
    for c in conductores:
        c["porcentaje_con_respuesta"] = porcentaje(respondidas.get(c["conductor_id"], 0), c["total_resenas"])
        c["promedio_zonal"] = round(zonas.get(c["zona_tarifaria"], 0), 2)
        c["debajo_promedio_zonal"] = c["promedio"] < c["promedio_zonal"]
    return conductores


@router.get("/analitica/conductor/{conductor_id}")
def rfa1_tablero_conductor(conductor_id: int, desde: str = "", hasta: str = ""):
    """RFA1 - Tablero de reputación del conductor."""
    inicio, fin = rango_fechas(desde, hasta)
    base = {"conductor.id": conductor_id, "fecha_creacion": {"$gte": inicio, "$lt": fin}}
    promedio = list(db["resenas"].aggregate([
        {"$match": {**base, "estado": {"$ne": "eliminada"}}},
        {"$group": {"_id": "$conductor.id", "promedio": {"$avg": "$calificacion"}}}
    ]))
    por_estado = {e["_id"]: e["total"] for e in db["resenas"].aggregate([
        {"$match": base},
        {"$group": {"_id": "$estado", "total": {"$sum": 1}}}
    ])}
    respondidas = list(db["resenas"].aggregate([
        {"$match": {**base, "respuesta": {"$ne": None}}},
        {"$group": {"_id": "$conductor.id", "respondidas": {"$sum": 1}}}
    ]))
    evolucion = list(db["resenas"].aggregate([
        {"$match": {**base, "estado": {"$ne": "eliminada"}}},
        {"$group": {"_id": {"anio": {"$year": "$fecha_creacion"}, "mes": {"$month": "$fecha_creacion"}},
                    "promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1}}},
        {"$project": {"_id": 0, "anio": "$_id.anio", "mes": "$_id.mes",
                      "promedio": {"$round": ["$promedio", 2]}, "total": 1}},
        {"$sort": {"anio": 1, "mes": 1}}
    ]))
    for e in evolucion:
        e["mes"] = f"{e.pop('anio')}-{e['mes']:02d}"
    total = sum(por_estado.values())
    return {
        "calificacion_promedio": round(promedio[0]["promedio"], 2) if promedio else 0,
        "total_resenas": total,
        "porcentaje_respondidas": porcentaje(respondidas[0]["respondidas"] if respondidas else 0, total),
        "resenas_eliminadas": por_estado.get("eliminada", 0),
        "evolucion": evolucion
    }


@router.get("/analitica/pasajero/{pasajero_id}")
def rfa2_tablero_pasajero(pasajero_id: int, desde: str = "", hasta: str = ""):
    """RFA2 - Tablero de reputación del pasajero."""
    inicio, fin = rango_fechas(desde, hasta)
    base = {"pasajero.id": pasajero_id, "fecha_creacion": {"$gte": inicio, "$lt": fin}}
    # Consulta 1: reseñas escritas + $lookup a las calificaciones recibidas
    resumen = list(db["resenas"].aggregate([
        {"$match": base},
        {"$group": {"_id": "$pasajero.id", "total_resenas_escritas": {"$sum": 1},
                    "promedio_otorgado": {"$avg": "$calificacion"}}},
        {"$lookup": {"from": "calificaciones_pasajeros", "localField": "_id",
                     "foreignField": "pasajero.id", "as": "recibidas"}},
        {"$unwind": "$recibidas"},
        {"$match": {"recibidas.fecha_creacion": {"$gte": inicio, "$lt": fin}}},
        {"$group": {"_id": "$_id", "total_resenas_escritas": {"$first": "$total_resenas_escritas"},
                    "promedio_otorgado": {"$first": "$promedio_otorgado"},
                    "promedio_recibido": {"$avg": "$recibidas.calificacion"},
                    "total_calificaciones_recibidas": {"$sum": 1}}}
    ]))
    # Consulta 2: reseñas con respuesta
    con_respuesta = list(db["resenas"].aggregate([
        {"$match": {**base, "respuesta": {"$ne": None}}},
        {"$group": {"_id": "$pasajero.id", "total": {"$sum": 1}}}
    ]))
    r = resumen[0] if resumen else {}
    return {
        "total_resenas_escritas": r.get("total_resenas_escritas", 0),
        "promedio_otorgado": round(r.get("promedio_otorgado", 0), 2),
        "resenas_con_respuesta": con_respuesta[0]["total"] if con_respuesta else 0,
        "promedio_recibido": round(r.get("promedio_recibido", 0), 2),
        "total_calificaciones_recibidas": r.get("total_calificaciones_recibidas", 0)
    }


