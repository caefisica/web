#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 8), (0, 2.5), ancho: 9, alto: 3.6)
  marco(p, xs: range(9), ys: (0, 1, 2), nombres: ($t$, $f(t)$))
  let tramos = ((0, 1, 2), (1, 3, 1), (3, 4, 0), (4, 5, 2), (5, 7, 1), (7, 8, 0))
  for ((a, b, y), sig) in tramos.zip(tramos.slice(1)) { line(en(p, b, y), en(p, b, sig.at(2)), stroke: guia) }
  for (a, b, y) in tramos { line(en(p, a, y), en(p, b, y), stroke: objeto) }
})
