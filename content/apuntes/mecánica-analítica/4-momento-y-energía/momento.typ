#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let c = 5.4
  line((0, 0), (6.6, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 5), stroke: eje, mark: punta)
  content((6.7, 0), $v$, anchor: "west")
  content((0, 5.1), $p$, anchor: "south")
  line((c, 0), (c, 4.8), stroke: guia)
  content((c, -0.2), $c$, anchor: "north")
  line((0, 0), (c, 1.6), stroke: guia)
  line(..range(0, 61).map(i => {
    let b = 0.9429 * calc.sin(i / 60 * 90deg)
    (b * c, 1.6 * b / calc.sqrt(1 - b * b))
  }), stroke: (paint: acento, thickness: 1.4pt))
  content((3.9, 1.0), $m v$, anchor: "north-west")
})
