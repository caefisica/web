#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  condensador((0, 2.2), (2, 2.2), nombre: [$C = #numero(5)","0$ F])
  resistencia((2, 2.2), (5, 2.2), nombre: [$R = 10","0 thick Omega$])
  cable((0, 2.2), (0, 0))
  cable((5, 2.2), (5, 0))
  interruptor((0, 0), (2.4, 0), nombre: $S$)
  pila((2.4, 0), (5, 0), nombre: [$xi = 12$ V], ancla: "north")
})
