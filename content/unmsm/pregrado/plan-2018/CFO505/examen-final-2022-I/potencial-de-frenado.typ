#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 3.5), (0, 8), ancho: 7.5, alto: 6)
  marco(p, xs: range(8).map(i => i / 2), ys: range(9), nombres: ($f thick (10^15 "Hz")$, [Potencial de frenado (V)]))
  line(en(p, 1.25, 0), en(p, 3.24, 7.59), stroke: objeto)
})
