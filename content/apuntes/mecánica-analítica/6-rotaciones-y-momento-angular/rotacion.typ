#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  line((-0.4, 0), (4.6, 0), stroke: eje, mark: punta)
  line((0, -0.4), (0, 4), stroke: eje, mark: punta)
  content((4.7, 0), $x$, anchor: "west")
  content((0, 4.1), $y$, anchor: "south")
  let a = 25deg
  let b = 65deg
  let r = 3.7
  let q = (r * calc.cos(a), r * calc.sin(a))
  let s = (r * calc.cos(b), r * calc.sin(b))
  arc((r, 0), start: 0deg, stop: 90deg, radius: r, stroke: guia)
  line((0, 0), q, ..vec(acento))
  line((0, 0), s, ..vec(calido))
  content((q.at(0) + 0.15, q.at(1) + 0.1), $arrow(r)$, anchor: "west")
  content((s.at(0) + 0.1, s.at(1) + 0.15), $arrow(r)'$, anchor: "south-west")
  arc((1.3, 0), start: 0deg, stop: a, radius: 1.3, stroke: eje)
  content((1.65 * calc.cos(a / 2), 1.65 * calc.sin(a / 2)), $phi.alt$)
  arc((1.7 * calc.cos(a), 1.7 * calc.sin(a)), start: a, stop: b, radius: 1.7, stroke: eje, mark: punta)
  content((2.1 * calc.cos(45deg), 2.1 * calc.sin(45deg)), $theta$)
})
