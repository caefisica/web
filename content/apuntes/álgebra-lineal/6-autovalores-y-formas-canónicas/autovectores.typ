#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A = [[2, 1], [1, 2]]: (1, 1) goes to (3, 3), (1, -1) stays, (0, 1) goes to (1, 2).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  line((-1.4, 0), (4, 0), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
  line((0, -1.6), (0, 3.4), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
  line((-1.2, -1.2), (3.4, 3.4), stroke: (paint: acento, thickness: 0.7pt, dash: "dashed"))
  line((-1.2, 1.2), (1.5, -1.5), stroke: (paint: acento, thickness: 0.7pt, dash: "dashed"))

  let v(p, color, w) = line((0, 0), p, stroke: w + color, mark: (end: "stealth", fill: color))
  v((3, 3), acento.transparentize(45%), 1.4pt)
  v((1, 1), acento, 2pt)
  v((1, -1), acento, 2pt)
  v((1, 2), calido.transparentize(45%), 1.4pt)
  v((0, 1), calido, 2pt)

  content((1.25, 0.72), $(1, 1)$, anchor: "west")
  content((3.2, 2.85), $(3, 3)$, anchor: "west")
  content((1.2, -0.85), $(1, -1)$, anchor: "west")
  content((-0.15, 0.95), $(0, 1)$, anchor: "east")
  content((0.95, 2.3), $(1, 2)$)
})
