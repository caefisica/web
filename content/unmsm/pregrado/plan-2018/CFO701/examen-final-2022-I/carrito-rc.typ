#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  ejes((-4.8, 4.2), (-0.8, 3.7), nombres: ($x$, $y$))
  condensador((-3.7, 0.34), (-3.7, 1.8), nombre: $C$, ancla: "west")
  resistencia((-3.7, 1.8), (-1.3, 1.8), nombre: $R$, ancla: "north")
  cable((-1.3, 1.8), (-1.3, 0.34), (-3.7, 0.34))
  for x in (-3.2, -1.8) { circle((x, 0.17), radius: 0.17, fill: fondo, stroke: borde) }
  cota((-4.3, 0.34), (-4.3, 1.8), $a$, ancla: "east")
  flecha((-2.9, 2.5), (-1.5, 2.5), nombre: $arrow(v) = v_0 hat(x)$, en: 0.5, ancla: "south", color: acento, grosor: 1pt)
  for x in range(6) { for y in range(6) { circle((0.5 + 0.55 * x, 0.4 + 0.55 * y), radius: 0.05, fill: calido, stroke: none) } }
  rotulo((1.9, 3.3), text(calido, $arrow(B) = B_0 hat(z)$), ancla: "south")
  content((-0.3, -1.3))[(b) circuito RC]
})
