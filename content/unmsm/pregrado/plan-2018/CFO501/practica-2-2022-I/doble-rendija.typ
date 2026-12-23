#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let rayo(a, b, mitad: 0.5) = recorrido((a, b), color: calido, mitad: mitad)
  let (h, X, y) = (0.8, 6, 2.2)
  for (a, b) in ((-2, -0.92), (-0.68, 0.68), (0.92, 2)) { rect((-0.12, a), (0.12, b), fill: relleno, stroke: borde) }
  line((X, -2), (X, 2.8), stroke: (paint: tinta, thickness: 1.6pt))
  line((0, 0), (X, 0), stroke: eje)
  line((0, 0), (X, y), stroke: guia)
  rayo((0, h), (X, y))
  rayo((0, -h), (X, y))
  for a in (-1.6, -0.8, 0, 0.8, 1.6) { flecha((-2, a), (-1.2, a), color: calido, grosor: 1pt) }
  let g = rumbo((0, -h), (X, y))
  let F = polar(2 * h * calc.sin(g), g, desde: (0, -h))
  line((0, h), F, stroke: guia)
  angulo((0, 0), 0deg, calc.atan(y / X), radio: 1.1, nombre: $theta$)
  rotulo((2.6, 1.42), $r_1$, ancla: "south")
  rotulo((3.9, 1.1), $r_2$, ancla: "north-west", sep: 0.08)
  rotulo((X, y), $P$, ancla: "south-west", sep: 0.08)
  rotulo((X, 0), $O$, ancla: "north-west", sep: 0.08)
  rotulo((-0.12, h), $S_1$, ancla: "south-east", sep: 0.05)
  rotulo((-0.12, -h), $S_2$, ancla: "north-east", sep: 0.05)
  rotulo(F, $delta$, ancla: "north-west", sep: 0.05)
  cota((-0.5, -h), (-0.5, h), $d$, ancla: "east")
  cota((X + 0.8, 0), (X + 0.8, y), $y$, ancla: "west")
  cota((0, -2.4), (X, -2.4), $L$, ancla: "north")
})
