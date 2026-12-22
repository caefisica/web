#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let o = p(0, 0, 0)
  line(o, p(3.4, 0, 0), stroke: eje, mark: punta)
  line(o, p(0, 4.2, 0), stroke: eje, mark: punta)
  line(o, p(0, 0, 3.8), stroke: eje, mark: punta)
  content(p(3.6, 0, 0), $x$, anchor: "north-east")
  content(p(0, 4.3, 0), $y$, anchor: "west")
  content(p(0, 0, 3.9), $z$, anchor: "south")
  line((2.4, 3), (2.4, 1.3), stroke: (paint: calido, thickness: 1.4pt), mark: (end: "stealth", fill: calido))
  circle((2.4, 3), radius: 0.12, fill: tinta, stroke: none)
  content((2.6, 1.9), $m arrow(g)$, anchor: "west")
})
