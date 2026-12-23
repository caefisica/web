#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-14, 14), (0, 16), ancho: 8, alto: 5)
  marco(p, xs: range(-12, 13, step: 4), ys: range(0, 17, step: 4))
  for s in (-1, 1) {
    line(en(p, 0, 0), en(p, 14 * s, 14), stroke: guia)
    line(en(p, 4 * s, 0), en(p, 4 * s, 16), stroke: guia)
    traza(p, x => (x * x - 3) / calc.sqrt(x * x - 16), 4.03 * s, 14 * s, n: 500)
    punto(en(p, s * calc.sqrt(29), 2 * calc.sqrt(13)), color: acento)
  }
})
