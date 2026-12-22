#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  let o = p(0, 0, 0)
  line(o, p(4.4, 0, 0), stroke: eje, mark: punta)
  line(o, p(0, 4.8, 0), stroke: eje, mark: punta)
  line(o, p(0, 0, 4.2), stroke: eje, mark: punta)
  let (x, y, z) = (2.6, 3.8, 3)
  line(p(x, y, z), p(x, y, 0), p(x, 0, 0), stroke: guia)
  line(p(x, y, 0), p(0, y, 0), stroke: guia)
  line(o, p(x, y, 0), stroke: guia)
  line(p(x, y, z), p(0, 0, z), stroke: guia)
  line(o, p(x, y, z), stroke: (paint: acento, thickness: 1.4pt), mark: (end: "stealth", fill: acento))
  content(p(4.6, 0, 0), $x$, anchor: "north-east")
  content(p(0, 4.9, 0), $y$, anchor: "west")
  content(p(0, 0, 4.3), $z$, anchor: "south")
  content((2.75, 2.1), $arrow(r)$, anchor: "south-west")
})
