#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let placa(y) = {
    circle((0, y), radius: (2.7, 0.5), fill: fondo, stroke: none)
    circle((0, y), radius: (2.7, 0.5), fill: relleno, stroke: borde)
  }
  cable((0, 0), (0, -1.7), (-3.7, -1.7))
  fuente((-3.7, 2.7), (-3.7, -1.7), nombre: $V(t)$, ancla: "east")
  placa(0)
  placa(0.8)
  cable((0, 0.8), (0, 2.7), (-3.7, 2.7))
  flecha((0, 0.8), (0, 1.9), nombre: $hat(z)$, ancla: "west", color: acento, grosor: 1.1pt)
  flecha((0, 0.8), (-2.2, 0.52), nombre: $R$, en: 0.5, ancla: "north")
  for y in (0, 0.8) { line((2.8, y), (3.5, y), stroke: guia) }
  cota((3.3, 0), (3.3, 0.8), $d$, ancla: "west")
})
