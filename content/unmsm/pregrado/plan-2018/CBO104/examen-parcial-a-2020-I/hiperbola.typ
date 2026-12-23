#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-4, 4), (0, 4), ancho: 8, alto: 4)
  marco(p, xs: range(-4, 5), ys: range(0, 5))
  line(en(p, 0, 0), en(p, 4, 4), stroke: guia)
  line(en(p, 0, 0), en(p, -4, 4), stroke: guia)
  rotulo(en(p, 2, 2), $y = x$, ancla: "south-east", sep: 0.05)
  rotulo(en(p, -2, 2), $y = -x$, ancla: "south-west", sep: 0.05)
  // x = cosh t follows the curve through its vertical ends.
  for s in (-1, 1) { line(..puntos(t => en(p, s * calc.cosh(t), calc.sinh(t)), 0, 2.063), stroke: objeto) }
  punto(en(p, -1, 0), color: acento)
  punto(en(p, 1, 0), color: acento)
})
