#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  ejes((-3.8, 1.2), (-0.8, 4))
  recorrido(((-3, 0), (0, 0)))
  recorrido(((0, 0), (0, 3)))
  recorrido(((0, 3), (-3, 0)))
  rotulo((-1.5, 1.5), $C$, ancla: "south-east", sep: 0.2)
  rotulo((-3, 0), $(-3, 0)$, ancla: "north")
  rotulo((0, 0), $(0, 0)$, ancla: "north-west")
  rotulo((0, 3), $(0, 3)$, ancla: "west", sep: 0.15)
})
