#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  cable((3, 6), (0, 6))
  resistencia((0, 6), (0, 0), nombre: [2 kΩ], ancla: "east")
  pila((3, 0), (0, 0), celdas: 2, nombre: [5 V], ancla: "north")
  resistencia((3, 6), (3, 3.6), nombre: [1 kΩ])
  pila((3, 0), (3, 3.6), celdas: 2, nombre: [12 V])
  resistencia((3, 6), (8, 6), nombre: [2 kΩ])
  resistencia((8, 6), (8, 3.6), nombre: [1 kΩ])
  resistencia((3, 3.6), (5.6, 3.6), nombre: [2 kΩ])
  pila((8, 3.6), (5.6, 3.6), celdas: 2, nombre: [15 V], ancla: "north")
  cable((8, 3.6), (8, 0))
  resistencia((3, 0), (8, 0), nombre: [2 kΩ], ancla: "north")
  flecha((4.8, 0.7), (6.2, 0.7), nombre: $i$, en: 0.5, ancla: "south", color: acento, grosor: 1pt)
  nodo((3, 6), (3, 3.6), (3, 0), (8, 3.6))
})
