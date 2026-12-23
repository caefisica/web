#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((0, -0.15), (6, 0.15), fill: relleno, stroke: borde)
  apoyo((0, -0.9), (0, 0.9))
  apoyo((6, 0.9), (6, -0.9))
  flecha((2, 1.4), (2, 0.17), nombre: $P_0$, en: 0.2, color: calido, grosor: 1.2pt)
  flecha((0, 0), (0, -2.1), nombre: $y$, ancla: "north")
  flecha((6, 0), (7, 0), nombre: $x$)
  cota((0, -0.55), (2, -0.55), $L slash 3$, ancla: "north")
  cota((0, -1.4), (6, -1.4), $L$, ancla: "north")
})
