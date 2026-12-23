#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (ca, sa) = (2.4 * calc.cos(60deg), 2.4 * calc.sin(60deg))
  let o = (0, 0)
  line(..puntos(a => polar(2.4, a), 120deg, 420deg), stroke: borde)
  line(..puntos(a => polar(2.4, a), 60deg, 120deg), stroke: guia)
  anillo(o, 2.4, 0.6, oculta: true, trazo: eje)
  circle((0, sa), radius: (ca, 0.24), fill: relleno, stroke: objeto)
  line((-ca, sa), o, (ca, sa), stroke: borde)
  line(o, (-2.4, 0), stroke: eje)
  rotulo((-1.4, 0), $R$, ancla: "south", sep: 0.08)
  flecha(o, (0, 3.2), nombre: $Z$)
  flecha(o, (3.2, 0), nombre: $Y$, ancla: "west")
  flecha(o, (-1.8, -1.8), nombre: $X$, ancla: "north-east", sep: 0.05)
  angulo(o, 60deg, 120deg, radio: 0.9)
  rotulo((0, 1.1), $60degree$, ancla: "west", sep: 0.05)
  rotulo(o, $O$, ancla: "north-west")
})
