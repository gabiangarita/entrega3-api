from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from db import client, db
import rf
import consultas

app = FastAPI(title="API Wheels Alpes - Reseñas")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"]
)

# Requerimientos funcionales RF1-RF9 (Persona 3)
app.include_router(rf.router)
# Requerimientos de consulta y analítica RFC1-RFC3, RFA1-RFA2 (Persona 2)
app.include_router(consultas.router)


@app.get("/")
def inicio():
    return {"estado": "API funcionando correctamente"}


@app.get("/ping-mongo")
def ping_mongo():
    # Verifica que la API sí llega al cluster de Atlas
    client.admin.command("ping")
    return {"mongo": "conectado", "base": db.name, "colecciones": db.list_collection_names()}
