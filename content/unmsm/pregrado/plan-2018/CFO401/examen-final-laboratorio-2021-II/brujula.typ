#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let detras = (thickness: 0.9pt, paint: tenue, dash: "dashed")
  rect((0, 0), (4, 1), fill: fondo, stroke: none)
  for x in (0.35, 1.25, 2.15) { line((x + 0.65, 0), (x + 0.9, 1), stroke: detras) }
  rect((0, 0), (4, 1), fill: relleno, stroke: borde)
  let vuelta(x) = ((x, 1), (x + 0.03, 1.2), (x + 0.12, 1.2), (x + 0.65, -0.2), (x + 0.75, -0.2), (x + 0.77, 0))
  for x in (0.35, 1.25, 2.15) { line(..vuelta(x), stroke: objeto + (join: "round")) }
  line((0.35, 0), (0.35, -1.3), (1.5, -1.3), stroke: objeto)
  line((3.05, 1), (3.08, 1.2), (3.17, 1.2), (3.5, -1.3), (2.3, -1.3), stroke: objeto + (join: "round"))
  content((0.2, 0.5), $A$)
  content((3.75, 0.5), $B$)
  borne((1.5, -1.3), nombre: $C$, ancla: "north")
  borne((2.3, -1.3), nombre: $D$, ancla: "north")
  circle((6, 0.5), radius: 1.05, stroke: placa)
  line((5.15, 0.5), (6, 0.3), (6, 0.7), close: true, fill: calido, stroke: borde)
  line((6.85, 0.5), (6, 0.3), (6, 0.7), close: true, stroke: borde)
})
