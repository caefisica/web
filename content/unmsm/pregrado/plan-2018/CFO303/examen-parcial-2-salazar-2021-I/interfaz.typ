#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((0, 0), (5, 2.4), fill: agua, stroke: none)
  rect((0, 2.4), (5, 4.8), fill: aceite, stroke: none)
  line((0, 2.4), (5, 2.4), stroke: eje)
  line((0, 4.8), (5, 4.8), stroke: eje)
  line((0, 5.4), (0, 0), (5, 0), (5, 5.4), stroke: borde)
  bloque((2.4, 2.4), 2.4, 2.4, nombre: [madera], color: calido.transparentize(65%))
  rotulo((0, 4.4), [aceite], ancla: "west")
  rotulo((0, 0.4), [agua], ancla: "west")
  cota((-0.4, 2.4), (-0.4, 4.8), [10,0 cm], ancla: "east")
  cota((-0.4, 0), (-0.4, 2.4), [10,0 cm], ancla: "east")
  line((3.6, 3.6), (5.6, 3.6), stroke: guia)
  line((3.6, 1.2), (5.6, 1.2), stroke: guia)
  line((5, 4.8), (5.6, 4.8), stroke: guia)
  line((5, 2.4), (5.6, 2.4), stroke: guia)
  cota((5.4, 3.6), (5.4, 4.8), [5,0 cm], ancla: "west")
  cota((5.4, 1.2), (5.4, 2.4), [5,0 cm], ancla: "west")
})
