#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  line((-4.6, 0), (4.6, 0), stroke: eje, mark: punta)
  line((0, -3), (0, 3.1), stroke: eje, mark: punta)
  content((4.7, 0), $q$, anchor: "west")
  content((0, 3.2), $p$, anchor: "south")
  for (k, c) in ((0.4, tenue), (0.7, tenue), (1, acento)) {
    let en(t) = (3.9 * k * calc.cos(t), 2.4 * k * calc.sin(t))
    line(..range(0, 73).map(i => en(-i * 5deg)), close: true, stroke: (paint: c, thickness: 1.4pt))
    for a in (45deg, 225deg) {
      line(en(a), en(a - 3deg), stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
    }
  }
})
