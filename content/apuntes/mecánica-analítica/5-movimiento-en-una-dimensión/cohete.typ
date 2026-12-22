#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let flecha(a, b, c) = line(a, b, stroke: (paint: c, thickness: 1.2pt), mark: (end: "stealth", fill: c))
  let nave(x, y) = line((x, y - 0.4), (x + 2.4, y - 0.4), (x + 3.1, y), (x + 2.4, y + 0.4), (x, y + 0.4), close: true, stroke: (paint: tinta, thickness: 1pt), fill: fondo)
  nave(2.4, 2.6)
  content((3.75, 2.6), $m$)
  flecha((5.8, 2.6), (7.1, 2.6), acento)
  content((7.2, 2.6), $v$, anchor: "west")
  content((-0.6, 2.6), [antes], anchor: "east")
  nave(3, 0)
  content((4.3, 0), $m - Delta m'$)
  flecha((6.4, 0), (8, 0), acento)
  content((8.1, 0), $v + Delta v$, anchor: "west")
  circle((1.6, 0), radius: 0.24, stroke: (paint: tinta, thickness: 1pt), fill: fondo)
  content((1.6, 0.35), $Delta m'$, anchor: "south")
  flecha((1.2, 0), (0.2, 0), calido)
  content((0.6, -0.2), $u$, anchor: "north")
  content((-0.6, 0), [después], anchor: "east")
})
