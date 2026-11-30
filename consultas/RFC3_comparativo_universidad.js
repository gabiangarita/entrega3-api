// RFC3 - Perfil comparativo de los conductores activos de una universidad.
// Conductor activo = recorrido completado en los últimos 12 meses.
// Colecciones: recorridos (principal) y resenas ($lookup).
db = db.getSiblingDB("wheels_alpes");

// Consulta 1 - Conductores activos con su calificación promedio y total de reseñas
printjson(db.recorridos.aggregate([
  { $match: {
      "conductor.universidad": "Universidad de los Andes",
      estado: "completado",
      fecha: { $gte: ISODate("2025-11-29") }
  } },
  { $group: {
      _id: "$conductor.id",
      nombre: { $first: "$conductor.nombre" },
      zona_tarifaria: { $first: "$conductor.zona_tarifaria" }
  } },
  { $lookup: {
      from: "resenas",
      localField: "_id",
      foreignField: "conductor.id",
      as: "resenas"
  } },
  { $unwind: "$resenas" },
  { $match: { "resenas.estado": { $ne: "eliminada" } } },
  { $group: {
      _id: "$_id",
      nombre: { $first: "$nombre" },
      zona_tarifaria: { $first: "$zona_tarifaria" },
      promedio: { $avg: "$resenas.calificacion" },
      total_resenas: { $sum: 1 }
  } },
  { $project: { _id: 0, conductor_id: "$_id", nombre: 1, zona_tarifaria: 1,
                 promedio: { $round: ["$promedio", 2] }, total_resenas: 1 } },
  { $sort: { promedio: -1 } }
]).toArray());

// Consulta 2 - Reseñas con respuesta de cada conductor de la universidad
printjson(db.resenas.aggregate([
  { $match: {
      "conductor.universidad": "Universidad de los Andes",
      estado: { $ne: "eliminada" },
      respuesta: { $ne: null }
  } },
  { $group: { _id: "$conductor.id", con_respuesta: { $sum: 1 } } },
  { $project: { _id: 0, conductor_id: "$_id", con_respuesta: 1 } }
]).toArray());

// Consulta 3 - Promedio de calificación de cada zona tarifaria
printjson(db.resenas.aggregate([
  { $match: { estado: { $ne: "eliminada" } } },
  { $group: { _id: "$conductor.zona_tarifaria", promedio_zonal: { $avg: "$calificacion" } } },
  { $project: { _id: 0, zona_tarifaria: "$_id", promedio_zonal: { $round: ["$promedio_zonal", 2] } } }
]).toArray());
// El porcentaje con respuesta (con_respuesta / total_resenas * 100) y la comparación con el
// promedio zonal se calculan al unir los resultados en la aplicación.
