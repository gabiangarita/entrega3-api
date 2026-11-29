# Requerimientos funcionales RF1 a RF9
from fastapi import APIRouter, HTTPException
from pymongo.errors import DuplicateKeyError, WriteError
from datetime import datetime
from db import db, limpiar, a_object_id

router = APIRouter()


def validar_calificacion(valor):
    if not isinstance(valor, int) or valor < 1 or valor > 5:
        raise HTTPException(status_code=400, detail="La calificación debe ser un número entero de 1 a 5")


def recorrido_compartido(recorrido_id: int, conductor_id: int = None, pasajero_id: int = None):
    """Regla de negocio de RF1 y RF6: el recorrido existe, está completado
    y en él participaron el conductor y el pasajero."""
    recorrido = db["recorridos"].find_one({"_id": recorrido_id})
    if not recorrido:
        raise HTTPException(status_code=404, detail="El recorrido no existe")
    if recorrido["estado"] != "completado":
        raise HTTPException(status_code=400, detail="El recorrido no está completado")
    if conductor_id is not None and recorrido["conductor"]["id"] != conductor_id:
        raise HTTPException(status_code=403, detail="El conductor no participó en este recorrido")
    pasajero = next((p for p in recorrido["pasajeros"] if p["id"] == pasajero_id), None)
    if pasajero is None:
        raise HTTPException(status_code=403, detail="El pasajero no participó en este recorrido")
    return recorrido, pasajero


# ---------------- Apoyo para las listas de APEX ----------------

@router.get("/pasajeros/{pasajero_id}/recorridos-sin-resena")
def recorridos_sin_resena(pasajero_id: int):
    """Recorridos completados del pasajero que todavía no ha reseñado (para RF1)."""
    ya = [r["recorrido_id"] for r in db["resenas"].find({"pasajero.id": pasajero_id}, {"recorrido_id": 1})]
    recorridos = db["recorridos"].find(
        {"pasajeros.id": pasajero_id, "estado": "completado", "_id": {"$nin": ya}},
        {"conductor": 1, "fecha": 1}
    ).sort("fecha", -1)
    return [{"recorrido_id": r["_id"], "conductor_id": r["conductor"]["id"],
             "conductor": r["conductor"]["nombre"], "fecha": r["fecha"]} for r in recorridos]


@router.get("/conductores/{conductor_id}/pasajeros-sin-calificar")
def pasajeros_sin_calificar(conductor_id: int):
    """Pares (recorrido, pasajero) que el conductor aún no ha calificado (para RF6)."""
    ya = {(c["recorrido_id"], c["pasajero"]["id"]) for c in
          db["calificaciones_pasajeros"].find({"conductor.id": conductor_id}, {"recorrido_id": 1, "pasajero.id": 1})}
    salida = []
    for r in db["recorridos"].find({"conductor.id": conductor_id, "estado": "completado"}).sort("fecha", -1):
        for p in r["pasajeros"]:
            if (r["_id"], p["id"]) not in ya:
                salida.append({"recorrido_id": r["_id"], "pasajero_id": p["id"],
                               "pasajero": p["nombre"], "fecha": r["fecha"]})
    return salida


# ---------------- Pasajero ----------------

@router.post("/resenas")
def crear_resena(datos: dict):
    """RF1 - Crear reseña. Body: {recorrido_id, pasajero_id, calificacion, comentario}"""
    validar_calificacion(datos.get("calificacion"))
    comentario = (datos.get("comentario") or "").strip()
    if not comentario:
        raise HTTPException(status_code=400, detail="El comentario es obligatorio")
    recorrido, pasajero = recorrido_compartido(int(datos["recorrido_id"]), pasajero_id=int(datos["pasajero_id"]))
    resena = {
        "recorrido_id": recorrido["_id"],
        "conductor": recorrido["conductor"],          # referencia extendida
        "pasajero": pasajero,                          # referencia extendida (nombre para RF4)
        "calificacion": datos["calificacion"],
        "comentario": comentario,
        "fecha_creacion": datetime.now(),
        "estado": "publicada",
        "utilidad": 0
    }
    try:
        resultado = db["resenas"].insert_one(resena)
    except DuplicateKeyError:
        raise HTTPException(status_code=409, detail="Ya reseñaste este recorrido")
    except WriteError as e:
        raise HTTPException(status_code=400, detail=f"No cumple el esquema: {e}")
    return {"mensaje": "Reseña creada", "id": str(resultado.inserted_id)}


@router.put("/resenas/{resena_id}")
def editar_resena(resena_id: str, datos: dict):
    """RF2 - Editar reseña. Body: {pasajero_id, calificacion, comentario}"""
    validar_calificacion(datos.get("calificacion"))
    comentario = (datos.get("comentario") or "").strip()
    if not comentario:
        raise HTTPException(status_code=400, detail="El comentario es obligatorio")
    resena = db["resenas"].find_one({"_id": a_object_id(resena_id)})
    if not resena or resena["pasajero"]["id"] != int(datos["pasajero_id"]):
        raise HTTPException(status_code=404, detail="Reseña no encontrada")
    if resena["estado"] == "eliminada":
        raise HTTPException(status_code=400, detail="La reseña fue eliminada y ya no se puede editar")
    db["resenas"].update_one({"_id": resena["_id"]}, {"$set": {
        "calificacion": datos["calificacion"], "comentario": comentario, "fecha_modificacion": datetime.now()}})
    return {"mensaje": "Reseña actualizada"}


@router.delete("/resenas/{resena_id}")
def eliminar_resena_pasajero(resena_id: str, pasajero_id: int):
    """RF3 - El pasajero elimina su reseña (se marca como eliminada y deja de verse en el perfil)."""
    resultado = db["resenas"].update_one(
        {"_id": a_object_id(resena_id), "pasajero.id": pasajero_id, "estado": {"$ne": "eliminada"}},
        {"$set": {"estado": "eliminada", "eliminacion": {"por": "pasajero", "fecha": datetime.now()}}})
    if resultado.matched_count == 0:
        raise HTTPException(status_code=404, detail="Reseña no encontrada o ya eliminada")
    return {"mensaje": "Reseña eliminada"}


@router.get("/conductores/{conductor_id}/resenas")
def resenas_publicas(conductor_id: int, orden: str = "fecha", pagina: int = 1, tamano: int = 5):
    """RF4 - Reseñas publicadas de un conductor, ordenadas por fecha o utilidad y paginadas."""
    filtro = {"conductor.id": conductor_id, "estado": {"$ne": "eliminada"}}
    campo = "utilidad" if orden == "utilidad" else "fecha_creacion"
    total = db["resenas"].count_documents(filtro)
    cursor = db["resenas"].find(filtro, {
        "fecha_creacion": 1, "calificacion": 1, "comentario": 1, "pasajero.nombre": 1,
        "respuesta": 1, "utilidad": 1, "estado": 1
    }).sort([(campo, -1), ("_id", -1)]).skip((pagina - 1) * tamano).limit(tamano)
    return {"total": total, "pagina": pagina, "paginas": max(1, -(-total // tamano)),
            "resenas": [limpiar(r) for r in cursor]}


@router.post("/resenas/{resena_id}/util")
def marcar_util(resena_id: str):
    """Suma un voto de utilidad (sirve para ordenar por utilidad en RF4)."""
    resena = db["resenas"].find_one({"_id": a_object_id(resena_id)}, {"utilidad": 1})
    if not resena:
        raise HTTPException(status_code=404, detail="Reseña no encontrada")
    db["resenas"].update_one({"_id": resena["_id"]}, {"$set": {"utilidad": resena["utilidad"] + 1}})
    return {"mensaje": "Gracias por tu voto"}


@router.get("/pasajeros/{pasajero_id}/resenas")
def historial_pasajero(pasajero_id: int):
    """RF5 - Todas las reseñas escritas por el pasajero, con su estado y si tienen respuesta."""
    cursor = db["resenas"].find({"pasajero.id": pasajero_id}).sort("fecha_creacion", -1)
    salida = []
    for r in cursor:
        salida.append({
            "_id": str(r["_id"]), "recorrido_id": r["recorrido_id"], "conductor": r["conductor"]["nombre"],
            "fecha_creacion": r["fecha_creacion"], "calificacion": r["calificacion"],
            "comentario": r["comentario"],
            "estado": r["estado"], "tiene_respuesta": "respuesta" in r,
            "respuesta": r.get("respuesta", {}).get("texto"),
            "eliminada_por": r.get("eliminacion", {}).get("por")
        })
    return salida


# ---------------- Conductor ----------------

@router.post("/calificaciones-pasajeros")
def calificar_pasajero(datos: dict):
    """RF6 - Body: {recorrido_id, conductor_id, pasajero_id, calificacion, comentario (opcional)}"""
    validar_calificacion(datos.get("calificacion"))
    recorrido, pasajero = recorrido_compartido(int(datos["recorrido_id"]),
                                               conductor_id=int(datos["conductor_id"]),
                                               pasajero_id=int(datos["pasajero_id"]))
    calificacion = {
        "recorrido_id": recorrido["_id"],
        "conductor": {"id": recorrido["conductor"]["id"], "nombre": recorrido["conductor"]["nombre"]},
        "pasajero": pasajero,
        "calificacion": datos["calificacion"],
        "fecha_creacion": datetime.now()
    }
    comentario = (datos.get("comentario") or "").strip()
    if comentario:
        calificacion["comentario"] = comentario
    try:
        db["calificaciones_pasajeros"].insert_one(calificacion)
    except DuplicateKeyError:
        raise HTTPException(status_code=409, detail="Ya calificaste a este pasajero en este recorrido")
    return {"mensaje": "Calificación registrada"}


@router.get("/pasajeros/{pasajero_id}/calificaciones")
def perfil_publico_pasajero(pasajero_id: int):
    """RF6 - Calificaciones visibles en el perfil público del pasajero."""
    cursor = db["calificaciones_pasajeros"].find({"pasajero.id": pasajero_id}).sort("fecha_creacion", -1)
    lista = [limpiar(c) for c in cursor]
    promedio = round(sum(c["calificacion"] for c in lista) / len(lista), 2) if lista else None
    return {"promedio": promedio, "total": len(lista), "calificaciones": lista}


@router.put("/resenas/{resena_id}/respuesta")
def responder_resena(resena_id: str, datos: dict):
    """RF7 - Agregar o editar la respuesta oficial. Body: {conductor_id, texto}"""
    texto = (datos.get("texto") or "").strip()
    if not texto:
        raise HTTPException(status_code=400, detail="La respuesta no puede estar vacía")
    resultado = db["resenas"].update_one(
        {"_id": a_object_id(resena_id), "conductor.id": int(datos["conductor_id"])},
        {"$set": {"respuesta": {"texto": texto, "fecha": datetime.now()}}})
    if resultado.matched_count == 0:
        raise HTTPException(status_code=404, detail="Reseña no encontrada en tu perfil")
    return {"mensaje": "Respuesta guardada"}


@router.put("/resenas/{resena_id}/eliminar-conductor")
def eliminar_resena_conductor(resena_id: str, datos: dict):
    """RF8 - El conductor elimina una reseña por violar las políticas. Queda la marca de tiempo.
    Body: {conductor_id, motivo}"""
    resultado = db["resenas"].update_one(
        {"_id": a_object_id(resena_id), "conductor.id": int(datos["conductor_id"]), "estado": {"$ne": "eliminada"}},
        {"$set": {"estado": "eliminada", "eliminacion": {
            "por": "conductor", "fecha": datetime.now(),
            "motivo": datos.get("motivo") or "Viola las políticas de convivencia digital"}}})
    if resultado.matched_count == 0:
        raise HTTPException(status_code=404, detail="Reseña no encontrada o ya eliminada")
    return {"mensaje": "Reseña eliminada"}


@router.get("/conductores/{conductor_id}/resenas-recibidas")
def historial_conductor(conductor_id: int, orden: str = "fecha"):
    """RF9 - Todas las reseñas recibidas (cualquier estado), ordenadas por fecha o calificación."""
    campo = "calificacion" if orden == "calificacion" else "fecha_creacion"
    cursor = db["resenas"].find({"conductor.id": conductor_id}).sort([(campo, -1), ("fecha_creacion", -1)])
    salida = []
    for r in cursor:
        salida.append({
            "_id": str(r["_id"]), "pasajero": r["pasajero"]["nombre"], "fecha_creacion": r["fecha_creacion"],
            "calificacion": r["calificacion"], "comentario": r["comentario"], "estado": r["estado"],
            "respondida": "respuesta" in r, "respuesta": r.get("respuesta", {}).get("texto"),
            "fecha_eliminacion": r.get("eliminacion", {}).get("fecha")
        })
    return salida


