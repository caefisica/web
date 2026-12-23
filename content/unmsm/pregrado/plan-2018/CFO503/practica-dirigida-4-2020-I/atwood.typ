#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 0.65
  techo((0, 1.1), ancho: 2)
  line((-2, 0), (2.4, 0), stroke: guia)
  line((-r, 0), (-r, -2), stroke: borde)
  line((r, 0), (r, -3.7), stroke: borde)
  polea((0, 0), r)
  line((0, 0), (0, 1.1), stroke: borde)
  bloque((-r, -2.4), 1, 0.8, nombre: $M_1$)
  bloque((r, -4.2), 1.2, 1, nombre: $M_2$)
  flecha((-1.65, 0), (-1.65, -2), nombre: $y_1$, en: 0.5, ancla: "east")
  flecha((1.9, 0), (1.9, -3.7), nombre: $y_2$, en: 0.5)
})
