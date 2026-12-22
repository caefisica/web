#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let ex = 5
  let ey = 0.42
  let f(s) = 1 / (1 - s * s)
  line((0, 0), (5.8, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 4.6), stroke: eje, mark: punta)
  content((5.9, 0), $v_0 \/ v_e$, anchor: "west")
  content((0, 4.7), $x^* \/ R$, anchor: "south")
  line((ex, 0), (ex, 4.4), stroke: guia)
  line(..range(0, 96).map(i => i / 100).filter(s => f(s) <= 10.4).map(s => (ex * s, ey * f(s))), stroke: curva)
  for v in (1, 5, 10) {
    line((-0.08, ey * v), (0.08, ey * v), stroke: eje)
    content((-0.2, ey * v), [#v], anchor: "east")
  }
  line((ex / 2, -0.08), (ex / 2, 0.08), stroke: eje)
  content((ex / 2, -0.2), $0","5$, anchor: "north")
  content((ex, -0.2), $1$, anchor: "north")
})
