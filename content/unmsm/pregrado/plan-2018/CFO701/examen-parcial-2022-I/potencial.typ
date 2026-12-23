#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((-2.7, -2.7), (2.7, 2.7), fill: relleno, stroke: none)
  for r in (2.4, 1.9, 1.4, 0.9) { circle((0, 0), radius: r, fill: acento.transparentize(90%), stroke: none) }
  circle((0, 0), radius: 1.9, stroke: guia)
  circle((0, 0), radius: 0.2, stroke: borde)
  for s in (45deg, 135deg) { line(polar(0.2, s), polar(0.2, s + 180deg), stroke: borde) }
  rotulo((0, -0.2), $arrow(A)$, ancla: "north")
  flecha((1.9, -0.45), (1.9, 0.45), color: calido, grosor: 1.2pt)
  rotulo((1.9, -0.45), text(calido, $arrow(B)$ + [?]), ancla: "north-west", sep: 0.02)
  flecha((-2.3, 1.7), (-1.6, 1.7), nombre: $hat(x)$)
  flecha((-2.3, 1.7), (-2.3, 2.4), nombre: $hat(y)$, ancla: "west")
  punto((-2.3, 1.7), nombre: $hat(z)$, ancla: "north", radio: 0.05)
})
