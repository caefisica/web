#import "/assets/typst/figura.typ": *
#show: figura

// U = 0.6 c, more spread than in the Earth, so that the overtaking shows.
#lienzo({
  import cetz.draw: *
  let (k, dk, c, U) = (2 * calc.pi, 2 * calc.pi / 12, 1, 0.6)
  let fino = (paint: tenue, thickness: 0.5pt)
  let env(x, t) = 0.72 * calc.cos(dk * (x - 3 - U * t))
  let fila(i) = -1.9 * i
  for i in range(3) {
    let (t, y) = (2.5 * i, fila(i))
    line((0, y), (10, y), stroke: guia)
    line(..puntos(x => (x, y + env(x, t)), 0, 10, n: 120), stroke: fino)
    line(..puntos(x => (x, y - env(x, t)), 0, 10, n: 120), stroke: fino)
    line(..puntos(x => (x, y + env(x, t) * calc.cos(k * (x - 2 - c * t))), 0, 10, n: 600), stroke: (paint: acento, thickness: 1pt))
    rotulo((0, y), ($t_1$, $t_2$, $t_3$).at(i), ancla: "east")
  }
  line((3 - 0.8, 1.01), (6 + 0.8, fila(2) - 1.01), stroke: (paint: tinta, thickness: 0.8pt, dash: "dashed"))
  for i in range(3) { punto((2 + 2.5 * i, fila(i) + env(2 + 2.5 * i, 2.5 * i)), color: calido) }
  line(..range(3).map(i => (2 + 2.5 * i, fila(i) + env(2 + 2.5 * i, 2.5 * i))), stroke: (paint: calido, thickness: 0.8pt, dash: "dashed"))
  rotulo((6.8, fila(2) - 1.01), $U$, ancla: "north")
  rotulo((7, fila(2) + env(7, 5)), text(fill: calido, $c$), ancla: "south-west")
})
