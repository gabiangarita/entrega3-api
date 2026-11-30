// RFC1 - Top 10 conductores por calificación promedio en un período, con viajes completados.
// Colecciones: resenas (principal) y recorridos ($lookup).
// Para filtrar por zona, agregar en el primer $match: "conductor.zona_tarifaria": "Zona Sur"
db = db.getSiblingDB("wheels_alpes");

db.resenas.aggregate([
  { $match: {
      fecha_creacion: { $gte: ISODate("2026-01-01"), $lte: ISODate("2026-12-31") },
      estado: { $ne: "eliminada" }
  } },
  { $group: {
      _id: "$conductor.id",
      nombre: { $first: "$conductor.nombre" },
      zona_tarifaria: { $first: "$conductor.zona_tarifaria" },
      promedio: { $avg: "$calificacion" },
      total_resenas: { $sum: 1 }
  } },
  { $sort: { promedio: -1, total_resenas: -1 } },
  { $limit: 10 },
  { $lookup: {
      from: "recorridos",
      localField: "_id",
      foreignField: "conductor.id",
      as: "viajes"
  } },
  { $unwind: "$viajes" },
  { $match: {
      "viajes.estado": "completado",
      "viajes.fecha": { $gte: ISODate("2026-01-01"), $lte: ISODate("2026-12-31") }
  } },
  { $group: {
      _id: "$_id",
      nombre: { $first: "$nombre" },
      zona_tarifaria: { $first: "$zona_tarifaria" },
      promedio: { $first: "$promedio" },
      total_resenas: { $first: "$total_resenas" },
      viajes_completados: { $sum: 1 }
  } },
  { $sort: { promedio: -1, total_resenas: -1 } },
  { $project: {
      _id: 0,
      conductor_id: "$_id",
      nombre: 1,
      zona_tarifaria: 1,
      promedio: { $round: ["$promedio", 2] },
      total_resenas: 1,
      viajes_completados: 1
  } }
]);
