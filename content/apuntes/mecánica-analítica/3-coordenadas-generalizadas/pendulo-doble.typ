#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  let (l1, t1, l2, t2) = (2.9, 38deg, 2.7, 27deg)
  let a = (l1 * calc.sin(t1), -l1 * calc.cos(t1))
  let b = (a.at(0) + l2 * calc.sin(t2), a.at(1) - l2 * calc.cos(t2))
  line((-1.6, 0), (1.6, 0), stroke: (paint: tinta, thickness: 1pt))
  for i in range(0, 9) { line((-1.6 + 0.4 * i, 0), (-1.4 + 0.4 * i, 0.22), stroke: (paint: tenue, thickness: 0.5pt)) }
  line((0, 0), (0, -2.6), stroke: guia)
  line(a, (a.at(0), a.at(1) - 2.4), stroke: guia)
  line((0, 0), a, b, stroke: (paint: acento, thickness: 1.4pt))
  arc((0, -1.2), start: -90deg, stop: -90deg + t1, radius: 1.2, stroke: eje)
  content((1.6 * calc.sin(t1 / 2), -1.6 * calc.cos(t1 / 2)), $theta_1$)
  arc((a.at(0), a.at(1) - 1.2), start: -90deg, stop: -90deg + t2, radius: 1.2, stroke: eje)
  content((a.at(0) + 0.4, a.at(1) - 1.62), $theta_2$)
  content((l1 / 2 * calc.sin(t1) + 0.2, -l1 / 2 * calc.cos(t1)), $l_1$, anchor: "south-west")
  content((a.at(0) + l2 / 2 * calc.sin(t2) + 0.2, a.at(1) - l2 / 2 * calc.cos(t2)), $l_2$, anchor: "west")
  for (q, n) in ((a, $m_1$), (b, $m_2$)) {
    circle(q, radius: 0.22, fill: calido, stroke: none)
    content((q.at(0) + 0.38, q.at(1)), n, anchor: "west")
  }
})
