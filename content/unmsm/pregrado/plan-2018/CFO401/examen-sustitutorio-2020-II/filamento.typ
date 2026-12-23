#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  flecha((0, -0.8), (0, 1.6), nombre: $y$)
  flecha((0, 0), (5.6, 0), nombre: $x$)
  rect((1.4, -0.1), (4.8, 0.1), fill: calido, stroke: none)
  punto((0, 0), nombre: $P$, ancla: "north-east", sep: 0)
  cota((0, -0.45), (1.4, -0.45), $a$, ancla: "north")
  cota((1.4, -0.45), (4.8, -0.45), $ell$, ancla: "north")
})
