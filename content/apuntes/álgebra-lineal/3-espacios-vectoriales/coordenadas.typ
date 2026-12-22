#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let p(a, b) = (1.9 * a + 0.6 * b, 0.4 * a + 1.4 * b)
  for a in range(4) { line(p(a, 0), p(a, 2), stroke: 0.5pt + tenue.transparentize(45%)) }
  for b in range(3) { line(p(0, b), p(3, b), stroke: 0.5pt + tenue.transparentize(45%)) }

  line(p(1, 0), p(2, 0), stroke: (paint: acento, thickness: 1.2pt, dash: "dashed"))
  line(p(2, 0), p(2, 1), stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"))
  line(p(0, 0), p(2, 1), stroke: 1.5pt + tinta, mark: (end: "stealth", fill: tinta))
  line(p(0, 0), p(1, 0), stroke: 1.5pt + acento, mark: (end: "stealth", fill: acento))
  line(p(0, 0), p(0, 1), stroke: 1.5pt + calido, mark: (end: "stealth", fill: calido))
  content((1.15, -0.1), text(fill: acento)[$u$])
  content((0, 0.85), text(fill: calido)[$v$])
  content((4.65, 2.55), $w$)
})
