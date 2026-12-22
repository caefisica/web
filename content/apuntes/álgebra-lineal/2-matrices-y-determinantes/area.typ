#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.1cm, {
  import cetz.draw: *

  grid((0, 0), (4.4, 3.4), step: 1, stroke: 0.4pt + tenue.transparentize(65%))
  line((0, 0), (4.8, 0), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
  line((0, 0), (0, 3.7), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
  line((0, 0), (3, 1), (4, 3), (1, 2), close: true, fill: acento.transparentize(85%), stroke: 0.8pt + acento)
  line((0, 0), (3, 1), stroke: 1.5pt + acento, mark: (end: "stealth", fill: acento))
  line((0, 0), (1, 2), stroke: 1.5pt + calido, mark: (end: "stealth", fill: calido))
  content((3.65, 0.85), text(fill: acento)[$(3, 1)$])
  content((0.75, 2.3), text(fill: calido)[$(1, 2)$])
  content((2, 1.5), [área 5])
})
