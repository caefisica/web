#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  fuente((0, 3), (0, 0), nombre: $E$, ancla: "east")
  bobina((0, 3), (3.4, 3), nombre: $L_1$)
  resistencia((3.4, 3), (3.4, 0), nombre: $R_1$, ancla: "east")
  cable((3.4, 3), (7, 3))
  resistencia((7, 3), (7, 0), nombre: $R_2$)
  bobina((3.4, 0), (7, 0), nombre: $L_2$, ancla: "north")
  cable((0, 0), (3.4, 0))
  nodo((3.4, 3), (3.4, 0))
  flecha((3.85, 2.1), (3.85, 0.9), nombre: text(acento, $I$), en: 0.5, color: acento, grosor: 1pt)
  for (x, n) in ((1.5, $I_1$), (5.5, $I_2$)) {
    curva-flecha(puntos(a => polar(0.55, a, desde: (x, 1.4)), 200deg, -20deg, n: 60), color: acento, grosor: 1pt)
    content((x, 1.4), n)
  }
})
