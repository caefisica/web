#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// B(x)/B₀ = cosh(x/λ)/cosh(d/2λ) in plates of thickness d = 10 λ, 3 λ and λ,
// drawn against x/d.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let eje = (end: "stealth", fill: tinta)
  let marcas-x(vs, f, y0: 0) = for v in vs {
    line((v * f, y0), (v * f, y0 - 0.1), stroke: 0.8pt + tinta)
    content((v * f, y0 - 0.2), [#v], anchor: "north")
  }
  let marcas-y(vs, f) = for v in vs {
    line((0, v * f), (-0.1, v * f), stroke: 0.8pt + tinta)
    content((-0.2, v * f), [#v], anchor: "east")
  }
  let (ex, ey) = (7, 4.6)
  let curva(d, c) = line(
    ..range(0, 141).map(i => {
      let s = i / 140 - 0.5
      ((s + 0.5) * ex, calc.cosh(s * d) / calc.cosh(d / 2) * ey)
    }),
    stroke: 1.6pt + c,
  )
  rect((0, 0), (ex, ey), stroke: 0.8pt + tenue)
  line((-0.9, ey), (0, ey), stroke: 1.6pt + tenue)
  line((ex, ey), (ex + 0.9, ey), stroke: 1.6pt + tenue)
  content((-0.2, 0), [0], anchor: "east")
  content((-0.2, ey / 2), [0.5], anchor: "east")
  content((-0.2, ey + 0.25), [1], anchor: "east")
  curva(10, acento)
  curva(3, calido)
  curva(1, tinta)
  content((ex / 2, 0.15), text(fill: acento)[$d = 10 lambda$], anchor: "south")
  content((ex / 2, 0.46 * ey), text(fill: calido)[$d = 3 lambda$], anchor: "south")
  content((ex / 2, 0.86 * ey), [$d = lambda$], anchor: "north")
  content((0, -0.2), [una cara], anchor: "north")
  content((ex, -0.2), [la otra], anchor: "north")
  content((ex / 2, ey + 0.15), $B \/ B_0$, anchor: "south")
})
