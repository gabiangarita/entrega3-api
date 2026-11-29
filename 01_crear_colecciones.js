db = db.getSiblingDB("wheels_alpes");

db.createCollection("recorridos", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["_id", "conductor", "pasajeros", "fecha", "estado"],
            properties: {
                _id: { bsonType: "int" },
                vehiculo_id: { bsonType: "int" },
                conductor: {
                    bsonType: "object",
                    required: ["id", "nombre", "universidad", "zona_tarifaria"],
                    properties: {
                        id: { bsonType: "int" },
                        nombre: { bsonType: "string" },
                        universidad: { bsonType: "string" },
                        zona_tarifaria: { bsonType: "string" }
                    }
                },
                pasajeros: {
                    bsonType: "array",
                    minItems: 1,
                    maxItems: 6,
                    items: {
                        bsonType: "object",
                        required: ["id", "nombre"],
                        properties: {
                            id: { bsonType: "int" },
                            nombre: { bsonType: "string" }
                        }
                    }
                },
                fecha: { bsonType: "date" },
                estado: {
                    enum: ["completado", "cancelado", "en_curso"]
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});


db.createCollection("resenas", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: [
                "recorrido_id", "conductor", "pasajero",
                "calificacion", "comentario", "fecha_creacion",
                "estado", "utilidad"
            ],
            properties: {
                recorrido_id: { bsonType: "int" },
                conductor: {
                    bsonType: "object",
                    required: ["id", "nombre", "universidad", "zona_tarifaria"],
                    properties: {
                        id: { bsonType: "int" },
                        nombre: { bsonType: "string" },
                        universidad: { bsonType: "string" },
                        zona_tarifaria: { bsonType: "string" }
                    }
                },
                pasajero: {
                    bsonType: "object",
                    required: ["id", "nombre"],
                    properties: {
                        id: { bsonType: "int" },
                        nombre: { bsonType: "string" }
                    }
                },
                calificacion: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 5
                },
                comentario: {
                    bsonType: "string",
                    minLength: 1,
                    maxLength: 1000
                },
                fecha_creacion: { bsonType: "date" },
                fecha_modificacion: { bsonType: "date" },
                estado: {
                    enum: ["publicada", "eliminada", "destacada"]
                },
                utilidad: {
                    bsonType: "int",
                    minimum: 0
                },
                respuesta: {
                    bsonType: "object",
                    required: ["texto", "fecha"],
                    properties: {
                        texto: {
                            bsonType: "string",
                            minLength: 1
                        },
                        fecha: { bsonType: "date" }
                    }
                },
                eliminacion: {
                    bsonType: "object",
                    required: ["por", "fecha"],
                    properties: {
                        por: { enum: ["pasajero", "conductor"] },
                        fecha: { bsonType: "date" },
                        motivo: { bsonType: "string" }
                    }
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});


db.createCollection("calificaciones_pasajeros", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: [
                "recorrido_id", "conductor", "pasajero",
                "calificacion", "fecha_creacion"
            ],
            properties: {
                recorrido_id: { bsonType: "int" },
                conductor: {
                    bsonType: "object",
                    required: ["id", "nombre"],
                    properties: {
                        id: { bsonType: "int" },
                        nombre: { bsonType: "string" }
                    }
                },
                pasajero: {
                    bsonType: "object",
                    required: ["id", "nombre"],
                    properties: {
                        id: { bsonType: "int" },
                        nombre: { bsonType: "string" }
                    }
                },
                calificacion: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 5
                },
                comentario: {
                    bsonType: "string",
                    maxLength: 300
                },
                fecha_creacion: { bsonType: "date" }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});


db.resenas.createIndex(
    { recorrido_id: 1, "pasajero.id": 1 },
    { unique: true, name: "una_resena_por_recorrido" }
);

db.resenas.createIndex(
    { "conductor.id": 1, fecha_creacion: -1 }
);

db.resenas.createIndex(
    { "pasajero.id": 1, fecha_creacion: -1 }
);


db.calificaciones_pasajeros.createIndex(
    { recorrido_id: 1, "pasajero.id": 1 },
    { unique: true, name: "una_calificacion_por_recorrido" }
);

db.calificaciones_pasajeros.createIndex(
    { "pasajero.id": 1 }
);


db.recorridos.createIndex(
    { "conductor.id": 1, fecha: -1 }
);

db.recorridos.createIndex(
    { "pasajeros.id": 1 }
);


print("Colecciones creadas: " + db.getCollectionNames().join(", "));