#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (a1, a2) = ((0.4, 0), (0.1, 0.2))
  let (b1, b2) = ((2.5, -1.25), (0, 5))
  let (x0, x1, y0, y1) = (-0.55, 0.95, -0.5, 1)
  // The part of the line g · r = m that lies inside the frame.
  let recta((gx, gy), m) = {
    let cortes = ()
    if gy != 0 { for x in (x0, x1) { cortes.push((x, (m - gx * x) / gy)) } }
    if gx != 0 { for y in (y0, y1) { cortes.push(((m - gy * y) / gx, y)) } }
    cortes.filter(((x, y)) => x >= x0 and x <= x1 and y >= y0 and y <= y1)
  }
  for (i, (h, k)) in ((1, 1), (1, 0), (5, 2)).enumerate() {
    let p((x, y)) = (3.2 * x + 5.4 * i, 3.2 * y)
    let g = (h * b1.at(0) + k * b2.at(0), h * b1.at(1) + k * b2.at(1))
    for m in range(-12, 13) {
      let ps = recta(g, m)
      if ps.len() > 1 { line(p(ps.at(0)), p(ps.at(1)), stroke: acento + 0.8pt) }
    }
    for a in range(-5, 6) {
      for b in range(-4, 7) {
        let (x, y) = (a * a1.at(0) + b * a2.at(0), b * a2.at(1))
        if x > x0 and x < x1 and y > y0 and y < y1 { punto(p((x, y)), radio: 0.06) }
      }
    }
    flecha(p((0, 0)), p(a1), nombre: $arrow(a)_1$, ancla: "north", color: calido, grosor: 1.4pt)
    flecha(p((0, 0)), p(a2), nombre: $arrow(a)_2$, ancla: "south-east", color: calido, grosor: 1.4pt, sep: 0.05)
    content(p((0.2, 1.12)), $(#h#k)$)
  }
})
