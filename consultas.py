# Requerimientos de consulta (RFC1-RFC3) y analítica (RFA1-RFA2)
# Son las mismas consultas de la carpeta consultas/, con los parámetros
# recibidos desde APEX. Cada requerimiento usa una o varias agregaciones
# sencillas ($match, $group, $sort, $limit, $project) y la API une los resultados.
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
    # Consulta 1: top 10 por calificación promedio
    top = list(db["resenas"].aggregate([
        {"$match": filtro},
        {"$group": {"_id": {"conductor_id": "$conductor.id", "nombre": "$conductor.nombre",
                            "zona": "$conductor.zona_tarifaria"},
                    "promedio": {"$avg": "$calificacion"}, "total_resenas": {"$sum": 1}}},
        {"$sort": {"promedio": -1, "total_resenas": -1}},
        {"$limit": 10},
        {"$project": {"_id": 0, "conductor_id": "$_id.conductor_id", "nombre": "$_id.nombre",
                      "zona_tarifaria": "$_id.zona", "promedio": {"$round": ["$promedio", 2]},
                      "total_resenas": 1}}
    ]))
    # Consulta 2: viajes completados de esos conductores en el período
    viajes = {v["_id"]: v["viajes"] for v in db["recorridos"].aggregate([
        {"$match": {"estado": "completado", "fecha": {"$gte": inicio, "$lt": fin},
                    "conductor.id": {"$in": [c["conductor_id"] for c in top]}}},
        {"$group": {"_id": "$conductor.id", "viajes": {"$sum": 1}}}
    ])}
    for c in top:
        c["viajes_completados"] = viajes.get(c["conductor_id"], 0)
    return top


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
    # Consulta 1: conductores activos
    activos = list(db["recorridos"].aggregate([
        {"$match": {"conductor.universidad": universidad, "estado": "completado", "fecha": {"$gte": hace_un_anio}}},
        {"$group": {"_id": {"conductor_id": "$conductor.id", "nombre": "$conductor.nombre",
                            "zona": "$conductor.zona_tarifaria"}}},
        {"$project": {"_id": 0, "conductor_id": "$_id.conductor_id", "nombre": "$_id.nombre",
                      "zona_tarifaria": "$_id.zona"}}
    ]))
    ids = [c["conductor_id"] for c in activos]
    # Consulta 2: promedio y total de reseñas por conductor
    stats = {s["_id"]: s for s in db["resenas"].aggregate([
        {"$match": {"conductor.id": {"$in": ids}, "estado": {"$ne": "eliminada"}}},
        {"$group": {"_id": "$conductor.id", "promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1}}}
    ])}
    # Consulta 3: reseñas con respuesta por conductor
    respondidas = {s["_id"]: s["con_respuesta"] for s in db["resenas"].aggregate([
        {"$match": {"conductor.id": {"$in": ids}, "estado": {"$ne": "eliminada"}, "respuesta": {"$ne": None}}},
        {"$group": {"_id": "$conductor.id", "con_respuesta": {"$sum": 1}}}
    ])}
    # Consulta 4: promedio de cada zona tarifaria
    zonas = {z["_id"]: z["promedio_zonal"] for z in db["resenas"].aggregate([
        {"$match": {"estado": {"$ne": "eliminada"}}},
        {"$group": {"_id": "$conductor.zona_tarifaria", "promedio_zonal": {"$avg": "$calificacion"}}}
    ])}
    for c in activos:
        s = stats.get(c["conductor_id"], {"promedio": 0, "total": 0})
        c["promedio"] = round(s["promedio"], 2)
        c["total_resenas"] = s["total"]
        c["porcentaje_con_respuesta"] = porcentaje(respondidas.get(c["conductor_id"], 0), s["total"])
        c["promedio_zonal"] = round(zonas.get(c["zona_tarifaria"], 0), 2)
        c["debajo_promedio_zonal"] = c["promedio"] < c["promedio_zonal"]
    return sorted(activos, key=lambda c: -c["promedio"])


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
    escritas = list(db["resenas"].aggregate([
        {"$match": base},
        {"$group": {"_id": "$pasajero.id", "total": {"$sum": 1}, "promedio": {"$avg": "$calificacion"}}}
    ]))
    con_respuesta = list(db["resenas"].aggregate([
        {"$match": {**base, "respuesta": {"$ne": None}}},
        {"$group": {"_id": "$pasajero.id", "total": {"$sum": 1}}}
    ]))
    recibidas = list(db["calificaciones_pasajeros"].aggregate([
        {"$match": base},
        {"$group": {"_id": "$pasajero.id", "promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1}}}
    ]))
    return {
        "total_resenas_escritas": escritas[0]["total"] if escritas else 0,
        "promedio_otorgado": round(escritas[0]["promedio"], 2) if escritas else 0,
        "resenas_con_respuesta": con_respuesta[0]["total"] if con_respuesta else 0,
        "promedio_recibido": round(recibidas[0]["promedio"], 2) if recibidas else 0,
        "total_calificaciones_recibidas": recibidas[0]["total"] if recibidas else 0
    }

