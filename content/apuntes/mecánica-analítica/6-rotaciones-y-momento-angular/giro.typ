#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The tip of r moves along a horizontal circle, drawn as a flat ellipse.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let c = (0, 3.2)
  let (a, b) = (2.1, 0.6)
  let en(t) = (c.at(0) + a * calc.cos(t), c.at(1) + b * calc.sin(t))
  circle(c, radius: (a, b), stroke: guia)
  line((0, 0), (0, 4.9), ..vec(tinta))
  content((0.15, 4.8), $delta arrow(theta)$, anchor: "west")
  let q = en(-50deg)
  let s = en(0deg)
  line(c, q, stroke: guia)
  line(c, s, stroke: guia)
  line((0, 0), q, ..vec(acento))
  line((0, 0), s, ..vec(acento))
  line(q, s, ..vec(calido))
  content((0.88, 2.15), $arrow(r)$, anchor: "east")
  content((1.6, 1.8), $arrow(r) + delta arrow(r)$, anchor: "west")
  content((2.05, 2.75), $delta arrow(r)$, anchor: "north-west")
  content((0.65, 3.3), $delta theta$, anchor: "south")
  arc((0, 1), start: 90deg, stop: 63deg, radius: 1, stroke: eje)
  content((0.27, 1.3), $alpha$)
})
