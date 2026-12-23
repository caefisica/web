#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  pila((0, 4), (0, 0), nombre: $V$, ancla: "east", signos: true)
  condensador((0, 4), (2.2, 4), nombre: $C_1$)
  cable((2.2, 4), (5.8, 4))
  for (x, n) in ((2.2, $C_2$), (4, $C_3$), (5.8, $C_4$)) { condensador((x, 4), (x, 2), nombre: n, ancla: "east") }
  cable((2.2, 2), (5.8, 2))
  for (x, n) in ((2.2, $C_5$), (4, $C_6$)) { condensador((x, 2), (x, 0), nombre: n, ancla: "east") }
  cable((0, 0), (4, 0))
  nodo((2.2, 4), (4, 4), (2.2, 2), (4, 2), (2.2, 0))
})
