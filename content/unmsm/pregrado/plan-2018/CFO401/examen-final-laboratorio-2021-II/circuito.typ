#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  cable((0, 0), (0, 3))
  resistencia((0, 1.5), (3, 1.5), nombre: $R_1$)
  resistencia((0, 0), (3, 0), nombre: $R_3$)
  cable((3, 0), (3, 1.5))
  resistencia((3, 1.5), (5.4, 1.5), nombre: $R_2$)
  cable((5.4, 1.5), (5.4, 3))
  pila((5.4, 3), (0, 3), nombre: $Delta V$)
  nodo((0, 1.5), (3, 1.5))
})
