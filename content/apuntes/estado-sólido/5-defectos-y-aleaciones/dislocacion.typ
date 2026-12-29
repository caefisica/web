#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// An edge dislocation in a square lattice of side 1. Each atom moves by the
// displacement field of an isotropic elastic solid with Poisson ratio 1/3 and
// Burgers vector of length 1. The angle runs from -90 to 270 degrees, so the
// column i = 0 has no room below the core and is left out.
#cetz.canvas(length: 0.72cm, {
  import cetz.draw: *

  let nu = 1 / 3
  let sitio(i, j) = {
    let (x, y) = (i, j + 0.5)
    let r2 = x * x + y * y
    let ang = calc.atan2(x, y)
    if ang < -90deg or (i < 0 and ang <= -90deg) { ang += 360deg }
    let u = (ang.rad() + x * y / (2 * (1 - nu) * r2)) / (2 * calc.pi)
    let v = -((1 - 2 * nu) / (4 * (1 - nu)) * calc.ln(r2) + (x * x - y * y) / (4 * (1 - nu) * r2)) / (2 * calc.pi)
    (x + u - 0.25, y + v)
  }
  let existe(i, j) = not (i == 0 and j < 0)
  // The neighbour to the right skips the missing column.
  let derecha(i, j) = if i == -1 and j < 0 { 1 } else { i + 1 }
  let (n, m) = (5, 4)
  let en-plano(i) = i == 0

  for j in range(-m, m) {
    for i in range(-n, n + 1) {
      if not existe(i, j) { continue }
      let d = derecha(i, j)
      if d <= n { line(sitio(i, j), sitio(d, j), stroke: 0.6pt + tenue) }
      if j + 1 < m and existe(i, j + 1) {
        line(sitio(i, j), sitio(i, j + 1), stroke: if en-plano(i) { 1.6pt + acento } else { 0.6pt + tenue })
      }
    }
  }

  // The Burgers circuit: six steps right, five up, six left and five down.
  let camino = ((-3, -3),)
  for _ in range(6) { let (i, j) = camino.last(); camino.push((derecha(i, j), j)) }
  for _ in range(5) { let (i, j) = camino.last(); camino.push((i, j + 1)) }
  for _ in range(6) { let (i, j) = camino.last(); camino.push((i - 1, j)) }
  for _ in range(5) { let (i, j) = camino.last(); camino.push((i, j - 1)) }
  line(..camino.map(((i, j)) => sitio(i, j)), stroke: 1.4pt + calido)
  let (fin, inicio) = (sitio(..camino.last()), sitio(..camino.first()))
  line(fin, inicio, stroke: 2pt + tinta, mark: (end: "stealth", fill: tinta))

  for j in range(-m, m) {
    for i in range(-n, n + 1) {
      if existe(i, j) { circle(sitio(i, j), radius: 0.13, fill: if en-plano(i) { acento } else { tinta }, stroke: none) }
    }
  }
  let (a, b) = (fin.at(0) + inicio.at(0), fin.at(1) + inicio.at(1))
  content((a / 2, b / 2 - 0.12), $bold(b)$, anchor: "north")
})
