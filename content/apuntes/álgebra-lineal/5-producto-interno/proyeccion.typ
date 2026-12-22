#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  line((0, 0), (5.4, 0), stroke: 1.3pt + tinta, mark: (end: "stealth", fill: tinta))
  line((3.4, 0), (3.4, 2.3), stroke: (paint: tenue, thickness: 1pt, dash: "dashed"))
  line((3.4, 0.25), (3.15, 0.25), (3.15, 0), stroke: 0.7pt + tenue)
  line((0, 0), (3.4, 2.3), stroke: 1.5pt + acento, mark: (end: "stealth", fill: acento))
  line((0, 0), (3.4, 0), stroke: 2pt + calido, mark: (end: "stealth", fill: calido))
  content((5.65, 0), $u$)
  content((1.55, 1.45), text(fill: acento)[$v$])
  content((1.7, -0.38), text(fill: calido)[$"proy"_u v$])
  content((3.55, 1.15), $v - "proy"_u v$, anchor: "west")
})
