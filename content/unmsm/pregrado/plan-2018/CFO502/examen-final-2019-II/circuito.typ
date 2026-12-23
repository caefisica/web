#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  pila((0, 2.6), (0, 0), nombre: $E$, ancla: "east")
  cable((0, 2.6), (0.6, 2.6))
  interruptor((0.6, 2.6), (2.4, 2.6), nombre: [SW], ancla: "south")
  bobina((2.4, 2.6), (4.8, 2.6), nombre: $L$)
  resistencia((4.8, 2.6), (4.8, 0), nombre: $R$)
  cable((4.8, 0), (0, 0))
})
