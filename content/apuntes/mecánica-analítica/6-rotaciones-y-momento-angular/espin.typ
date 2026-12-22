#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  circle((0, 0), radius: (4.2, 1.3), stroke: guia)
  circle((0, 0), radius: 0.4, fill: calido, stroke: none)
  let q = (4.2 * calc.cos(-35deg), 1.3 * calc.sin(-35deg))
  line((0, 0), q, stroke: eje, mark: punta)
  content((1.6, -0.5), $arrow(R)$, anchor: "north")
  line(q, (q.at(0) + 1.35, q.at(1) + 0.55), stroke: eje, mark: punta)
  content((q.at(0) + 1.45, q.at(1) + 0.45), $arrow(P)$, anchor: "west")
  line((0, 0), (0, 2.8), ..vec(acento))
  content((0.15, 2.7), $arrow(R) times arrow(P)$, anchor: "west")
  let e = (q.at(0) + 0.55, q.at(1) + 1.5)
  line(q, e, ..vec(calido))
  circle(q, radius: 0.28, fill: acento, stroke: none)
  content((e.at(0) + 0.12, e.at(1)), $arrow(J)'$, anchor: "west")
})
