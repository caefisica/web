#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 11.6), (0, 10.6), ancho: 7.6, alto: 4.4)
  marco(p, xs: (..range(12)), ys: (0, 2, 4, 6, 8, 10), nombres: ($t thick "(s)"$, $x thick "(m)"$))
  let ps = ((0, 2), (2, 10), (4, 4), (6, 8), (8, 6), (11.2, 6)).map(q => en(p, ..q))
  line(..ps, stroke: objeto, mark: punta(acento))
})
