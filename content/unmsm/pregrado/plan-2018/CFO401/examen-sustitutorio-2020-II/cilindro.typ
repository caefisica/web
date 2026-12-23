#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((-4, 0), (-3, 0), stroke: eje)
  circle((-3, 0), radius: (0.45, 1.2), fill: fondo, stroke: none)
  line(..puntos(a => (-3 + 0.45 * calc.cos(a), 1.2 * calc.sin(a)), 90deg, 270deg), ..puntos(a => (0.45 * calc.cos(a), 1.2 * calc.sin(a)), 270deg, 450deg), close: true, fill: relleno, stroke: borde)
  line(..puntos(a => (-3 + 0.45 * calc.cos(a), 1.2 * calc.sin(a)), -90deg, 90deg), stroke: guia)
  circle((0, 0), radius: (0.45, 1.2), fill: relleno, stroke: objeto)
  flecha((0, 0), (-0.2, -1.05), nombre: $R$, en: 0.5, ancla: "west", sep: 0.08)
  cota((-3, 1.5), (0, 1.5), $h$)
  flecha((0, 0), (3, 0), nombre: $x$)
  line((0, 0), (2.4, 1.5), stroke: eje)
  rotulo((1.2, 0.75), $r$, ancla: "south-east", sep: 0.06)
  punto((2.4, 1.5))
  punto((0, 0), radio: 0.06)
})
