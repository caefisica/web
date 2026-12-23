#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let y(x) = 1.2 * calc.sin(2 * calc.pi * x / 3)
  ejes((-1.5, 6.6), (-1.7, 2.1), nombres: ($x$, $u$))
  line(..puntos(x => (x, y(x)), -0.75, 5.25), stroke: objeto)
  line((0, 1.2), (1.6, 1.2), stroke: guia)
  rotulo((0, 1.2), [0,04 m], ancla: "east")
  line((0.75, 1.35), (0.75, 1.75), stroke: guia)
  line((3.75, 1.35), (3.75, 1.75), stroke: guia)
  cota((0.75, 1.6), (3.75, 1.6), [8 km])
  flecha((3.9, 1.2), (5.9, 1.2), nombre: [$V = 5$ km/s], en: 0.6, ancla: "south", color: calido, grosor: 1pt)
})
