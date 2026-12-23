#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let v(x, y, z) = (3.6 * (x + 0.42 * y), 3.6 * (z + 0.3 * y))
  let esquinas = ()
  for x in (0, 1) { for y in (0, 1) { for z in (0, 1) { esquinas.push((x, y, z)) } } }
  let resta(p, q) = p.zip(q).map(((a, b)) => calc.abs(a - b)).sum()
  for (i, p) in esquinas.enumerate() {
    for q in esquinas.slice(i + 1) {
      if resta(p, q) == 1 { line(v(..p), v(..q), stroke: if (0, 1, 0) in (p, q) { guia } else { eje }) }
    }
  }
  let caras = ((0.5, 0.5, 0), (0.5, 0.5, 1), (0.5, 0, 0.5), (0.5, 1, 0.5), (0, 0.5, 0.5), (1, 0.5, 0.5))
  for (i, p) in caras.enumerate() {
    for (j, q) in caras.enumerate() {
      if calc.quo(i, 2) < calc.quo(j, 2) { line(v(..p), v(..q), stroke: calido + 0.7pt) }
    }
  }
  let bola(p, color, r) = circle(p, radius: r, fill: color, stroke: borde)
  for p in esquinas { bola(v(..p), tenue, 0.27) }
  bola(v(0.5, 0.5, 0.5), acento, 0.2)
  for p in caras { bola(v(..p), calido, 0.13) }
  for (i, (n, color, r)) in (([Sr], tenue, 0.27), ([Ti], acento, 0.2), ([O], calido, 0.13)).enumerate() {
    bola((6.4, 3.4 - 0.8 * i), color, r)
    rotulo((6.7, 3.4 - 0.8 * i), n, ancla: "west")
  }
  cota((0, -0.55), (3.6, -0.55), $a$, ancla: "north")
})
