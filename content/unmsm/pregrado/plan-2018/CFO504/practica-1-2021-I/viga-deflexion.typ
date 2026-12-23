#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // The sag of a long beam on an elastic base under a load at its middle.
  let y(x) = {
    let s = calc.min(calc.abs(x), 3)
    0.06 - 0.45 * calc.exp(-1.1 * s) * (calc.cos(1.1 * s) + calc.sin(1.1 * s))
  }
  line(..puntos(x => (x, y(x) + 0.2), -3, 3), ..puntos(x => (x, y(x) - 0.2), 3, -3), close: true, fill: relleno, stroke: borde)
  for i in range(33) {
    let x = -3.5 + 7 * i / 32
    line((x + 0.1, y(x + 0.1) - 0.2), (x - 0.1, y(x - 0.1) - 0.45), stroke: tenue + 0.5pt)
  }
  line(..puntos(x => (x, y(x) - 0.2), -3.6, 3.6), stroke: borde)
  line((-3.4, 0), (3.4, 0), stroke: guia)
  flecha((3.4, 0), (4.1, 0), nombre: $x$)
  flecha((0, 1.4), (0, y(0) + 0.22), nombre: $P$, en: 0.2, color: calido, grosor: 1.2pt)
  flecha((0, -0.9), (0, -1.9), nombre: $y$, ancla: "north")
  flecha((-1, 0.9), (-1, 0.02), nombre: $y(x)$, en: 0, ancla: "south")
  flecha((-1, -1.3), (-1, y(-1)))
})
