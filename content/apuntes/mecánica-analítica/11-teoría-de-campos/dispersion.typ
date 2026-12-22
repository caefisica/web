#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let curva = (paint: acento, thickness: 1.4pt)
  line((0, 0), (7, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 6), stroke: eje, mark: punta)
  content((7.15, 0), $k$, anchor: "west")
  content((0.2, 6), $omega$, anchor: "west")
  line((0, 0), (5.6, 5.6), stroke: guia)
  line(..range(0, 41).map(i => {
    let k = 5.3 * i / 40
    (k, calc.sqrt(k * k + 4))
  }), stroke: curva)
  circle((0, 2), radius: 0.09, fill: tinta, stroke: none)
  content((-0.2, 2), $m$, anchor: "east")
  content((4.3, 5), $omega = sqrt(k^2 + m^2)$, anchor: "south-east")
  content((3.6, 3.1), $omega = k$, anchor: "west")
})
