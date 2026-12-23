#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Left: a close-packed layer A from above, one more layer over the hollows B,
// and the free hollows C. Right: the two stackings, seen from the side.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let r = 0.72
  let alto = calc.sqrt(3) * r
  let centro(i, j) = (2 * r * i + r * calc.rem(j, 2), alto * j)
  for j in range(4) { for i in range(4) {
    circle(centro(i, j), radius: r, stroke: 0.9pt + tenue)
    if (i, j) not in ((1, 1), (2, 1)) { content(centro(i, j), text(fill: tenue)[A]) }
  } }
  // The hollows above and below a horizontal pair of spheres.
  let b(i, j) = { let (x, y) = centro(i, j); (x + r, y + r / calc.sqrt(3)) }
  for (i, j) in ((0, 1), (1, 1), (1, 0)) {
    circle(b(i, j), radius: r, stroke: none, fill: fondo)
    circle(b(i, j), radius: r, stroke: 1.3pt + acento, fill: acento.transparentize(82%))
    content(b(i, j), text(fill: acento)[B])
  }
  for (i, j) in ((1, 1), (2, 1), (1, 2), (2, 2)) {
    let (x, y) = centro(i, j)
    let q = (x + r, y - r / calc.sqrt(3))
    circle(q, radius: 0.09, fill: calido, stroke: none)
  }

  let pila(x0, capas, nombre) = {
    let color = (A: tenue, B: acento, C: calido)
    let paso = (A: 0, B: 1, C: 2)
    for (n, c) in capas.enumerate() {
      let y = 0.95 * n - 0.3
      for i in range(3) {
        circle((x0 + 0.95 * i + paso.at(c) * 0.95 / 3, y), radius: 0.36, stroke: 1.1pt + color.at(c))
      }
      content((x0 - 0.7, y), text(fill: color.at(c), c))
    }
    content((x0 + 1.2, -1.05), nombre)
  }
  pila(7.6, ("A", "B", "A", "B"), [hexagonal])
  pila(12.0, ("A", "B", "C", "A"), [centrada en las caras])
})
