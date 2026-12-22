#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let R = 2.8
  let t = 50deg
  let (s, c) = (calc.sin(t), calc.cos(t))
  let q = (R * s, R * c)
  circle((0, 0), radius: R, stroke: eje)
  line((0, -3.3), (0, 4.1), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((0.2, 4.1), $arrow(omega)$, anchor: "west")
  line((0, 0), q, stroke: guia)
  arc((0, 0.8), start: 90deg, stop: 40deg, radius: 0.8, stroke: eje)
  content((0.45, 1.2), $theta$)
  line(q, (q.at(0) + 1.7 * s, q.at(1) + 1.7 * c), ..vec(acento))
  line(q, (q.at(0) - 1.7 * c, q.at(1) + 1.7 * s), ..vec(acento))
  content((q.at(0) + 1.85 * s, q.at(1) + 1.85 * c), [$hat(k)$ (arriba)], anchor: "west")
  content((q.at(0) - 1.7 * c + 0.15, q.at(1) + 1.7 * s + 0.1), [$hat(j)$ (norte)], anchor: "south-west")
  circle(q, radius: 0.2, fill: fondo, stroke: (paint: acento, thickness: 1.2pt))
  let d = 0.14
  line((q.at(0) - d, q.at(1) - d), (q.at(0) + d, q.at(1) + d), stroke: (paint: acento, thickness: 1.2pt))
  line((q.at(0) - d, q.at(1) + d), (q.at(0) + d, q.at(1) - d), stroke: (paint: acento, thickness: 1.2pt))
  content((q.at(0) + 0.35, q.at(1) - 0.2), [$hat(i)$ (este)], anchor: "north-west")
})
