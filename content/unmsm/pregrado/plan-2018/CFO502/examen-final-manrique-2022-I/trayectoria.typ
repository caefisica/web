#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-45, 5), (0, 12), ancho: 9, alto: 3.6)
  marco(p, xs: (-40, -30, -20, -10, 0), ys: (0, 5, 10), nombres: ($x thick ("m")$, $y thick ("m")$))
  // Drag against the air, which moves at -20 m/s along x.
  let h = 0.002
  let a(u, v) = { let s = calc.sqrt((u + 20) * (u + 20) + v * v); (-0.2 * s * (u + 20), -9.8 - 0.2 * s * v) }
  let (x, y, u, v) = (0, 0, 150 * calc.cos(53deg), 150 * calc.sin(53deg))
  let ps = ((0, 0),)
  let i = 0
  while y >= 0 {
    let (ax, ay) = a(u, v)
    let (um, vm) = (u + h / 2 * ax, v + h / 2 * ay)
    let (bx, by) = a(um, vm)
    x += h * um
    y += h * vm
    u += h * bx
    v += h * by
    i += 1
    if i < 100 or calc.rem(i, 10) == 0 or y < 0 { ps.push((x, calc.max(y, 0))) }
  }
  line(..ps.map(q => en(p, ..q)), stroke: objeto)
})
