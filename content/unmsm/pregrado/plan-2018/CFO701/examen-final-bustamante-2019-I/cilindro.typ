#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  circle((5, 0), radius: (0.55, 1), fill: relleno, stroke: borde)
  rect((0, -1), (5, 1), fill: relleno, stroke: none)
  line((0, 1), (5, 1), stroke: borde)
  line((0, -1), (5, -1), stroke: borde)
  circle((0, 0), radius: (0.55, 1), fill: fondo, stroke: borde)
  line((-0.9, 0), (5.55, 0), stroke: guia)
  flecha((5.55, 0), (7.4, 0), nombre: $z$)
  flecha((0, 0), (0, 1), nombre: $a$, en: 0.5, ancla: "west", sep: 0.08)
  rotulo((2.5, 1), $sigma$, ancla: "south")
  cota((0, -1.35), (5, -1.35), $l$, ancla: "north")
  curva-flecha(puntos(t => (6.3 + 0.25 * calc.cos(t), 0.7 * calc.sin(t)), -160deg, 140deg), color: calido)
  rotulo((6.4, 0.7), text(calido, $omega$), ancla: "south-west")
})
