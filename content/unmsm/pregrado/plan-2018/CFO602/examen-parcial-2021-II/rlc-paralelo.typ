#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  fuente((0, 3), (0, 0), nombre: $V$, ancla: "east")
  cable((0, 3), (6.9, 3))
  cable((0, 0), (6.9, 0))
  resistencia((2.5, 3), (2.5, 0), nombre: $R$)
  bobina((4.7, 3), (4.7, 0), nombre: $L$)
  condensador((6.9, 3), (6.9, 0), nombre: $C$)
  flecha((0.6, 3.3), (1.9, 3.3), nombre: $I$, en: 0.5, ancla: "south", color: acento, grosor: 1pt)
  nodo((2.5, 3), (2.5, 0), (4.7, 3), (4.7, 0))
})
