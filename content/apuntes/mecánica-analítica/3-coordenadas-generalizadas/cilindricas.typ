#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  let o = p(0, 0, 0)
  line(o, p(4.4, 0, 0), stroke: eje, mark: punta)
  line(o, p(0, 4.8, 0), stroke: eje, mark: punta)
  line(o, p(0, 0, 4.2), stroke: eje, mark: punta)
  content(p(4.6, 0, 0), $x$, anchor: "north-east")
  content(p(0, 4.9, 0), $y$, anchor: "west")
  content(p(0, 0, 4.3), $z$, anchor: "south")
  let (r, f, z) = (4, 58deg, 3)
  let (x, y) = (r * calc.cos(f), r * calc.sin(f))
  line(p(0, 0, z), p(x, y, z), stroke: guia)
  line(p(x, y, z), p(x, y, 0), stroke: (paint: calido, thickness: 1.2pt))
  line(o, p(x, y, 0), stroke: (paint: acento, thickness: 1.4pt))
  line(..range(0, 21).map(i => p(1.5 * calc.cos(f * i / 20), 1.5 * calc.sin(f * i / 20), 0)), stroke: eje)
  content(p(2.35 * calc.cos(f / 2), 2.35 * calc.sin(f / 2), 0), $phi.alt$)
  let m = p(x * 0.62, y * 0.62, 0)
  content((m.at(0), m.at(1) + 0.1), $r$, anchor: "south-west")
  let h = p(x, y, z / 2)
  content((h.at(0) + 0.15, h.at(1)), $z$, anchor: "west")
  circle(p(x, y, z), radius: 0.12, fill: tinta, stroke: none)
})
