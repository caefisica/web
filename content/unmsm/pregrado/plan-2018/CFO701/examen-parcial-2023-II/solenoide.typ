#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0, 0), (0, 0.7), stroke: eje)
  circle((0, 1), radius: (1.2, 0.42), fill: relleno, stroke: borde)
  rect((-1.2, 1), (1.2, 4), fill: relleno, stroke: none)
  for x in (-1.2, 1.2) { line((x, 1), (x, 4), stroke: borde) }
  line((0, 0.7), (0, 3.7), stroke: guia)
  circle((0, 4), radius: (1.2, 0.42), fill: fondo, stroke: borde)
  flecha((0, 4), (0, 5.2), nombre: $z$, ancla: "south")
  flecha((0, 0), (2, 0), nombre: $y$)
  flecha((0, 0), (-1.5, -0.9), nombre: $x$, ancla: "north-east")
  flecha((0, 4), (0.95, 3.75), nombre: $R$, en: 0.5, ancla: "south", sep: 0.05)
  for (y, n) in ((1, $z_1$), (4, $z_2$)) {
    line((-1.8, y), (-1.2, y), stroke: guia)
    rotulo((-1.8, y), n, ancla: "east")
  }
  curva-flecha(puntos(t => (1.2 * calc.cos(t), 2.3 + 0.42 * calc.sin(t)), -140deg, -40deg), color: calido, grosor: 1.4pt)
  rotulo((0.95, 2.1), text(calido, $arrow(K)$), ancla: "south-east")
})
