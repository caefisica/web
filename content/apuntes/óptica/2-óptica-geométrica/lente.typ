#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A thin lens with f = 2 and the object at s = 3, so s' = 6 and M = -2.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let f = 2
  let s = 3
  let sp = 6
  let h = 1.1
  let hp = -2 * h
  let rayo(..p) = line(..p, stroke: 1pt + acento)

  line((-4, 0), (7, 0), stroke: 0.8pt + tenue)
  line((0, -2.7), (0, 1.9), stroke: 1.2pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))

  rayo((-s, h), (0, h), (sp, hp))
  rayo((-s, h), (sp, hp))
  rayo((-s, h), (0, hp), (sp, hp))

  line((-s, 0), (-s, h), stroke: 2pt + tinta, mark: (end: "stealth", fill: tinta))
  line((sp, 0), (sp, hp), stroke: 2pt + calido, mark: (end: "stealth", fill: calido))

  for (x, t) in ((-f, $F$), (f, $F'$)) {
    circle((x, 0), radius: 0.07, fill: tinta, stroke: none)
    content((x, 0), t, anchor: "south", padding: 0.14)
  }
  content((-s, 0), [objeto], anchor: "north", padding: 0.14)
  content((sp, 0), text(fill: calido)[imagen], anchor: "south", padding: 0.14)
})
