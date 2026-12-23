#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1.8, 4), (0, 5.5), ancho: 8, alto: 5)
  marco(p, xs: range(-1, 5), ys: range(0, 6))
  traza(p, x => x * x - 2 * x, -1.8, 0)
  traza(p, x => 1 / x, 0.15, 1)
  traza(p, x => calc.ln(x), 1, 4)
  punto(en(p, 0, 0), color: acento)
  punto(en(p, 1, 0), color: acento)
  hueco(en(p, 1, 1))
})
