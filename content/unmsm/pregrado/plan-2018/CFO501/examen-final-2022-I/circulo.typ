#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  flecha((-2, 0), (2.2, 0), nombre: $x$)
  flecha((0, -1.8), (0, 2), nombre: $y$, ancla: "south")
  circle((0, 0), radius: 1.1, stroke: objeto)
})
