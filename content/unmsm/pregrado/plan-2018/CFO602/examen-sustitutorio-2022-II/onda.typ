#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 40), (-14, 14), ancho: 9, alto: 3.2)
  marco(p, xs: (0, 10, 20, 30, 40), ys: (-12, 0, 12), nombres: ($t thick ("ms")$, $v thick ("V")$))
  line(..((0, 12), (10, 12), (10, -12), (20, -12), (20, 12), (30, 12), (30, -12), (40, -12)).map(q => en(p, ..q)), stroke: objeto)
})
