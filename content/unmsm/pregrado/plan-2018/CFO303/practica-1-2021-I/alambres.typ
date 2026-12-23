#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  techo((0, 0))
  line((0, 0), (0, -1.5), stroke: borde)
  bloque((0, -2.1), 1, 1.2)
  line((0, -2.7), (0, -4.2), stroke: borde)
  bloque((0, -4.8), 1.2, 1.2, color: calido.transparentize(75%))
})
