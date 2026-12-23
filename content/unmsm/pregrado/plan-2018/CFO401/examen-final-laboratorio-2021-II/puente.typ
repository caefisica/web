#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let c = 2.27
  resistencia((0, 2), (c, 2), nombre: $R$)
  resistencia((c, 2), (6, 2), nombre: $R_x$)
  cable((0, 2), (0, -1.2))
  cable((6, 2), (6, -1.2))
  medidor((c, 2), (c, 0.4), [G])
  flecha((c, 0.5), (c, 0.04))
  line((0, 0), (6, 0), stroke: calido + 2.4pt)
  cota((0, -0.3), (c, -0.3), $L_1$, ancla: "north", sep: 0.06)
  cota((c, -0.3), (6, -0.3), $L_2$, ancla: "north", sep: 0.06)
  pila((0, -1.2), (6, -1.2))
  nodo((c, 2))
})
