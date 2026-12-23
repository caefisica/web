#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 9.6), (0, 10), ancho: 7.6, alto: 4.4)
  marco(p, xs: (..range(10)), ys: (0, 2, 4, 6, 8, 10), nombres: ($t thick "(s)"$, $v thick "(m/s)"$))
  let ps = ((0, 2), (3, 6), (6, 6), (9, 9)).map(q => en(p, ..q))
  line(..ps, stroke: objeto)
})
