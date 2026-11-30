# Wheels Alpes - Entrega 3 (NoSQL)

ISIS1511 - Sistemas Transaccionales. Universidad de los Andes.

**Integrantes:** Esteban Castañeda, Gabriela Angarita, Daniel Martínez

Módulo de reseñas y calificaciones de Wheels Alpes. Los datos están en MongoDB Atlas y se integran con la aplicación de Oracle APEX por medio de una API REST en FastAPI desplegada en Render.

**Arquitectura:** Oracle APEX (páginas con JavaScript `fetch`) → API FastAPI en Render → MongoDB Atlas (base `wheels_alpes`)

- API: https://entrega3-api.onrender.com
- Documentación de los endpoints: https://entrega3-api.onrender.com/docs

## Colecciones

- `recorridos`: viajes, con el conductor como referencia extendida y los pasajeros embebidos.
- `resenas`: reseñas de pasajeros a conductores (RF1-RF5, RF7-RF9). La respuesta del conductor y la eliminación van embebidas.
- `calificaciones_pasajeros`: calificaciones de conductores a pasajeros (RF6).

## Carpetas

| Carpeta | Contenido |
|---|---|
| `docs/` | Informe de la entrega en PDF y capturas |
| raíz (`main.py`, `db.py`, `rf.py`, `consultas.py`, `requirements.txt`) | Código de la API que corre en Render (endpoints de RF1-RF9, RFC1-RFC3 y RFA1-RFA2) |
| `scripts/` | Creación de colecciones con validadores, población de datos y prueba de validación |
| `consultas/` | Sentencias de agregación de RFC1-RFC3 y RFA1-RFA2 para correr en mongosh |
| `apex/` | Export de la aplicación de APEX (`.sql`) y el código de cada página |

## Cómo ejecutar

1. En mongosh: `scripts/01_crear_colecciones.js`, después `scripts/02_poblar_datos.js` y por último `scripts/03_prueba_validacion.js`.
2. API: `pip install -r requirements.txt` y luego `uvicorn main:app`, con las variables de entorno `MONGO_URI` y `DB_NAME=wheels_alpes`.
3. APEX: importar el `.sql` de la carpeta `apex/` desde App Builder → Import.
