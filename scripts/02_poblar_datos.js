// =============================================================
// Wheels Alpes - Entrega 3
// 02: Población de datos de prueba (escenario de prueba 2)
// Genera recorridos, reseñas y calificaciones suficientes para
// probar RF1-RF9, RFC1-RFC3, RFA1 y RFA2.
// Ejecutar DESPUÉS de 01_crear_colecciones.js
//
// IMPORTANTE: los ids de conductores, pasajeros y recorridos deben
// coincidir con los de Oracle. Ajustar las listas CONDUCTORES y
// PASAJEROS con los ids y nombres reales de la tabla de usuarios.
// =============================================================

db = db.getSiblingDB("wheels_alpes");

// Borra los datos anteriores (no borra validadores ni índices)
db.recorridos.deleteMany({});
db.resenas.deleteMany({});
db.calificaciones_pasajeros.deleteMany({});

// Generador pseudoaleatorio con semilla: siempre produce los mismos datos
let semilla = 2026;
function azar() {
  semilla = (semilla * 1103515245 + 12345) % 2147483648;
  return semilla / 2147483648;
}
function entero(min, max) { return Math.floor(azar() * (max - min + 1)) + min; }
function elegir(lista) { return lista[Math.floor(azar() * lista.length)]; }

const UNIVERSIDADES = ["Universidad de los Andes", "Pontificia Universidad Javeriana",
                       "Universidad del Rosario", "Universidad Nacional"];
const ZONAS = ["Zona Norte", "Zona Centro", "Zona Occidente", "Zona Sur"];

const NOMBRES = ["Ana", "Carlos", "Valentina", "Santiago", "Laura", "Andrés", "Camila", "Juan",
                 "Mariana", "Felipe", "Daniela", "Sebastián", "Sofía", "Nicolás", "Paula", "David",
                 "Isabella", "Mateo", "Valeria", "Tomás", "Lucía", "Samuel", "Sara", "Martín"];
const APELLIDOS = ["Gómez", "Rodríguez", "Martínez", "López", "García", "Pérez", "Suárez",
                   "Ramírez", "Torres", "Herrera", "Rojas", "Moreno", "Vargas", "Díaz"];

// 20 conductores (ids 1-20) y 80 pasajeros (ids 101-180)
const CONDUCTORES = [];
for (let i = 1; i <= 20; i++) {
  CONDUCTORES.push({
    id: NumberInt(i),
    nombre: elegir(NOMBRES) + " " + elegir(APELLIDOS),
    universidad: UNIVERSIDADES[i % UNIVERSIDADES.length],
    zona_tarifaria: elegir(ZONAS),
    // "calidad" base de cada conductor y tendencia en el tiempo (para RFC2)
    calidad: 2.5 + azar() * 2.3,
    tendencia: (i % 5 === 0) ? 1.2 : (i % 7 === 0 ? -1.2 : 0)
  });
}
const PASAJEROS = [];
for (let i = 101; i <= 180; i++) {
  PASAJEROS.push({ id: NumberInt(i), nombre: elegir(NOMBRES) + " " + elegir(APELLIDOS) });
}

const COMENTARIOS = {
  1: ["Muy mala experiencia, llegó muy tarde.", "Manejo imprudente, no lo recomiendo.", "Fue grosero durante el viaje."],
  2: ["El carro estaba sucio y llegó tarde.", "Poca comunicación, cambió el punto de encuentro.", "No respetó la ruta acordada."],
  3: ["Viaje normal, nada especial.", "Cumplió, aunque llegó unos minutos tarde.", "Bien, pero la música estaba muy alta."],
  4: ["Buen viaje, puntual y amable.", "Muy buena conducción, recomendado.", "Todo bien, carro limpio."],
  5: ["Excelente conductor, súper puntual.", "El mejor viaje que he tenido en la app.", "Muy amable y maneja con mucha precaución."]
};
const RESPUESTAS = ["¡Gracias por tu comentario!", "Lamento lo ocurrido, voy a mejorar.",
                    "Gracias, fue un gusto llevarte.", "Tendré en cuenta tu sugerencia."];
const COMENT_PASAJERO = ["Puntual y respetuoso.", "Llegó tarde al punto de encuentro.",
                         "Muy buena compañía.", "No avisó que cancelaba la parada.", ""];

function calificacionPara(conductor, fecha) {
  // progreso de 0 (ene 2025) a 1 (nov 2026)
  const progreso = (fecha - new Date("2025-01-01")) / (new Date("2026-11-30") - new Date("2025-01-01"));
  let valor = conductor.calidad + conductor.tendencia * (progreso - 0.5) + (azar() - 0.5) * 1.6;
  return Math.max(1, Math.min(5, Math.round(valor)));
}
function sumarDias(fecha, dias) { return new Date(fecha.getTime() + dias * 86400000); }

const recorridos = [], resenas = [], calificaciones = [];
const inicio = new Date("2025-01-06T06:00:00Z").getTime();
const fin = new Date("2026-11-25T20:00:00Z").getTime();

for (let r = 1; r <= 600; r++) {
  const conductor = elegir(CONDUCTORES);
  const fecha = new Date(inicio + azar() * (fin - inicio));
  // entre 1 y 4 pasajeros distintos
  const cantidad = entero(1, 4);
  const pasajeros = [];
  while (pasajeros.length < cantidad) {
    const p = elegir(PASAJEROS);
    if (!pasajeros.some(x => x.id === p.id)) pasajeros.push(p);
  }
  const estado = azar() < 0.9 ? "completado" : "cancelado";
  const refConductor = { id: conductor.id, nombre: conductor.nombre,
                         universidad: conductor.universidad, zona_tarifaria: conductor.zona_tarifaria };
  recorridos.push({
    _id: NumberInt(r), vehiculo_id: NumberInt(conductor.id + 500),
    conductor: refConductor, pasajeros: pasajeros, fecha: fecha, estado: estado
  });
  if (estado !== "completado") continue;

  // Se dejan sin reseñar los 15 recorridos más recientes para poder probar RF1 y RF6 en APEX
  if (r > 585) continue;

  for (const p of pasajeros) {
    // ~75% de los pasajeros escribe reseña
    if (azar() < 0.75) {
      const cal = calificacionPara(conductor, fecha);
      const fechaResena = sumarDias(fecha, azar() * 2);
      const resena = {
        recorrido_id: NumberInt(r),
        conductor: refConductor,
        pasajero: { id: p.id, nombre: p.nombre },
        calificacion: NumberInt(cal),
        comentario: elegir(COMENTARIOS[cal]),
        fecha_creacion: fechaResena,
        estado: "publicada",
        utilidad: NumberInt(entero(0, 25))
      };
      if (azar() < 0.15) resena.fecha_modificacion = sumarDias(fechaResena, azar() * 5);
      if (azar() < 0.45) resena.respuesta = { texto: elegir(RESPUESTAS), fecha: sumarDias(fechaResena, 1 + azar() * 3) };
      const x = azar();
      if (x < 0.05) {
        resena.estado = "eliminada";
        resena.eliminacion = { por: "conductor", fecha: sumarDias(fechaResena, 2 + azar() * 10),
                               motivo: "Viola las políticas de convivencia digital" };
      } else if (x < 0.09) {
        resena.estado = "eliminada";
        resena.eliminacion = { por: "pasajero", fecha: sumarDias(fechaResena, 1 + azar() * 10) };
      } else if (x < 0.15 && cal >= 4) {
        resena.estado = "destacada";
      }
      resenas.push(resena);
    }
    // ~80% de las veces el conductor califica al pasajero
    if (azar() < 0.8) {
      const calificacion = {
        recorrido_id: NumberInt(r),
        conductor: { id: conductor.id, nombre: conductor.nombre },
        pasajero: { id: p.id, nombre: p.nombre },
        calificacion: NumberInt(entero(2, 5)),
        fecha_creacion: sumarDias(fecha, azar() * 2)
      };
      const c = elegir(COMENT_PASAJERO);
      if (c) calificacion.comentario = c;
      calificaciones.push(calificacion);
    }
  }
}

db.recorridos.insertMany(recorridos);
db.resenas.insertMany(resenas);
db.calificaciones_pasajeros.insertMany(calificaciones);

print("recorridos: " + db.recorridos.countDocuments());
print("resenas: " + db.resenas.countDocuments());
print("calificaciones_pasajeros: " + db.calificaciones_pasajeros.countDocuments());
