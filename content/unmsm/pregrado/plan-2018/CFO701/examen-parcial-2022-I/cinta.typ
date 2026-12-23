#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // x comes toward the reader, down and to the left.
  let v(x, y, z) = (y - 0.62 * x, z - 0.52 * x)
  let a = 1.1
  line(v(-a, -2.4, 0), v(-a, 2.6, 0), v(a, 2.6, 0), v(a, -2.4, 0), close: true, fill: relleno, stroke: objeto)
  flecha(v(0, 0, 0), v(3.4, 0, 0), nombre: $x$, ancla: "north-east")
  flecha(v(0, 0, 0), v(0, 1.7, 0), nombre: $y$, ancla: "south")
  flecha(v(0, 0, 0), v(0, 0, 1.7), nombre: $z$, ancla: "south")
  for x in (-0.7, -0.2, 0.3, 0.8) { flecha(v(x, -2.1, 0), v(x, -1.1, 0), color: acento) }
  rotulo(v(-a, -1.6, 0), text(acento, $I$), ancla: "south")
  flecha(v(2 * a, -2.4, 0), v(2 * a, 2.6, 0), color: calido, grosor: 1.4pt)
  rotulo(v(2 * a, -2, 0), text(calido, $I'$), ancla: "north")
  cota(v(-a, 2.9, 0), v(a, 2.9, 0), $2a$, ancla: "north-west", sep: 0.05)
  cota(v(a, 2.9, 0), v(2 * a, 2.9, 0), $a$, ancla: "north-west", sep: 0.05)
})
