#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let alto = 3.2
  let tension = acento.lighten(65%)
  let compresion = calido.lighten(65%)
  let apoyo(x, y) = line((x - 0.7, y), (x + 0.7, y), stroke: 2pt + tinta)
  let barra(x, tramos) = for (a, b, color) in tramos {
    rect((x - 0.3, a), (x + 0.3, b), fill: color, stroke: borde)
  }
  barra(0, ((0, alto, tension),))
  apoyo(0, alto)
  barra(3.4, ((0, alto, compresion),))
  apoyo(3.4, 0)
  barra(6.8, ((0, alto / 2, compresion), (alto / 2, alto, tension)))
  apoyo(6.8, alto)
  apoyo(6.8, 0)
  rotulo((0, 0), [cuelga], ancla: "north", sep: 0.25)
  rotulo((3.4, 0), [se apoya], ancla: "north", sep: 0.25)
  rotulo((6.8, 0), [las dos cosas], ancla: "north", sep: 0.25)
  rotulo((7.1, 0.75 * alto), text(fill: acento)[tensión], ancla: "west")
  rotulo((7.1, 0.25 * alto), text(fill: calido)[compresión], ancla: "west")
})
