// =============================================================
// Wheels Alpes - Entrega 3
// 03: Escenario de prueba 1 - inserciones que NO cumplen el esquema
// de validación de la colección "resenas" (RF1 y RF2).
// Cada caso debe fallar con "Document failed validation".
// =============================================================

db = db.getSiblingDB("wheels_alpes");

function probar(nombre, accion) {
  try {
    accion();
    print("❌ " + nombre + ": SE INSERTÓ (el esquema no lo detectó)");
  } catch (e) {
    print("✅ " + nombre + ": rechazado -> " + e.message);
  }
}

const conductor = { id: NumberInt(1), nombre: "Conductor Prueba", universidad: "Universidad de los Andes", zona_tarifaria: "Zona Norte" };
const pasajero = { id: NumberInt(101), nombre: "Pasajero Prueba" };

// RF1 - Caso 1: calificación fuera del rango 1 a 5
probar("RF1 calificación = 7", () => db.resenas.insertOne({
  recorrido_id: NumberInt(9001), conductor, pasajero,
  calificacion: NumberInt(7), comentario: "Excelente", fecha_creacion: new Date(),
  estado: "publicada", utilidad: NumberInt(0)
}));

// RF1 - Caso 2: falta el comentario (campo obligatorio)
probar("RF1 sin comentario", () => db.resenas.insertOne({
  recorrido_id: NumberInt(9002), conductor, pasajero,
  calificacion: NumberInt(4), fecha_creacion: new Date(),
  estado: "publicada", utilidad: NumberInt(0)
}));

// RF1 - Caso 3: calificación como texto
probar("RF1 calificación tipo texto", () => db.resenas.insertOne({
  recorrido_id: NumberInt(9003), conductor, pasajero,
  calificacion: "cinco", comentario: "Muy bien", fecha_creacion: new Date(),
  estado: "publicada", utilidad: NumberInt(0)
}));

// RF1 - Caso 4: estado que no existe
probar("RF1 estado inválido", () => db.resenas.insertOne({
  recorrido_id: NumberInt(9004), conductor, pasajero,
  calificacion: NumberInt(4), comentario: "Bien", fecha_creacion: new Date(),
  estado: "aprobada", utilidad: NumberInt(0)
}));

// RF1 - Caso 5: reseña repetida para el mismo recorrido y pasajero (índice único)
const existente = db.resenas.findOne();
probar("RF1 reseña duplicada del mismo recorrido", () => db.resenas.insertOne({
  recorrido_id: existente.recorrido_id, conductor: existente.conductor, pasajero: existente.pasajero,
  calificacion: NumberInt(3), comentario: "Otra vez", fecha_creacion: new Date(),
  estado: "publicada", utilidad: NumberInt(0)
}));

// RF2 - Caso 6: editar poniendo calificación 0
probar("RF2 editar calificación = 0", () => db.resenas.updateOne(
  { _id: existente._id },
  { $set: { calificacion: NumberInt(0), fecha_modificacion: new Date() } }
));

// RF2 - Caso 7: editar dejando el comentario vacío
probar("RF2 editar comentario vacío", () => db.resenas.updateOne(
  { _id: existente._id },
  { $set: { comentario: "", fecha_modificacion: new Date() } }
));

// Control: un documento válido SÍ debe insertarse (y luego se borra)
const valido = db.resenas.insertOne({
  recorrido_id: NumberInt(9999), conductor, pasajero,
  calificacion: NumberInt(5), comentario: "Documento válido de control", fecha_creacion: new Date(),
  estado: "publicada", utilidad: NumberInt(0)
});
print("✅ Control: documento válido insertado con _id " + valido.insertedId);
db.resenas.deleteOne({ _id: valido.insertedId });
