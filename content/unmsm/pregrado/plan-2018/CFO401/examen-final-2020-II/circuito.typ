#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  resistencia((0, 4), (3, 4), nombre: $R_1$)
  resistencia((3, 4), (6, 4), nombre: $R_1$)
  resistencia((0, 0), (3, 0), nombre: $R_1$)
  pila((0, 4), (0, 0), signos: true)
  resistencia((3, 4), (3, 1.8), nombre: $R_2$)
  pila((3, 1.8), (3, 0), signos: true)
  pila((6, 4), (6, 2.2), signos: true)
  resistencia((6, 2.2), (6, 0), nombre: $R_1$)
  cable((3, 0), (6, 0))
  for (x, y, n) in ((0, 2, $epsilon_1$), (3, 0.9, $epsilon_2$), (6, 3.1, $epsilon_3$)) {
    flecha((x - 0.6, y - 0.4), (x - 0.6, y + 0.4), nombre: n, en: 0.5, ancla: "east", color: calido, grosor: 1pt)
  }
  nodo((3, 4), (3, 0))
  rotulo((3, 4), $a$, ancla: "south", sep: 0.18)
  rotulo((3, 0), $b$, ancla: "north", sep: 0.18)
})
