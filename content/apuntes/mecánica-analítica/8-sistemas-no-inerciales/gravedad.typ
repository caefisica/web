#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The centrifugal arrow is exaggerated: the real one is 1/300 of g.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let R = 3
  let t = 45deg
  let q = (R * calc.sin(t), R * calc.cos(t))
  circle((0, 0), radius: R, stroke: eje)
  line((0, -3.5), (0, 4.3), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((0.2, 4.3), $arrow(omega)$, anchor: "west")
  line((0, 0), q, stroke: guia)
  arc((0, 0.8), start: 90deg, stop: 45deg, radius: 0.8, stroke: eje)
  content((0.4, 1.2), $theta$)
  let g = (q.at(0) - 1.35, q.at(1) - 1.35)
  let c = (q.at(0) + 0.9, q.at(1))
  let s = (g.at(0) + 0.9, g.at(1))
  line(g, s, stroke: guia)
  line(c, s, stroke: guia)
  line(q, g, ..vec(tinta))
  line(q, c, ..vec(calido))
  line(q, s, ..vec(acento))
  content((g.at(0) + 0.35, g.at(1) + 0.75), $arrow(g)$, anchor: "south-east")
  content((c.at(0) + 0.15, c.at(1)), $-arrow(omega) times (arrow(omega) times arrow(r)')$, anchor: "west")
  content((s.at(0) + 0.1, s.at(1) - 0.05), $arrow(g)^*$, anchor: "north")
})
