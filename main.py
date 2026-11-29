from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pymongo import MongoClient
from datetime import datetime
import os

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"]
)

# La URI y el nombre de la base se leen de variables de entorno (se configuran en Render)
client = MongoClient(os.environ["MONGO_URI"])
db = client[os.environ.get("DB_NAME", "wheels_alpes")]


@app.get("/")
def inicio():
    return {"estado": "API funcionando correctamente"}


@app.get("/ping-mongo")
def ping_mongo():
    # Verifica que la API sí llega al cluster de Atlas
    client.admin.command("ping")
    return {"mongo": "conectado", "base": db.name, "colecciones": db.list_collection_names()}


# Endpoints de prueba de la conexión. Los definitivos se ajustan
# cuando esté el modelo de datos (nombres de colecciones y campos).
@app.get("/conductores/{conductor_id}/resenas")
def get_resenas_conductor(conductor_id: int):
    resenas = list(db["resenas"].find({"conductor_id": conductor_id}, {"_id": 0}))
    return resenas


@app.post("/conductores/{conductor_id}/resenas")
def post_resena_prueba(conductor_id: int, datos: dict):
    datos["conductor_id"] = conductor_id
    datos["fecha_creacion"] = datetime.now().isoformat()
    db["resenas"].insert_one(datos)
    return {"mensaje": "Reseña guardada"}
