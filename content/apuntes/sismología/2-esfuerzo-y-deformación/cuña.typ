#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (ancho, alto) = (3.6, 2.7)
  line((0, 0), (ancho, 0), (0, alto), close: true, fill: relleno, stroke: borde)
  let m = (ancho / 2, alto / 2)
  let n = calc.atan2(alto, ancho)
  flecha(m, polar(1.3, n, desde: m), nombre: $hat(n)$, ancla: "south", color: acento, grosor: 1.3pt)
  flecha(m, suma(m, (2.1, 0.5)), nombre: $arrow(T)$, color: calido, grosor: 1.3pt)
  flecha((0, alto / 2), (-1.4, alto / 2), nombre: $sigma_(x x)$, ancla: "east", grosor: 1.1pt)
  flecha((ancho / 2 + 0.7, -0.2), (ancho / 2 - 0.7, -0.2), nombre: $sigma_(x y)$, ancla: "east", grosor: 1.1pt)
  rotulo((0.12, alto / 2 + 0.05), $n_x Delta A$, ancla: "west")
  rotulo((ancho / 2 - 0.2, 0.05), $n_y Delta A$, ancla: "south")
  rotulo((0.95, 2.15), $Delta A$, ancla: "south-west")
})
