#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 18), (0, 18), ancho: 7.6, alto: 4.4)
  marco(p, xs: (0, 2, 4, 6, 8, 10, 12, 14, 16), ys: (0, 3, 6, 9, 12, 15, 18), nombres: ($t thick "(s)"$, $v thick "(m/s)"$))
  let ps = ((0, 12), (4, 6), (10, 6), (17.3, 16.95)).map(q => en(p, ..q))
  line(..ps, stroke: objeto, mark: punta(acento))
})
