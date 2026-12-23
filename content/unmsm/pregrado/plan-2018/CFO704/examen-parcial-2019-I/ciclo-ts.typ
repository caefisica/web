#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1100), (0, 450), ancho: 7.5, alto: 4.6)
  marco(p, xs: (0, 500, 1000), ys: (0, 300, 400), nombres: ([$S$ (J/K)], [$T$ (K)]))
  let (a, b, c) = (en(p, 500, 300), en(p, 500, 400), en(p, 1000, 300))
  for (q, r) in ((a, b), (b, c), (c, a)) { recorrido((q, r)) }
  for q in (a, b, c) { punto(q, radio: 0.08) }
})
