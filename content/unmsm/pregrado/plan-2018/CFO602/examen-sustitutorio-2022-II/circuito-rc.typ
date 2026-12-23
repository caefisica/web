#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  fuente-cuadrada((0, 3), (0, 0), nombre: [±12 V, 50 Hz], ancla: "east")
  resistencia((0, 3), (3.4, 3), nombre: [2 kΩ])
  resistencia((0, 0), (3.4, 0), nombre: [2 kΩ], ancla: "north")
  condensador((3.4, 3), (3.4, 0), nombre: [100 nF], ancla: "east")
  cable((3.4, 3), (5.4, 3))
  resistencia((5.4, 3), (5.4, 0), nombre: [4 kΩ])
  cable((5.4, 0), (3.4, 0))
  nodo((3.4, 3), (3.4, 0))
})
