#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let a = -56deg
  let m = polar(3.6, a)
  techo((0, 0))
  line((0, 0), (0, -3.7), stroke: guia)
  line((0, 0), m, stroke: objeto)
  rotulo(entre((0, 0), m, 0.5), $l$, ancla: "south-west")
  angulo((0, 0), -90deg, a, radio: 1.4, nombre: $theta$)
  flecha(m, polar(1.5, a + 90deg, desde: m), nombre: $v$, ancla: "south-west", sep: 0.05)
  masa(m, nombre: $m$, ancla: "north")
})
