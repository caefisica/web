#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let persona(x, y, trazo, paso) = {
    circle((x, y + 1.5), radius: 0.17, fill: fondo, stroke: trazo)
    line((x, y + 1.33), (x, y + 0.65), stroke: trazo)
    line((x - paso, y), (x, y + 0.65), (x + paso, y), stroke: trazo)
    line((x - paso, y + 0.95), (x, y + 1.2), (x + paso, y + 0.95), stroke: trazo)
  }
  rect((0, 0), (9, 3), fill: relleno, stroke: borde)
  for x in (1.2, 2.6, 6.4, 7.8) { circle((x, -0.35), radius: 0.35, fill: fondo, stroke: borde) }
  suelo((-0.5, -0.7), 13)
  persona(2, 0.05, segundo, 0.32)
  persona(7.4, 0.05, objeto, 0.18)
  persona(11.6, -0.7, objeto, 0.18)
  flecha((2.6, 1.1), (4.4, 1.1), nombre: text(calido, $u$), en: 0.5, ancla: "south", color: calido, grosor: 1.2pt)
  flecha((9.15, 2.4), (11, 2.4), nombre: $V$, en: 0.5, ancla: "south", grosor: 1.2pt)
  content((2, 2.1))[niño]
  content((7.1, 2.35), align(center)[persona en reposo\ en el tren])
  rotulo((11.6, 1), align(center)[observador\ externo], ancla: "south")
})
