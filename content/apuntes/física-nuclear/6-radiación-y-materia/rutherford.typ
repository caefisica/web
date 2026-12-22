#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Coulomb repulsion with d = 1, unit mass and unit speed at infinity, so
// a = r / (2 r^3). Velocity Verlet from far to the left.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ac(x, y) = {
    let r3 = calc.pow(x * x + y * y, 1.5)
    (x / (2 * r3), y / (2 * r3))
  }
  let trayecto(b) = {
    let (x, y, vx, vy) = (-14.0, b, 1.0, 0.0)
    let dt = 0.02
    let puntos = ()
    let (ax, ay) = ac(x, y)
    for i in range(2600) {
      x += vx * dt + ax * dt * dt / 2
      y += vy * dt + ay * dt * dt / 2
      let (bx, by) = ac(x, y)
      vx += (ax + bx) * dt / 2
      vy += (ay + by) * dt / 2
      ax = bx
      ay = by
      if calc.abs(x) <= 4.6 and calc.abs(y) <= 3.8 {
        if calc.rem(i, 4) == 0 { puntos.push((x, y)) }
      } else if puntos.len() > 10 { break }
    }
    puntos
  }

  for b in (0.06, 0.3, 0.7, 1.2, 1.9) {
    for s in (1, -1) {
      let p = trayecto(b).map(((x, y)) => (x, s * y))
      line(..p, stroke: 1.1pt + acento, mark: (end: "stealth", fill: acento))
    }
  }
  circle((0, 0), radius: 0.14, fill: calido, stroke: none)

  line((-4.9, 0), (-4.9, 1.95), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((-5.2, 1), $b$)
})
