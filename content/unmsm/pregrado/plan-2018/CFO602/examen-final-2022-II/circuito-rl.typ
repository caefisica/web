#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  resistencia((0, 0), (3, 0), nombre: [10 kΩ])
  bobina((3, 0), (3, -1.9), nombre: $L = 100 thick "µH"$)
  tierra((3, -1.9))
  cable((3, 0), (4.4, 0))
  nodo((3, 0))
  borne((0, 0), nombre: $V_i$)
  borne((4.4, 0), nombre: $V_o$, ancla: "west")
})
