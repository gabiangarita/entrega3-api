// RFA1 - Tablero de reputación del conductor, filtrable por rango de fechas.
// Colección: resenas. (Ejemplo: conductor 5, del 2025-01-01 al 2026-12-31)
db = db.getSiblingDB("wheels_alpes");

// Indicador 1 - Calificación promedio general (sin las eliminadas)
printjson(db.resenas.aggregate([
  { $match: { "conductor.id": 5, fecha_creacion: { $gte: ISODate("2025-01-01"), $lte: ISODate("2026-12-31") },
              estado: { $ne: "eliminada" } } },
  { $group: { _id: "$conductor.id", calificacion_promedio: { $avg: "$calificacion" } } },
  { $project: { _id: 0, calificacion_promedio: { $round: ["$calificacion_promedio", 2] } } }
]).toArray());

// Indicadores 2 y 4 - Total de reseñas recibidas y número de eliminadas (conteo por estado)
printjson(db.resenas.aggregate([
  { $match: { "conductor.id": 5, fecha_creacion: { $gte: ISODate("2025-01-01"), $lte: ISODate("2026-12-31") } } },
  { $group: { _id: "$estado", total: { $sum: 1 } } },
  { $project: { _id: 0, estado: "$_id", total: 1 } }
]).toArray());

// Indicador 3 - Reseñas respondidas (para el porcentaje: respondidas / total * 100)
printjson(db.resenas.aggregate([
  { $match: { "conductor.id": 5, fecha_creacion: { $gte: ISODate("2025-01-01"), $lte: ISODate("2026-12-31") },
              respuesta: { $ne: null } } },
  { $group: { _id: "$conductor.id", respondidas: { $sum: 1 } } },
  { $project: { _id: 0, respondidas: 1 } }
]).toArray());

// Indicador 5 - Evolución de la calificación promedio mes a mes
printjson(db.resenas.aggregate([
  { $match: { "conductor.id": 5, fecha_creacion: { $gte: ISODate("2025-01-01"), $lte: ISODate("2026-12-31") },
              estado: { $ne: "eliminada" } } },
  { $group: { _id: { anio: { $year: "$fecha_creacion" }, mes: { $month: "$fecha_creacion" } },
              promedio: { $avg: "$calificacion" }, total: { $sum: 1 } } },
  { $project: { _id: 0, anio: "$_id.anio", mes: "$_id.mes", promedio: { $round: ["$promedio", 2] }, total: 1 } },
  { $sort: { anio: 1, mes: 1 } }
]).toArray());
