#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (y, w, h) = (0.5, 0.8, 1)
  suelo((-0.6, 0), 8.2)
  for x in (1.7, 6.2) { rect((x - w / 2, 0), (x + w / 2, h), stroke: guia) }
  resorte((0.8, y), (3.4, y), vueltas: 7)
  bloque((0.4, y), w, h, nombre: $m_1$)
  bloque((3.8, y), w, h, nombre: $m_2$)
  rotulo((2.7, 0.75), $k, l_0$, ancla: "south")
  line((0.4, h), (0.4, 2.7), stroke: guia)
  line((1.7, h), (1.7, 1.9), stroke: guia)
  line((6.2, h), (6.2, 2.7), stroke: guia)
  cota((0.4, 1.7), (1.7, 1.7), $x_1$)
  cota((0.4, 2.5), (6.2, 2.5), $x_2$)
})
