#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for (i, letra) in ((0, [A]), (1, [B])) {
    let (x0, vertical) = (6 * i, i == 0)
    flecha((x0 - 2.2, 0), (x0 + 2.3, 0), nombre: $x$)
    flecha((x0, -2.2), (x0, 2.4), nombre: $z$, ancla: "south")
    flecha((x0 - 0.9, -0.63), (x0 + 1.3, 0.91), nombre: $y$, ancla: "south-west")
    for n in range(-2, 3) {
      let (x, y) = if vertical { (x0, 0.8 * n) } else { (x0 + 0.8 * n, 0) }
      flecha((x, y - 0.27), (x, y + 0.27), color: calido, grosor: 1.6pt)
    }
    content((x0, -2.7), letra)
  }
})
