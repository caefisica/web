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
  let (r, t, f) = (4.6, 48deg, 58deg)
  let e(r, t, f) = p(r * calc.sin(t) * calc.cos(f), r * calc.sin(t) * calc.sin(f), r * calc.cos(t))
  line(o, e(r * calc.sin(t), 90deg, f), e(r, t, f), stroke: guia)
  line(o, e(r, t, f), stroke: (paint: acento, thickness: 1.4pt))
  line(..range(0, 21).map(i => e(1.5, t * i / 20, f)), stroke: eje)
  content(e(1.95, t / 2, f), $theta$)
  line(..range(0, 21).map(i => e(1.4, 90deg, f * i / 20)), stroke: eje)
  content(e(2.3, 90deg, f / 2), $phi.alt$)
  let m = e(r * 0.72, t, f)
  content((m.at(0) - 0.1, m.at(1) + 0.15), $r$, anchor: "south-east")
  circle(e(r, t, f), radius: 0.12, fill: tinta, stroke: none)
})
