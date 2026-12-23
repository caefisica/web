#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let q(y) = (0.42 * y * y, y)
  let p = q(2.8)
  ejes((-0.4, 6), (0, 4.3))
  line((p.at(0), 0), p, (0, p.at(1)), stroke: guia)
  line(..puntos(q, 0, 3.6), stroke: objeto)
  punto(p, nombre: $P$, ancla: "south-east", color: calido, radio: 0.12)
  rotulo((p.at(0), 0), $x_0$, ancla: "north")
  rotulo((0, p.at(1)), $y_0$, ancla: "east")
})
