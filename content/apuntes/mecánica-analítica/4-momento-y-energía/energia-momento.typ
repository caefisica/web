#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let m = 1.5
  line((-3.8, 0), (3.8, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 4.4), stroke: eje, mark: punta)
  content((3.9, 0), $p$, anchor: "west")
  content((0, 4.5), $E$, anchor: "south")
  line((-3.5, 3.5), (0, 0), (3.5, 3.5), stroke: (paint: calido, thickness: 1.2pt, dash: "densely-dashed"))
  line(..range(0, 61).map(i => {
    let p = -3.5 + 7 * i / 60
    (p, calc.sqrt(m * m + p * p))
  }), stroke: (paint: acento, thickness: 1.4pt))
  content((0.12, m + 0.25), $m c^2$, anchor: "south-west")
  content((2.7, 2.3), $m = 0$, anchor: "north-west")
  content((2.3, 3.1), $m != 0$, anchor: "south-east")
})
