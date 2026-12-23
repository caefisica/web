#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (o, a) = ((3.6, 0), -53deg)
  let m = polar(2.7, a, desde: o)
  apoyo((0, 0), (0, 1.9))
  suelo((0, 0), 7.4)
  resorte((0, 0.6), (2.8, 0.6), vueltas: 8)
  rotulo((1.4, 0.8), $k$, ancla: "south")
  bloque((3.6, 0.6), 1.6, 1.2, nombre: $W_1$)
  flecha((4.4, 0.6), (6, 0.6), nombre: $F cos omega t$, en: 0.6, ancla: "south", color: calido)
  line(o, (3.6, -2.8), stroke: guia)
  line(o, m, stroke: objeto)
  rotulo(entre(o, m, 0.55), $L$, ancla: "south-west")
  angulo(o, -90deg, a, radio: 1.1, nombre: $theta$)
  masa(m, nombre: $W_2$)
  ejes((0, 1), (0, 1), origen: (3.6, 1.7))
})
