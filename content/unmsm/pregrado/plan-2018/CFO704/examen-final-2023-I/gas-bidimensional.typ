#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Two boxes side by side; the gas lives on the plane between them.
  let fondo-de((x, y)) = (x + 0.9, y + 0.65)
  for x in (0, 3.2) {
    rect((x, 0), (x + 3.2, 1.8), stroke: borde)
    line((x, 1.8), fondo-de((x, 1.8)), fondo-de((x + 3.2, 1.8)), (x + 3.2, 1.8), stroke: borde)
  }
  line((6.4, 0), fondo-de((6.4, 0)), fondo-de((6.4, 1.8)), stroke: borde)
  line((3.2, 0), fondo-de((3.2, 0)), fondo-de((3.2, 1.8)), (3.2, 1.8), close: true, fill: acento.transparentize(70%), stroke: objeto)
  content((3.65, 1.3), $A$)
  rotulo((1.5, -0.8), text(calido)[gas bidimensional\ de electrones], ancla: "east")
  flecha((1.5, -0.8), (3.55, 0.55), color: calido)
})
