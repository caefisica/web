#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let (o, a, b) = ((0, 0), (1.2, 4), (6, 2.2))
  // m1 = 2 m2: the centre of mass sits a third of the way from m1 to m2.
  let g = (a.at(0) + (b.at(0) - a.at(0)) / 3, a.at(1) + (b.at(1) - a.at(1)) / 3)
  line(o, a, stroke: eje, mark: punta)
  line(o, b, stroke: eje, mark: punta)
  line(o, g, stroke: (paint: calido, thickness: 1.4pt), mark: (end: "stealth", fill: calido))
  line(b, a, stroke: (paint: acento, thickness: 1.4pt), mark: (end: "stealth", fill: acento))
  circle(a, radius: 0.27, fill: tinta, stroke: none)
  circle(b, radius: 0.2, fill: tinta, stroke: none)
  circle(g, radius: 0.09, fill: calido, stroke: none)
  content((-0.15, -0.1), $O$, anchor: "north-east")
  content((a.at(0) - 0.4, a.at(1) + 0.1), $m_1$, anchor: "east")
  content((b.at(0) + 0.35, b.at(1)), $m_2$, anchor: "west")
  content((0.45, 2), $arrow(r)_1$, anchor: "east")
  content((3.4, 1.05), $arrow(r)_2$, anchor: "north-west")
  content((1.75, 1.95), $arrow(R)$, anchor: "north-west")
  content((4.4, 3), $arrow(r)$, anchor: "south-west")
})
