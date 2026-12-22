#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Intensity against u = d sin(theta) / lambda, with d = 3a, for 1, 2 and 8
// slits. Each curve is scaled to its own maximum.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ancho = 1.05
  let alto = 1.7
  let paso = 2.6
  let rendija(u) = {
    let b = calc.pi * u / 3
    if calc.abs(b) < 1e-6 { 1 } else { calc.pow(calc.sin(b) / b, 2) }
  }
  let red(n, u) = {
    let g = calc.pi * u
    let s = calc.sin(g)
    if calc.abs(s) < 1e-6 { 1 } else { calc.pow(calc.sin(n * g) / (n * s), 2) }
  }
  let curva(f, y, trazo) = line(..range(-520, 521).map(i => {
    let u = i / 100
    (u * ancho, y + alto * f(u))
  }), stroke: trazo)

  for (i, n) in (1, 2, 8).enumerate() {
    let y = -i * paso
    line((-5.2 * ancho, y), (5.2 * ancho, y), stroke: 0.7pt + tenue)
    if n > 1 {
      curva(rendija, y, (paint: calido, thickness: 0.8pt, dash: "dashed"))
      curva(u => rendija(u) * red(n, u), y, 1.1pt + acento)
    } else {
      curva(rendija, y, 1.1pt + calido)
    }
    content((-5.2 * ancho, y + alto * 0.8), ([una rendija], [dos rendijas], [ocho rendijas]).at(i), anchor: "west")
  }
  let y = -2 * paso
  for m in range(-5, 6) { content((m * ancho, y - 0.3), $#m$) }
  content((0, y - 0.95), $d "sen" theta \/ lambda$)
})
