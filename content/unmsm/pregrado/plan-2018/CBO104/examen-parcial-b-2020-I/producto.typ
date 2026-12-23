#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let a = plano((0, 3), (0, 2), ancho: 2.6, alto: 3)
  let b = plano((3, 6), (-120, 0), ancho: 2.6, alto: 3, origen: (4.6, 0))
  let c = plano((6, 8), (0, 3200), ancho: 2.6, alto: 3, origen: (9.4, 0))
  marco(a, xs: range(0, 4), ys: (0, 1, 2))
  traza(a, x => calc.abs((x - 1) * (x - 2)), 0, 3)
  punto(en(a, 0, 2), color: acento)
  hueco(en(a, 3, 2))
  marco(b, xs: range(3, 7), ys: (-120, -60, -6))
  traza(b, x => -x * (x - 1) * (x - 2), 3, 6)
  hueco(en(b, 3, -6))
  punto(en(b, 6, -120), color: acento)
  marco(c, xs: range(6, 9), ys: (0, 864, 2000, 3072))
  traza(c, x => calc.pow(x, 3) * (x - 2), 6, 8)
  hueco(en(c, 6, 864))
  punto(en(c, 8, 3072), color: acento)
})
