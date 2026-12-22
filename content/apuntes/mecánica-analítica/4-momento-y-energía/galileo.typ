#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let p(x, y, z) = (y - 0.45 * x, z - 0.35 * x)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let ejes(o, n) = {
    let q(x, y, z) = { let a = p(x, y, z); (a.at(0) + o.at(0), a.at(1) + o.at(1)) }
    line(o, q(2, 0, 0), stroke: eje, mark: punta)
    line(o, q(0, 2, 0), stroke: eje, mark: punta)
    line(o, q(0, 0, 2.2), stroke: eje, mark: punta)
    content(q(2.2, 0, 0), n.at(0), anchor: "north-east")
    content(q(0, 2.1, 0), n.at(1), anchor: "west")
    content(q(0, 0, 2.3), n.at(2), anchor: "south")
  }
  let (a, b, r) = ((0, 0), (4.6, 0.9), (6.1, 3.5))
  ejes(a, ($x$, $y$, $z$))
  ejes(b, ($x'$, $y'$, $z'$))
  content((-0.4, 1.5), $F$, anchor: "east")
  content((6.3, 1.7), $F'$, anchor: "west")
  line(a, b, stroke: (paint: tenue, thickness: 1.2pt), mark: (end: "stealth", fill: tenue))
  content((3.1, 0.7), $arrow(V) t$, anchor: "south")
  line(a, r, stroke: (paint: acento, thickness: 1.4pt), mark: (end: "stealth", fill: acento))
  line(b, r, stroke: (paint: calido, thickness: 1.4pt), mark: (end: "stealth", fill: calido))
  content((2.6, 1.7), $arrow(r)$, anchor: "south-east")
  content((5.6, 2.2), $arrow(r)'$, anchor: "west")
  circle(r, radius: 0.1, fill: tinta, stroke: none)
})
