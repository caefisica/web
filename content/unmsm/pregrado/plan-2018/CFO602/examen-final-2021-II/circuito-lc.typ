#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  bobina((0, 0), (3, 0), nombre: [470 µH])
  condensador((3, 0), (3, -1.9), nombre: [1 µF])
  tierra((3, -1.9))
  cable((3, 0), (4.4, 0))
  nodo((3, 0))
  borne((0, 0), nombre: $V_i$)
  borne((4.4, 0), nombre: $V_o$, ancla: "west")
})
