#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let mc = 0.511
#let v2(t) = 8.988 * t * (t + 2 * mc) / calc.pow(t + mc, 2)
#let (sx, sy) = (0.42, 0.45)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  line((0, 0), (7.2, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 5), stroke: eje, mark: punta)
  content((7.3, 0), [$T$ (MeV)], anchor: "west")
  content((0, 5.1), [$v^2$ ($10^16$ m²/s²)], anchor: "south")
  for t in (5, 10, 15) {
    line((t * sx, 0), (t * sx, -0.12), stroke: eje)
    content((t * sx, -0.22), [#t], anchor: "north")
  }
  for v in (3, 6, 9) {
    line((0, v * sy), (-0.12, v * sy), stroke: eje)
    content((-0.22, v * sy), [#v], anchor: "east")
  }
  line((0, 8.988 * sy), (6.9, 8.988 * sy), stroke: guia)
  content((6.95, 8.988 * sy), $c^2$, anchor: "west")
  line(..range(0, 121).map(i => {
    let t = 16 * calc.pow(i / 120, 3)
    (t * sx, v2(t) * sy)
  }), stroke: (paint: acento, thickness: 1.4pt))
  for (t, v) in ((0.5, 6.8), (1.0, 7.5), (1.5, 8.3), (4.5, 8.8), (15, 9.0)) {
    circle((t * sx, v * sy), radius: 0.1, fill: calido, stroke: none)
  }
})
