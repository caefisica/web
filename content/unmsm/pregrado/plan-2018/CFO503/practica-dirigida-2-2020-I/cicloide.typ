#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 1.1
  let q(t) = (r * (t / 1rad - calc.sin(t)), r * (1 + calc.cos(t)))
  ejes((0, 7.7), (0, 3.1))
  line((0, 2 * r), (2 * calc.pi * r, 2 * r), stroke: guia)
  line(..puntos(q, 0deg, 360deg), stroke: objeto)
  masa(q(100deg), nombre: $m$, ancla: "south-west", radio: 0.14, sep: 0)
})
