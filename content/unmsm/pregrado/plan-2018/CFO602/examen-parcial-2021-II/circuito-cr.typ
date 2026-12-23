#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  condensador((0, 0), (2.8, 0), nombre: $C_1 = 1 thick "µF"$)
  resistencia((2.8, 0), (2.8, -1.9), nombre: $R_1 = 2 thick "kΩ"$)
  tierra((2.8, -1.9))
  cable((2.8, 0), (4.4, 0))
  nodo((2.8, 0))
  borne((0, 0), nombre: $V_i$)
  borne((4.4, 0), nombre: $V_o$, ancla: "west")
})
