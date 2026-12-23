#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  fuente((0, 2.6), (0, 0), nombre: $V_s$, ancla: "east")
  resistencia((0, 2.6), (2.4, 2.6), nombre: $R$)
  bobina((2.4, 2.6), (4.6, 2.6), nombre: $L$)
  condensador((4.6, 2.6), (6.8, 2.6), nombre: $C$)
  cable((6.8, 2.6), (6.8, 0), (0, 0))
})
