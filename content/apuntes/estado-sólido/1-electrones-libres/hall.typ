#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// x points right, y up and z at the reader. J is along +x and B along +z, so an
// electron moves along -x and -e v x B pushes it along -y.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  rect((0, 0), (8, 3), stroke: (paint: tinta, thickness: 0.8pt))
  for i in range(9) {
    let x = 0.6 + i * 0.85
    content((x, 0.22), text(fill: acento)[$-$])
    content((x, 2.78), text(fill: calido)[$+$])
  }
  line((-1.3, 1.5), (-0.2, 1.5), stroke: 1pt + tinta, mark: (end: "stealth", fill: tinta))
  content((-0.75, 1.65), $J_x$, anchor: "south")

  circle((4.2, 1.7), radius: 0.12, fill: acento, stroke: none)
  line((4.05, 1.7), (2.7, 1.7), stroke: 1pt + acento, mark: (end: "stealth", fill: acento))
  content((2.6, 1.7), text(fill: acento)[$bold(v)$], anchor: "east")
  line((4.2, 1.55), (4.2, 0.6), stroke: 1pt + acento, mark: (end: "stealth", fill: acento))
  content((4.35, 0.95), text(fill: acento)[$-e bold(v) times bold(B)$], anchor: "west")

  line((7, 2.4), (7, 0.7), stroke: 1pt + calido, mark: (end: "stealth", fill: calido))
  content((7.15, 1.55), text(fill: calido)[$E_y$], anchor: "west")

  circle((0.9, 1.5), radius: 0.17, stroke: 0.8pt + tinta)
  circle((0.9, 1.5), radius: 0.05, fill: tinta, stroke: none)
  content((1.2, 1.5), $bold(B)$, anchor: "west")
})
