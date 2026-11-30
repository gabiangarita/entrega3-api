// RFA2 - Tablero de reputación del pasajero, filtrable por rango de fechas.
// Colecciones: resenas y calificaciones_pasajeros ($lookup).
db = db.getSiblingDB("wheels_alpes");

// Consulta 1 - Reseñas escritas, promedio otorgado y promedio recibido de los conductores
printjson(db.resenas.aggregate([
  { $match: { "pasajero.id": 120, fecha_creacion: { $gte: ISODate("2025-01-01"), $lte: ISODate("2026-12-31") } } },
  { $group: {
      _id: "$pasajero.id",
      total_resenas_escritas: { $sum: 1 },
      promedio_otorgado: { $avg: "$calificacion" }
  } },
  { $lookup: {
      from: "calificaciones_pasajeros",
      localField: "_id",
      foreignField: "pasajero.id",
      as: "recibidas"
  } },
  { $unwind: "$recibidas" },
  { $match: { "recibidas.fecha_creacion": { $gte: ISODate("2025-01-01"), $lte: ISODate("2026-12-31") } } },
  { $group: {
      _id: "$_id",
      total_resenas_escritas: { $first: "$total_resenas_escritas" },
      promedio_otorgado: { $first: "$promedio_otorgado" },
      promedio_recibido: { $avg: "$recibidas.calificacion" },
      total_calificaciones_recibidas: { $sum: 1 }
  } },
  { $project: {
      _id: 0,
      total_resenas_escritas: 1,
      promedio_otorgado: { $round: ["$promedio_otorgado", 2] },
      promedio_recibido: { $round: ["$promedio_recibido", 2] },
      total_calificaciones_recibidas: 1
  } }
]).toArray());

// Consulta 2 - Reseñas que recibieron respuesta del conductor
printjson(db.resenas.aggregate([
  { $match: { "pasajero.id": 120, fecha_creacion: { $gte: ISODate("2025-01-01"), $lte: ISODate("2026-12-31") }, respuesta: { $ne: null } } },
  { $group: { _id: "$pasajero.id", resenas_con_respuesta: { $sum: 1 } } },
  { $project: { _id: 0, resenas_con_respuesta: 1 } }
]).toArray());
