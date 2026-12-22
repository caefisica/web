#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let borde = (paint: tinta, thickness: 1pt)
  rect((0, 0), (3.6, 1.6), stroke: borde)
  rect((0.25, 0.25), (3.35, 1.35), stroke: none, fill: calido.transparentize(65%))
  content((1.8, 0.8), $m_(f,1)$)
  rect((3.6, 0.15), (6.2, 1.45), stroke: borde)
  rect((3.85, 0.4), (5.95, 1.2), stroke: none, fill: calido.transparentize(65%))
  content((4.9, 0.8), $m_(f,2)$)
  line((6.2, 0.3), (7.1, 0.3), (7.9, 0.8), (7.1, 1.3), (6.2, 1.3), close: true, stroke: borde)
  content((6.95, 0.8), $m_r$)
  line((0, 0.3), (-0.4, 0.05), (-0.4, 1.55), (0, 1.3), stroke: borde)
  content((1.8, 1.75), [etapa 1], anchor: "south")
  content((4.9, 1.6), [etapa 2], anchor: "south")
  content((1.8, -0.15), $m_(c,1)$, anchor: "north")
  content((4.9, 0), $m_(c,2)$, anchor: "north")
})
