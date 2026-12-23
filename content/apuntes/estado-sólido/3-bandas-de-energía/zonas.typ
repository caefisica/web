#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The first three zones of the square lattice, in units of pi / a, with the
// Fermi circle of two electrons per cell; at the right, the parts of the circle
// brought back into the first zone.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let u = 1.35
  let kf = 2 / calc.sqrt(calc.pi)
  let p((x, y)) = (u * x, u * y)
  let giros = ((1, 0, 0, 1), (0, -1, 1, 0), (-1, 0, 0, -1), (0, 1, -1, 0))
  let gira((a, b, c, d), (x, y)) = (a * x + b * y, c * x + d * y)
  let trazo = 0.7pt + tenue

  for g in giros {
    line(..((1, 1), (2, 0), (1, -1)).map(q => p(gira(g, q))), close: true, fill: acento.transparentize(75%), stroke: trazo)
    for s in (1, -1) {
      line(..((1, s), (2, 0), (2, s)).map(q => p(gira(g, q))), close: true, fill: calido.transparentize(86%), stroke: trazo)
    }
    content(p(gira(g, (1.45, 0))), $2$)
  }
  for (a, b) in ((1, 1), (1, -1), (-1, 1), (-1, -1)) {
    content(p((1.72 * a, 0.68 * b)), $3$)
    content(p((0.68 * a, 1.72 * b)), $3$)
  }
  rect(p((-1, -1)), p((1, 1)), stroke: 1.1pt + tinta)
  content((0, 0), $1$)
  circle((0, 0), radius: u * kf, stroke: 1.5pt + tinta)

  // The arc of the circle beyond kx = 1 spans +-alfa; the rest lies in zone 1.
  let alfa = calc.acos(1 / kf)
  let arco(desde, hasta, dx, dy) = {
    let n = 40
    range(n + 1).map(i => desde + (hasta - desde) * i / n).map(t => (u * (kf * calc.cos(t) + dx), u * (kf * calc.sin(t) + dy)))
  }
  let celda(x0, titulo, dibujo) = {
    group({
      translate((x0, 0))
      dibujo
      rect(p((-1, -1)), p((1, 1)), stroke: 1.1pt + tinta)
      content((0, -u - 0.2), anchor: "north", titulo)
    })
  }
  celda(5.6, [primera banda], {
    let borde = giros.enumerate().map(((i, _)) => arco(i * 90deg + alfa, (i + 1) * 90deg - alfa, 0, 0)).flatten().chunks(2)
    line(..borde, close: true, fill: acento.transparentize(75%), stroke: none)
    for i in range(4) { line(..arco(i * 90deg + alfa, (i + 1) * 90deg - alfa, 0, 0), stroke: 1.5pt + tinta) }
  })
  celda(9.1, [segunda banda], {
    for (i, (dx, dy)) in ((-2, 0), (0, -2), (2, 0), (0, 2)).enumerate() {
      line(..arco(i * 90deg - alfa, i * 90deg + alfa, dx, dy), close: true, fill: acento.transparentize(75%), stroke: none)
      line(..arco(i * 90deg - alfa, i * 90deg + alfa, dx, dy), stroke: 1.5pt + tinta)
    }
  })
})
