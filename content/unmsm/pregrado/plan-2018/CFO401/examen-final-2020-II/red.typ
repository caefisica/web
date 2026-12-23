#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  borne((0, 4), nombre: $a$)
  borne((0, 0), nombre: $b$)
  cable((0.08, 4), (1.6, 4))
  condensador((1.6, 4), (5.2, 4), nombre: [8])
  condensador((1.6, 4), (1.6, 0.9), nombre: [6], ancla: "east")
  condensador((1.6, 4), (5.2, 0.9), nombre: [1], ancla: "south-west")
  condensador((1.6, 0.9), (5.2, 0.9), nombre: [5])
  condensador((5.2, 4), (5.2, 0.9), nombre: [2])
  cable((5.2, 4), (6.9, 4))
  condensador((6.9, 4), (6.9, 0), nombre: [0,5])
  cable((1.6, 0.9), (1.6, 0))
  cable((5.2, 0.9), (5.2, 0))
  condensador((0.08, 0), (1.6, 0), nombre: [30], ancla: "north")
  condensador((1.6, 0), (5.2, 0), nombre: [15], ancla: "north")
  condensador((5.2, 0), (6.9, 0), nombre: [0,5], ancla: "north")
  nodo((1.6, 4), (5.2, 4), (1.6, 0.9), (5.2, 0.9), (1.6, 0), (5.2, 0))
})
