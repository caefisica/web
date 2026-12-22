#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Four conics with the same focus and the same p.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let p = 1.3
  let conica(e, lim, c) = line(..range(0, 121).map(i => {
    let t = -lim + 2 * lim * i / 120
    let r = p / (1 + e * calc.cos(t))
    (r * calc.cos(t), r * calc.sin(t))
  }), stroke: (paint: c, thickness: 1.4pt))
  line((-5.2, 0), (2.4, 0), stroke: eje, mark: punta)
  line((0, -3.9), (0, 4), stroke: eje, mark: punta)
  content((2.5, 0), $x$, anchor: "west")
  content((0.15, 4), $y$, anchor: "west")
  conica(0, 180deg, tenue)
  conica(0.7, 180deg, acento)
  conica(1, 135deg, tinta)
  conica(1.6, 113deg, calido)
  circle((0, 0), radius: 0.11, fill: tinta, stroke: none)
  content((-1.3, -0.3), text(fill: tenue)[círculo], anchor: "north-east")
  content((-4.4, 0.35), text(fill: acento)[elipse], anchor: "south-east")
  content((-3.25, 3.2), [parábola], anchor: "east")
  content((-1.45, 3.3), text(fill: calido)[hipérbola], anchor: "south")
})
