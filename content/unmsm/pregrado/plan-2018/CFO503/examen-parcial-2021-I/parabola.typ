#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let q(x) = (x, 0.95 * x * x)
  ejes((-2.4, 2.6), (0, 4.2))
  line(..puntos(q, -1.95, 1.95), stroke: objeto)
  masa(q(1.6), nombre: $m$, radio: 0.14)
  gravedad((-0.9, 3.4))
})
