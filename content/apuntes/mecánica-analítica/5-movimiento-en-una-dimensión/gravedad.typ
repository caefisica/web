#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let u(x) = -3 / x
  line((0, 0), (7, 0), stroke: eje, mark: punta)
  line((0, -3.4), (0, 1.7), stroke: eje, mark: punta)
  content((7.1, 0), $x$, anchor: "west")
  content((0, 1.8), $U(x)$, anchor: "south")
  line((1, 0), (1, -3), stroke: guia)
  content((1, 0.12), $R$, anchor: "south")
  line((0, -3), (1, -3), stroke: guia)
  content((-0.15, -3), $-G M m \/ R$, anchor: "east")
  line(..range(0, 81).map(i => (1 + 5.7 * i / 80, u(1 + 5.7 * i / 80))), stroke: curva)
  line((1, 1), (6.7, 1), stroke: (paint: calido, thickness: 2pt))
  content((6.8, 1), $E > 0$, anchor: "west")
  line((1, -1), (3, -1), stroke: (paint: calido, thickness: 2pt))
  line((3, -1), (3, 0), stroke: guia)
  circle((3, -1), radius: 0.09, fill: tinta, stroke: none)
  content((3, 0.12), $x^*$, anchor: "south")
  content((3.2, -1.15), $E < 0$, anchor: "north-west")
})
