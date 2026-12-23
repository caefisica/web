#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  pila((0, 3), (0, 0), celdas: 2, nombre: $V_1 = 12 thick "V"$, ancla: "east")
  resistencia((0, 3), (3.6, 3), nombre: $R_1 = 5 thick "kΩ"$, ancla: "north")
  cable((0, 3), (0, 4.3))
  diodo((0, 4.3), (3.6, 4.3), nombre: [$D_1$ 1N4148])
  cable((3.6, 4.3), (3.6, 3), (5.8, 3))
  resistencia((3.6, 3), (3.6, 0), nombre: $R_2 = 2 thick "kΩ"$, ancla: "east")
  diodo((5.8, 0), (5.8, 3), nombre: [$D_2$ 1N4148])
  cable((5.8, 0), (0, 0))
  nodo((0, 3), (3.6, 3), (3.6, 0))
})
