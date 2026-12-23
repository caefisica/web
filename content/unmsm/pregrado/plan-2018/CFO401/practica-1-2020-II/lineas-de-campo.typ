#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let cargas = ((0, 2.6, 3), (0, 0, -1))
  // The field of long charged wires, which keeps the count of lines in the plane.
  let campo((x, y)) = cargas.map(((a, b, c)) => {
    let d = (x - a) * (x - a) + (y - b) * (y - b)
    (c * (x - a) / d, c * (y - b) / d)
  }).fold((0, 0), suma)
  for i in range(18) {
    let ps = (polar(0.28, -80deg + 20deg * i, desde: (0, 2.6)),)
    while ps.len() < 300 {
      let (x, y) = ps.last()
      if calc.abs(x) > 2.9 or y > 5.6 or y < -2.6 or (distancia((0, 0), (x, y)) < 0.28) { break }
      ps.push(polar(0.04, rumbo((0, 0), campo((x, y))), desde: (x, y)))
    }
    recorrido(ps, grosor: 1pt, mitad: 0.55)
  }
  for (y, n) in ((2.6, $q_2$), (0, $q_1$)) {
    circle((0, y), radius: 0.32, fill: fondo, stroke: none)
    circle((0, y), radius: 0.32, fill: calido.transparentize(80%), stroke: borde)
    content((0, y), n)
  }
})
