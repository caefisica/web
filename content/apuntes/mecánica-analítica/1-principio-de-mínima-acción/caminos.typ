#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let a = (0.8, 0.9)
#let b = (6.4, 3.5)
// The straight line between the ends plus sine terms, so every path shares them.
#let camino(c1, c2) = range(0, 61).map(i => {
  let s = i / 60
  (
    a.at(0) + (b.at(0) - a.at(0)) * s,
    a.at(1) + (b.at(1) - a.at(1)) * s + c1 * calc.sin(calc.pi * s) + c2 * calc.sin(2 * calc.pi * s),
  )
})

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  line((0, 0), (7.4, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 5.2), stroke: eje, mark: punta)
  content((7.5, 0), $t$, anchor: "west")
  content((0, 5.3), $x$, anchor: "south")
  for (p, nt, nx) in ((a, $t_1$, $x_1$), (b, $t_2$, $x_2$)) {
    line((p.at(0), 0), p, (0, p.at(1)), stroke: guia)
    content((p.at(0), -0.2), nt, anchor: "north")
    content((-0.2, p.at(1)), nx, anchor: "east")
  }
  for (c1, c2) in ((1.7, 0.1), (-1.1, 0.1), (0.2, 0.9), (0.1, -0.8)) {
    line(..camino(c1, c2), stroke: (paint: tenue, thickness: 0.8pt))
  }
  line(..camino(0.75, 0), stroke: (paint: acento, thickness: 1.5pt))
  for p in (a, b) { circle(p, radius: 0.09, fill: tinta, stroke: none) }
})
