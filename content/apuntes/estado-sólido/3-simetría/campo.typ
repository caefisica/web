#import "/assets/typst/figura.typ": *
#show: figura

// The five d levels of an ion: together when it is alone, and split in a
// triple and a double level inside an octahedron.
#let ancho = 0.8

#let nivel(x, y, cuantos, color) = for i in range(cuantos) {
  let inicio = x + i * (ancho + 0.15)
  cetz.draw.line((inicio, y), (inicio + ancho, y), stroke: color + 1.6pt)
}

#let discontinua = (paint: tenue, thickness: 0.6pt, dash: "dashed")

#lienzo({
  let (bajo, medio, alto) = (-0.8, 0, 1.2)
  nivel(0, medio, 5, tinta)
  nivel(7, alto, 2, calido)
  nivel(7, bajo, 3, acento)

  cetz.draw.line((4.7, medio), (6.85, alto), stroke: discontinua)
  cetz.draw.line((4.7, medio), (6.85, bajo), stroke: discontinua)

  rotulo((2.3, medio), [Ion aislado], ancla: "north", sep: 0.25)
  rotulo((8.8, alto), text(fill: calido)[$e_g$: $d_(z^2)$, $d_(x^2 - y^2)$], ancla: "west", sep: 0.15)
  rotulo((9.75, bajo), text(fill: acento)[$t_(2g)$: $d_(x y)$, $d_(y z)$, $d_(z x)$], ancla: "west", sep: 0.15)
  flecha((7.4, bajo + 0.1), (7.4, alto - 0.1), nombre: $Delta_0$, en: 0.5, ancla: "west", sep: 0.1)
})
