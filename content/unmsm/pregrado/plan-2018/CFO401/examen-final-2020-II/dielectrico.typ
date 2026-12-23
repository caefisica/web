#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let caso(y, letra) = {
    rect((-1.2, y), (4.2, y + 1), fill: relleno, stroke: objeto)
    content((3.8, y + 0.7), $kappa$)
    line((0, y + 1.05), (5.4, y + 1.05), stroke: gruesa)
    line((0, y - 0.05), (5.4, y - 0.05), stroke: gruesa)
    cota((0, y + 1.35), (5.4, y + 1.35), $L$)
    cota((0, y - 0.35), (4.2, y - 0.35), $x$, ancla: "north")
    cota((4.75, y), (4.75, y + 1), $d$, ancla: "west")
    rotulo((-1.2, y + 1.35), letra)
  }
  caso(3.2, [(a)])
  cable((5.4, 4.25), (6.4, 4.25))
  cable((5.4, 3.15), (6.4, 3.15))
  pila((6.4, 4.25), (6.4, 3.15), nombre: $V$)
  caso(0, [(b)])
  rotulo((5.4, 1.05), $+Q$, ancla: "west")
  rotulo((5.4, -0.05), $-Q$, ancla: "west")
})
