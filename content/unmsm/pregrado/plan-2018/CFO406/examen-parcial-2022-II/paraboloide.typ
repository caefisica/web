#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 2
  line(..puntos(x => (x, 0.85 * x * x), -r, r), close: true, fill: relleno, stroke: none)
  line(..puntos(x => (x, 0.85 * x * x), -r, r), stroke: borde)
  anillo((0, 3.4), r, 0.35, fondo: relleno)
  for y in (0.7, 1.6, 2.5, 3.4) { flecha((-3.4, y), (3.4, y), color: acento, grosor: 1.4pt) }
  rotulo((3.4, 2.05), $arrow(A)$, ancla: "west", sep: 0.25)
})
