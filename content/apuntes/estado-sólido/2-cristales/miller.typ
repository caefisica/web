#import "/assets/typst/figura.typ": *
#show: figura

// The plane that cuts the axes at 3 a1, 2 a2 and 6 a3.
#let (e1, e2, e3) = ((-0.62, -0.5), (1.15, 0), (0, 0.72))
#let en-red(i, j, k) = (
  i * e1.at(0) + j * e2.at(0) + k * e3.at(0),
  i * e1.at(1) + j * e2.at(1) + k * e3.at(1),
)

#lienzo({
  import cetz.draw: *

  let (corte-1, corte-2, corte-3) = (en-red(3, 0, 0), en-red(0, 2, 0), en-red(0, 0, 6))
  flecha((0, 0), en-red(4.2, 0, 0), nombre: $bold(a)_1$, ancla: "north-east", sep: 0.08)
  flecha((0, 0), en-red(0, 3.3, 0), nombre: $bold(a)_2$, ancla: "west", sep: 0.08)
  flecha((0, 0), en-red(0, 0, 7), nombre: $bold(a)_3$, ancla: "south", sep: 0.08)
  line(corte-1, corte-2, corte-3, close: true, fill: acento.transparentize(75%), stroke: 1.1pt + acento)

  for i in range(1, 5) { circle(en-red(i, 0, 0), radius: 0.05, fill: tinta, stroke: none) }
  for j in range(1, 4) { circle(en-red(0, j, 0), radius: 0.05, fill: tinta, stroke: none) }
  for k in range(1, 7) { circle(en-red(0, 0, k), radius: 0.05, fill: tinta, stroke: none) }

  rotulo(corte-1, text(fill: calido)[$3$], ancla: "south-east", sep: 0.12)
  rotulo(corte-2, text(fill: calido)[$2$], ancla: "north", sep: 0.15)
  rotulo(corte-3, text(fill: calido)[$6$], ancla: "east", sep: 0.15)
})
