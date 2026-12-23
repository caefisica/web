#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  fuente-corriente((0, 0), (0, 6), nombre: [2 mA], ancla: "east")
  cable((0, 6), (9, 6))
  resistencia((3, 6), (3, 3), nombre: [10 kΩ], ancla: "east")
  resistencia((3, 3), (3, 0), nombre: [5 kΩ], ancla: "east")
  resistencia((3, 3), (6.2, 3), nombre: [10 kΩ])
  fuente((6.2, 3), (6.2, 6), nombre: [6 V])
  resistencia((6.2, 3), (6.2, 0), nombre: [5 kΩ])
  cable((0, 0), (3, 0))
  fuente((3, 0), (6.2, 0), nombre: [5 V], ancla: "north")
  cable((6.2, 0), (9, 0))
  resistencia((9, 6), (9, 0), nombre: $R_L = 10 thick "kΩ"$)
  flecha((8.6, 5.5), (8.6, 4.4), nombre: $i$, en: 0.5, ancla: "east", color: acento, grosor: 1pt)
  nodo((3, 6), (6.2, 6), (3, 3), (6.2, 3), (3, 0), (6.2, 0))
})
