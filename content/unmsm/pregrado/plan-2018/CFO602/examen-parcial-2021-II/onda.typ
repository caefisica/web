#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-40, 60), (-8, 7), ancho: 9, alto: 3.4)
  marco(p, xs: (-40, -20, 0, 20, 40, 60), ys: (-5, 0, 5), nombres: ($t thick ("µs")$, $V_i thick ("V")$))
  line(..((-40, -5), (-20, -5), (-20, 5), (0, 5), (0, -5), (20, -5), (20, 5), (40, 5), (40, -5), (60, -5)).map(q => en(p, ..q)), stroke: objeto)
  cota(en(p, -20, -6.2), en(p, 20, -6.2), box(fill: fondo, inset: 2pt)[40 µs], ancla: "north", sep: 0.05)
})
