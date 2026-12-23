#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (o, a) = ((1.7, 3.4), -56deg)
  let m = polar(1.9, a, desde: o)
  suelo((-0.8, 0), 7.6)
  rect((0, 0.6), (4.6, 3.4), stroke: borde, fill: relleno)
  for x in (0.9, 3.7) { polea((x, 0.3), 0.3) }
  line(o, (1.7, 1.4), stroke: guia)
  line(o, m, stroke: objeto)
  rotulo(entre(o, m, 0.5), $l$, ancla: "south-west")
  angulo(o, -90deg, a, radio: 0.85, nombre: $theta$)
  masa(m, nombre: $m$)
  flecha((4.8, 2), (6.2, 2), nombre: $a$, en: 0.5, ancla: "south", color: calido)
  ejes((0, 1), (0, 1), origen: (-1.6, 3))
})
