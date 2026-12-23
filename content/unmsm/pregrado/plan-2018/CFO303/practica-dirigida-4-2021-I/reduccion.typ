#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let arriba = ((0, 1.1), (2.6, 1.1), (3.7, 0.55), (6.6, 0.55))
  let abajo = arriba.map(((x, y)) => (x, -y))
  line(..arriba, ..abajo.rev(), close: true, fill: agua, stroke: none)
  line(..arriba, stroke: borde)
  line(..abajo, stroke: borde)
  cota((-0.3, -1.1), (-0.3, 1.1), $H$, ancla: "east")
  cota((6.9, -0.55), (6.9, 0.55), $h$, ancla: "west")
})
