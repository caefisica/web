#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 4), (0, 1.3), ancho: 8, alto: 3.6)
  marco(p, xs: range(5), ys: (0, 1), nombres: ($t$, $f(t)$))
  line(en(p, 0, 0), en(p, 1, 0), stroke: objeto)
  traza(p, t => calc.pow(t - 1, 2), 1, 2)
  line(en(p, 2, 1), en(p, 3, 0), en(p, 4, 0), stroke: objeto)
})
