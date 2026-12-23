#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  suelo((-0.8, -0.8), 8.6)
  for x in (1.3, 5.7) { circle((x, -0.4), radius: 0.4, fill: relleno, stroke: borde) }
  rect((0, 0), (7, 3), stroke: borde)
  resorte((0, 0.5), (3.9, 0.5))
  bloque((4.5, 0.5), 1.2, 1, nombre: $m$)
  line((3.3, 0), (3.3, 2.1), stroke: guia)
  line((4.5, 1), (4.5, 2.1), stroke: guia)
  cota((3.3, 1.8), (4.5, 1.8), $x$)
  rotulo((3.2, 2.1), [equilibrio], ancla: "south")
})
