#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (b, c, h) = (5.6, 3.8, 3)
  line((0, 0), (b, 0), (c, h), close: true, fill: relleno, stroke: objeto)
  ejes((-0.5, 6.6), (-0.4, 3.7))
  line((0, h), (c, h), (c, 0), stroke: guia)
  rotulo((c, h), $(c; h)$, ancla: "south-west", sep: 0.08)
  rotulo((0, h), $h$, ancla: "east")
  rotulo((c, 0), $c$, ancla: "north")
  rotulo((b, 0), $b$, ancla: "north")
})
