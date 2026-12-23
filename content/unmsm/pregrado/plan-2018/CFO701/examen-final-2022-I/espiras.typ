#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0, -0.9), (0, 3), stroke: guia)
  flecha((0, 3), (0, 3.6), nombre: $z$, ancla: "west")
  circle((0, 0), radius: (2, 0.45), stroke: objeto)
  circle((0, 2.6), radius: (0.65, 0.15), stroke: segundo)
  flecha((0, 0), (1.63, 0.26), nombre: $a$, en: 0.6, ancla: "north")
  flecha((0, 2.6), (0.6, 2.66), nombre: $b$, ancla: "south-west")
  line((-2.5, 0), (0, 0), stroke: guia)
  line((-2.5, 2.6), (0, 2.6), stroke: guia)
  cota((-2.3, 0), (-2.3, 2.6), $d$, ancla: "east")
})
