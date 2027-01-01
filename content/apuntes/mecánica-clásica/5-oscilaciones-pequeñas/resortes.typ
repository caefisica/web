#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Two equal masses between two walls, joined by three equal springs.
#let masa1x = 3.2
#let masa2x = 6.3
#let mesa = 1.0
#let centro = 1.55

// A horizontal zigzag spring from x0 to x1 at height y.
#let resorte(x0, x1, y) = {
  import cetz.draw: line
  let pasos = 10
  let ancho = 0.15
  let puntos = ((x0, y),)
  for i in range(1, pasos) {
    let fraccion = i / pasos
    let lado = if calc.rem(i, 2) == 1 { 1 } else { -1 }
    puntos.push((x0 + (x1 - x0) * fraccion, y + lado * ancho))
  }
  puntos.push((x1, y))
  line(..puntos, stroke: 1.2pt + tinta)
}

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // The floor.
  line((0.0, mesa), (9.6, mesa), stroke: 0.8pt + tenue)

  // The two walls with their hatching.
  line((0.4, mesa), (0.4, 2.4), stroke: 1.4pt + tinta)
  line((9.2, mesa), (9.2, 2.4), stroke: 1.4pt + tinta)
  for i in range(0, 6) {
    let y0 = mesa + 0.15 + i * 0.22
    line((0.4, y0), (0.22, y0 + 0.13), stroke: 0.7pt + tinta)
    line((9.2, y0), (9.38, y0 + 0.13), stroke: 0.7pt + tinta)
  }

  // The two blocks.
  rect((masa1x - 0.35, mesa), (masa1x + 0.35, mesa + 0.7), fill: acento, stroke: none)
  rect((masa2x - 0.35, mesa), (masa2x + 0.35, mesa + 0.7), fill: acento, stroke: none)
  content((masa1x, mesa + 0.35), text(fill: fondo)[$m$])
  content((masa2x, mesa + 0.35), text(fill: fondo)[$m$])

  // The three springs at the height of the blocks' center.
  resorte(0.4, masa1x - 0.35, centro)
  resorte(masa1x + 0.35, masa2x - 0.35, centro)
  resorte(masa2x + 0.35, 9.2, centro)

  // The displacement coordinates below each block.
  line((masa1x, 0.35), (masa1x + 0.45, 0.35), stroke: 0.8pt + calido, mark: (end: ">"))
  content((masa1x + 0.72, 0.33), text(fill: calido)[$x_1$])
  line((masa2x, 0.35), (masa2x + 0.45, 0.35), stroke: 0.8pt + calido, mark: (end: ">"))
  content((masa2x + 0.72, 0.33), text(fill: calido)[$x_2$])
})
