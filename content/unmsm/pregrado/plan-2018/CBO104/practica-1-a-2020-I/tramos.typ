#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-2, 5), (0, 7), ancho: 7, alto: 4.6)
  marco(p, xs: range(-2, 6), ys: range(0, 8))
  line(en(p, -2, 7), en(p, 3, 2), en(p, 5, 4), stroke: objeto)
  hueco(en(p, -2, 7))
  punto(en(p, 3, 2), color: acento)
  punto(en(p, 5, 4), color: acento)
})
