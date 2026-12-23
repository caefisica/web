#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let e = 1.2
  let y(x) = -0.9 * calc.pow(x / 5, 2) * (1.5 - 0.1 * x)
  line(..puntos(x => (e * x, y(x) + 0.15), 0, 5), ..puntos(x => (e * x, y(x) - 0.15), 5, 0), close: true, fill: relleno, stroke: borde)
  apoyo((0, -0.9), (0, 0.9))
  for i in range(10) {
    let x = 0.1 + 2.4 * i / 9
    flecha((e * x, 1.1), (e * x, y(x) + 0.17))
  }
  line((e * 0.1, 1.1), (e * 2.5, 1.1), stroke: eje)
  rotulo((e * 1.3, 1.1), $W_0$, ancla: "south")
  line((0, 0), (e * 5.2, 0), stroke: guia)
  flecha((e * 5.2, 0), (e * 5.8, 0), nombre: $x$)
  flecha((0, 0), (0, -2), nombre: $y$, ancla: "north")
  cota((0, -1.4), (e * 5, -1.4), $l$, ancla: "north")
})
