#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  circle((-1.9, 0.5), radius: 0.45, stroke: borde)
  line(..puntos(x => (-1.9 + x, 0.5 + 0.17 * calc.sin(4 * calc.pi * x * 1rad)), -0.25, 0.25), stroke: segundo)
  line((-1.45, 0.5), (-0.9, 0.5), stroke: borde)
  line((-0.1, 1.2), (-0.9, 1.2), (-0.9, -0.2), (0.3, -0.2), stroke: borde)
  for (x, y) in ((-0.1, 1.2), (0.3, -0.2)) {
    line((x, y - 0.18), (x, y + 0.18), (x + 0.25, y + 0.42), (x + 0.25, y - 0.42), close: true, fill: relleno, stroke: borde)
    line(..puntos(t => (x + 0.25 + t, y + 0.24 * calc.sin(2 * calc.pi * t / 1.2 * 1rad)), 0, 5.4, n: 160), stroke: segundo)
    line((x + 0.25, y - 0.42), (x + 0.25, -1.2), stroke: guia)
  }
  line((0.55, -1.1), (5.95, -1.1), stroke: (paint: tinta, thickness: 1.4pt, dash: "dotted"))
})
