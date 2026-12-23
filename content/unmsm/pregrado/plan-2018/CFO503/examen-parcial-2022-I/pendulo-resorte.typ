#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (o, a) = ((0, -1.7), -50deg)
  let m = polar(3.2, a, desde: o)
  techo((0, 0), ancho: 2.6)
  resorte((0, 0), o, vueltas: 6, radio: 0.2, cabo: 0.2)
  rotulo((-0.2, -0.85), $k$, ancla: "east")
  line(o, (0, -5), stroke: guia)
  line(o, m, stroke: objeto)
  rotulo(entre(o, m, 0.55), $l$, ancla: "south-west")
  angulo(o, -90deg, a, radio: 1.2, nombre: $theta$)
  punto(o)
  flecha(m, suma(m, (0, -1.4)), nombre: $m g$, ancla: "north")
  masa(m, nombre: $m$)
})
