#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-2.2, 4), (0, 5), ancho: 8, alto: 5)
  marco(p, xs: range(-2, 5), ys: range(0, 6))
  traza(p, x => 5 / 7 * x * x - x / 7 + 1, -2.2, 1)
  line(en(p, 1, 11 / 7), en(p, 2, 3), stroke: segundo)
  line(en(p, 2, 3), en(p, 4, 5), stroke: objeto)
  punto(en(p, 1, 11 / 7), color: acento)
  punto(en(p, 2, 3), color: acento)
})
