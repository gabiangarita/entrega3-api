// RFC2 - Evolución mes a mes de la calificación promedio de un conductor en un año.
// Colección: resenas. (Ejemplo: conductor 7, año 2025)
db = db.getSiblingDB("wheels_alpes");

db.resenas.aggregate([
  { $match: {
      "conductor.id": 7,
      estado: { $ne: "eliminada" },
      fecha_creacion: { $gte: ISODate("2025-01-01"), $lt: ISODate("2026-01-01") }
  } },
  { $group: {
      _id: { mes: { $month: "$fecha_creacion" } },
      promedio: { $avg: "$calificacion" },
      total_resenas: { $sum: 1 }
  } },
  { $project: { _id: 0, mes: "$_id.mes", promedio: { $round: ["$promedio", 2] }, total_resenas: 1 } },
  { $sort: { mes: 1 } }
]);
