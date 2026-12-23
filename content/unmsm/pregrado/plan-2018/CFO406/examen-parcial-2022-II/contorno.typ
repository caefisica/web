#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  ejes((-3, 4), (-3, 2))
  for (a, b) in (((3, 0), (1, 0)), ((1, 0), (0, 1)), ((0, 1), (-2, 0)), ((-2, 0), (-2, -2)), ((-2, -2), (0, -2)), ((0, -2), (3, 0))) { recorrido((a, b)) }
  rotulo((-1, 0.5), $C$, ancla: "south-east", sep: 0.15)
  rotulo((3, 0), $3$, ancla: "north-west", sep: 0.1)
  rotulo((1, 0), $1$, ancla: "north")
  rotulo((-2, 0), $-2$, ancla: "south-east", sep: 0.08)
  rotulo((0, 1), $i$, ancla: "south-west")
  rotulo((0, -2), $-2i$, ancla: "north-west")
})
