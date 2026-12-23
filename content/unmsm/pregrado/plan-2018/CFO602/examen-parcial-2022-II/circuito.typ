#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  fuente((0, 6), (0, 0), nombre: [10 V], ancla: "east")
  cable((0, 6), (6, 6))
  cable((0, 0), (6, 0))
  resistencia((3, 6), (3, 4), nombre: [1 kΩ], ancla: "east")
  fuente((3, 4), (3, 2), nombre: [5 V], ancla: "east")
  resistencia((3, 2), (3, 0), nombre: [2 kΩ], ancla: "east")
  resistencia((6, 6), (6, 4), nombre: [2 kΩ])
  resistencia((6, 4), (6, 0), nombre: [1 kΩ])
  resistencia((3, 4), (6, 4), nombre: [3 kΩ])
  flecha((3.9, 3.6), (5.1, 3.6), nombre: $i$, en: 0.5, ancla: "north", color: acento, grosor: 1pt)
  nodo((3, 6), (3, 4), (3, 0), (6, 4))
})
