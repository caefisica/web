#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let k = 1.4
  ejes((-3.6, 3.7), (-0.5, 3.6))
  recorrido(puntos(a => polar(2 * k, a), 0deg, 180deg), mitad: 0.3)
  recorrido(((-2 * k, 0), (-k, 0)))
  recorrido(puntos(a => polar(k, a), 180deg, 0deg), mitad: 0.7)
  recorrido(((k, 0), (2 * k, 0)))
  rotulo(polar(2 * k, 45deg), $C_1$, ancla: "south-west")
  rotulo((-1.5 * k, 0), $C_2$, ancla: "south", sep: 0.2)
  rotulo(polar(k, 60deg), $C_3$, ancla: "north-east", sep: 0.15)
  rotulo((1.5 * k, 0), $C_4$, ancla: "south", sep: 0.2)
  for x in (-2, -1, 1, 2) { rotulo((x * k, 0), $#x$, ancla: "north") }
})
