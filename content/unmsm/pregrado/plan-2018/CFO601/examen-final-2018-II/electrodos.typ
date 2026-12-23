#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for x in range(1, 9) { for y in range(1, 7) { circle((0.62 * x, 0.6 * y), radius: 0.03, fill: tenue, stroke: none) } }
  line((0, 0.12), (0, 4), stroke: (paint: calido, thickness: 2.4pt))
  line((0.12, 0), (5.3, 0), stroke: (paint: acento, thickness: 2.4pt))
  rotulo((0, 2.1), $phi.alt_0$, ancla: "east", sep: 0.2)
  content((2.79, 2.1), box(fill: fondo, inset: 3pt, $epsilon, g$))
  cable((4.8, 0), (4.8, -0.5))
  tierra((4.8, -0.5))
})
