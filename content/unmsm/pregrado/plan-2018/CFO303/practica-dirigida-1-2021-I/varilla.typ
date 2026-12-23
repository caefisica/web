#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  techo((2.6, 3), ancho: 6)
  line((0, 3), (0, 0), stroke: borde)
  line((5.2, 3), (5.2, 0), stroke: borde)
  bloque((2.6, -0.1), 5.2, 0.2)
  rotulo((0, 1.5), $A$, ancla: "east")
  rotulo((5.2, 1.5), $B$, ancla: "west")
  flecha((1.4, -0.2), (1.4, -1.5), nombre: $m g$, en: 0.75, color: calido, grosor: 1.2pt)
})
