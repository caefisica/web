#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((-1.9, -0.12), (2.8, 0.12), fill: relleno, stroke: objeto)
  flecha((-2.6, 0), (3.6, 0), nombre: $x$)
  flecha((0, -0.5), (0, 2.7), nombre: $y$, ancla: "south")
  punto((0, 1.8), nombre: $(0, R)$, ancla: "west")
  cota((-1.9, -0.5), (0, -0.5), $a$, ancla: "north")
  cota((0, -0.5), (2.8, -0.5), $b$, ancla: "north")
})
