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
  let previa = (paint: tenue, thickness: 1.2pt)
  rect((0, 3.2), (11, 3.9), stroke: eje, fill: fondo)
  line((-1.6, 3.55), (-0.1, 3.55), ..vec(calido))
  content((-0.9, 3.95), [golpe], anchor: "south")
  content((5.5, 3.55), [barra])
  line((0, 0), (11.6, 0), stroke: eje, mark: punta)
  line((0, -0.2), (0, 2.4), stroke: eje, mark: punta)
  content((11.75, 0), $x$, anchor: "west")
  content((0.2, 2.4), $phi.alt$, anchor: "west")
  let pulso(c) = range(0, 61).map(i => {
    let x = c - 1.8 + 3.6 * i / 60
    (x, 1.5 * calc.exp(-calc.pow((x - c) / 0.6, 2)))
  })
  line(..pulso(3), stroke: previa)
  line(..pulso(8), stroke: curva)
  content((3, 1.65), $t_1$, anchor: "south")
  content((8, 1.65), $t_2$, anchor: "south")
  line((3, 0), (3, -0.75), stroke: guia)
  line((8, 0), (8, -0.75), stroke: guia)
  line((3, -0.6), (8, -0.6), stroke: eje, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((5.5, -0.75), $v (t_2 - t_1)$, anchor: "north")
})
