#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for j in range(3) {
    let x = j * 5.2
    rect((x - 0.2, -2.6), (x + 4.6, 1.3), stroke: guia)
    cable((x - 0.5, 0), (x + 1.5, 0))
    impedancia((x + 0.6, 0), (x + 0.6, -1.9), nombre: $Z_i$, ancla: "west")
    tierra((x + 0.6, -1.9))
    nodo((x + 0.6, 0))
    amplificador((x + 3, 0), nombre: $G$)
    impedancia((x + 3, 0), (x + 4.7, 0), nombre: $Z_o$, ancla: "north")
  }
})
