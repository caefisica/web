#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((-3, -0.2), (3, 0.2), fill: relleno, stroke: borde)
  apoyo((3.6, -0.2), (-3.6, -0.2))
  line((-3.4, 0), (3.4, 0), stroke: guia)
  flecha((3.4, 0), (4.1, 0), nombre: $x$)
  flecha((0, 1.4), (0, 0.22), nombre: $P$, en: 0.2, color: calido, grosor: 1.2pt)
  flecha((0, -0.5), (0, -1.9), nombre: $y$, ancla: "north")
  cota((-3, -1), (0, -1), $L slash 2$, ancla: "north")
  cota((0, -1), (3, -1), $L slash 2$, ancla: "north")
})
