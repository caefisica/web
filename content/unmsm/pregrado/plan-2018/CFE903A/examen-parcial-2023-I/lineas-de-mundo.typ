#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  ejes((-0.8, 4.6), (-0.8, 4.8), nombres: ($x$, $c t$))
  line((0, 0), (0, 4), stroke: (paint: acento, thickness: 3pt))
  rotulo((0, 2.4), text(acento)[a) reposo], ancla: "east", sep: 0.2)
  line((0, 0), (1.7, 4), stroke: objeto)
  rotulo((1.7, 4), text(acento)[c) con masa], ancla: "south")
  line((0, 0), (3.9, 3.9), stroke: (paint: calido, thickness: 1.4pt, dash: "dashed"))
  rotulo((3.9, 3.9), text(calido)[b) sin masa], ancla: "west")
  line((0, 0), (4, 1.6), stroke: segundo)
  rotulo((4, 1.6), text(calido)[d) taquión], ancla: "west")
})
