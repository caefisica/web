#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 420), (0, 220), ancho: 8.4, alto: 4.4)
  marco(p, xs: range(0, 401, step: 100), ys: range(0, 201, step: 50), nombres: ($x thick ("m")$, $y thick ("m")$))
  // Drag proportional to the square of the speed, c = 0,005 per metre.
  let (h, c, g) = (0.02, 0.005, 9.8)
  let a(u, v) = { let s = calc.sqrt(u * u + v * v); (-c * s * u, -g - c * s * v) }
  let (x, y, u, v) = (0, 0, 150, 150)
  let ps = ((0, 0),)
  while y >= 0 {
    let (ax, ay) = a(u, v)
    let (um, vm) = (u + h / 2 * ax, v + h / 2 * ay)
    let (bx, by) = a(um, vm)
    x += h * um
    y += h * vm
    u += h * bx
    v += h * by
    ps.push((x, calc.max(y, 0)))
  }
  line(..ps.map(q => en(p, ..q)), stroke: objeto)
})
