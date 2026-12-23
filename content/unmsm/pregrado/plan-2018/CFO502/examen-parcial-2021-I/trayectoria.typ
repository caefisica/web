#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 10.5), (0, 105), ancho: 5, alto: 4.4)
  marco(p, xs: (0, 2, 4, 6, 8, 10), ys: (0, 20, 40, 60, 80, 100), nombres: ($x thick ("m")$, $z thick ("m")$))
  line(en(p, 0, 100), en(p, 10, 0), stroke: objeto)
})
