#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  apoyo((0, 0), (0, 1.5))
  suelo((0, 0), 7)
  resorte((0, 0.5), (3, 0.5))
  bloque((3.5, 0.5), 1, 1, nombre: $m_1$)
  bloque((4.5, 0.5), 1, 1, nombre: $m_2$, color: calido.transparentize(75%))
  line((3, 1), (3, 1.9), stroke: guia)
  rotulo((3, 1.9), $L_0$, ancla: "south", sep: 0.08)
})
