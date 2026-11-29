from pymongo import MongoClient
from bson import ObjectId
from datetime import datetime, timedelta
from fastapi import HTTPException
import os

# La URI y el nombre de la base se leen de variables de entorno (se configuran en Render)
client = MongoClient(os.environ["MONGO_URI"])
db = client[os.environ.get("DB_NAME", "wheels_alpes")]


def limpiar(doc):
    """Convierte el ObjectId a texto para poder devolver el documento como JSON."""
    if doc and "_id" in doc and isinstance(doc["_id"], ObjectId):
        doc["_id"] = str(doc["_id"])
    return doc


def a_object_id(texto):
    try:
        return ObjectId(texto)
    except Exception:
        raise HTTPException(status_code=400, detail="Id de reseña inválido")


def rango_fechas(desde: str, hasta: str):
    """Convierte 'AAAA-MM-DD' en fechas. 'hasta' incluye todo ese día."""
    inicio = datetime.strptime(desde, "%Y-%m-%d") if desde else datetime(2000, 1, 1)
    fin = (datetime.strptime(hasta, "%Y-%m-%d") + timedelta(days=1)) if hasta else datetime(2100, 1, 1)
    return inicio, fin
