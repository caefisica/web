#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  suelo((-0.8, 0), 7.2)
  rect((0, 0), (2.4, 3.6), fill: agua, stroke: none)
  line((0, 3.6), (2.4, 3.6), stroke: acento + 0.9pt)
  line((0, 4.2), (0, 0), stroke: borde)
  line((2.4, 0), (2.4, 1.6), stroke: borde)
  line((2.4, 1.8), (2.4, 4.2), stroke: borde)
  line(..puntos(x => (2.4 + x, 1.7 - 1.7 * calc.pow(x / 3.2, 2)), 0, 3.2), stroke: objeto)
  flecha((2.4, 1.7), (3.8, 1.7), nombre: $v$, color: calido, grosor: 1.2pt)
  line((1.4, 1.7), (2.4, 1.7), stroke: guia)
  cota((1.7, 1.7), (1.7, 3.6), $h$, ancla: "east")
  cota((-0.4, 0), (-0.4, 3.6), $H$, ancla: "east")
  cota((2.4, -0.5), (5.6, -0.5), $x$, ancla: "north")
})
