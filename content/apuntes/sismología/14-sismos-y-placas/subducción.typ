#import "/assets/typst/figura.typ": *
#show: figura

// 100 km = 1.2 units. The slab bends at the trench and then dips 35 degrees.
#lienzo({
  import cetz.draw: *
  let techo(x) = if x < 2 { 0 } else if x < 3.4 { -0.25 * calc.pow(x - 2, 2) } else { -0.49 - 0.7 * (x - 3.4) }
  let xs = range(81).map(j => j * 0.1)
  let arriba = xs.map(x => (x, techo(x)))
  let abajo = xs.map(x => (x - 0.4 * calc.min(1, calc.max(0, x - 2) / 1.4), techo(x) - 0.85))
  line(..arriba, ..abajo.rev(), close: true, fill: relleno, stroke: borde)
  // The continent
  line((2.3, 0), (5, 0.1), (9.5, 0.1), (9.5, -0.9), (4, -0.9), (3.4, -0.49), (2.8, -0.16), close: true, stroke: borde, fill: fondo)
  // The volcano
  line((4.05, 0.07), (4.35, 0.65), (4.47, 0.65), (4.77, 0.1), close: true, fill: calido, stroke: borde)
  for q in ((2.7, -0.12), (3.0, -0.25), (3.3, -0.42), (3.7, -0.7), (5.5, -0.4),(6.6, -0.3), (4.3, -1.3), (4.9, -1.75), (5.4, -2.05), (6.3, -2.75), (7.2, -3.4), (7.6, -3.65)) {
    circle(q, radius: 0.06, fill: acento, stroke: none)
  }
  flecha((0.3, -0.42), (1.7, -0.42), color: calido, grosor: 1.2pt)
  rotulo((0.9, -0.85), [placa oceánica], ancla: "north")
  rotulo((2.25, 0), [fosa], ancla: "south")
  rotulo((8, 0.1), [continente], ancla: "south")
  rotulo((4.41, 0.65), [volcán], ancla: "south")
})
