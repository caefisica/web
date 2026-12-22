#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  circle((0, 0), radius: (2.8, 1.9), stroke: (paint: acento, thickness: 1.4pt), fill: fondo)
  content((0, 0), $V$)
  content((0, -2.05), $partial V$, anchor: "north")
  for y in (-0.8, 0, 0.8) {
    line((-4.2, y), (-2, y), ..vec(tenue))
    line((1.9, y), (4.6, y), ..vec(tenue))
  }
  content((4.75, 0), $arrow(J)$, anchor: "west")
  let a = 60deg
  let q = (2.8 * calc.cos(a), 1.9 * calc.sin(a))
  let n = (calc.cos(a) / 2.8, calc.sin(a) / 1.9)
  let l = calc.sqrt(n.at(0) * n.at(0) + n.at(1) * n.at(1))
  line(q, (q.at(0) + 1.3 * n.at(0) / l, q.at(1) + 1.3 * n.at(1) / l), ..vec(calido))
  circle(q, radius: 0.09, fill: tinta, stroke: none)
  content((q.at(0) + 1.5 * n.at(0) / l, q.at(1) + 1.45 * n.at(1) / l), $d arrow(sigma)$, anchor: "west")
})
