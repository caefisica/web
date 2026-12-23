#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 10), (0, 90), ancho: 4.8, alto: 4.4)
  marco(p, xs: (0, 2, 4, 6, 8, 10), ys: (0, 20, 40, 60, 80), nombres: ($t thick "(s)"$, $v thick "(cm/s)"$))
  traza(p, t => calc.sqrt(1 + 80 * t * t), 0, 10, trazo: guia)
  traza(p, t => 8 * t, 0, 10)
  traza(p, t => 4 * t, 0, 10, trazo: segundo)
  traza(p, t => 1, 0, 10, trazo: borde)
  rotulo(en(p, 7.2, 64), $|arrow(v)|$, ancla: "south-east", sep: 0.05)
  rotulo(en(p, 7.5, 60), text(fill: acento, $v_z$), ancla: "north-west", sep: 0.14)
  rotulo(en(p, 7.5, 30), text(fill: calido, $v_y$), ancla: "north-west", sep: 0.05)
  rotulo(en(p, 7.5, 1), $v_x$, ancla: "south", sep: 0.08)
  let p = plano((0, 10), (0, 10), ancho: 4.8, alto: 4.4, origen: (7.6, 0))
  marco(p, xs: (0, 2, 4, 6, 8, 10), ys: (0, 2, 4, 6, 8, 10), nombres: ($t thick "(s)"$, $a thick "(cm/s"^2")"$))
  traza(p, t => calc.sqrt(80), 0, 10, trazo: guia)
  traza(p, t => 8, 0, 10)
  traza(p, t => 4, 0, 10, trazo: segundo)
  traza(p, t => 0, 0, 10, trazo: borde)
  rotulo(en(p, 5, 8.94), $|arrow(a)|$, ancla: "south", sep: 0.06)
  rotulo(en(p, 5, 8), text(fill: acento, $a_z$), ancla: "north", sep: 0.1)
  rotulo(en(p, 5, 4), text(fill: calido, $a_y$), ancla: "north", sep: 0.1)
  rotulo(en(p, 5, 0), $a_x$, ancla: "south", sep: 0.08)
})
