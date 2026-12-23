#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // The reservoir first: the vertical tube goes into its liquid.
  recipiente((2.8, -3), 2.2, 1.4, 0.9, color: aceite)
  let arriba = ((0, 1.1), (2.2, 1.1), (3, 0.4), (4.8, 0.4), (5.6, 0.75), (8.2, 0.75))
  let abajo = arriba.map(((x, y)) => (x, -y))
  line(..arriba, ..abajo.rev(), close: true, fill: agua, stroke: none)
  line(..arriba, stroke: borde)
  line(..abajo.slice(0, 3), (3.7, -0.4), (3.7, -2.7), stroke: borde)
  line((4.1, -2.7), (4.1, -0.4), ..abajo.slice(3), stroke: borde)
  rotulo((1.5, 1.1), $A$, ancla: "south")
  rotulo((3.9, 0.4), $B$, ancla: "south")
  rotulo((6.9, 0.75), $C$, ancla: "south")
  flecha((0.3, 0), (1.6, 0), nombre: $v$, en: 0.5, ancla: "south", color: acento, grosor: 1.2pt)
})
