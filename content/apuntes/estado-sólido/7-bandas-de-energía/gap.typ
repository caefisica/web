#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// k in units of pi/a and E in units of the free energy at the zone boundary.
// The bands are the two-wave solution, which mixes k with k - G.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let v = 0.22
  let (ex, ey) = (2.3, 1.5)
  let p(k, e) = (k * ex, e * ey)
  let libre(k) = k * k
  let banda(k, signo) = {
    let q = calc.abs(k)
    let (a, b) = (libre(q), libre(q - 2))
    (a + b) / 2 + signo * calc.sqrt(calc.pow((a - b) / 2, 2) + v * v)
  }
  let curva(desde, hasta, f) = range(61).map(i => {
    let k = desde + (hasta - desde) * i / 60
    p(k, f(k))
  })

  rect(p(-1.6, 1 - v), p(1.6, 1 + v), fill: calido.transparentize(85%), stroke: none)
  for k in (-1, 1) { line(p(k, 0), p(k, 2.7), stroke: (paint: tenue, thickness: 0.6pt, dash: "dotted")) }
  line(p(-1.75, 0), p(1.8, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line(p(0, 0), p(0, 2.8), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content(p(1.85, 0), $k$, anchor: "west")
  content((0.12, 2.8 * ey), $E$, anchor: "west")
  content((ex, -0.15), $pi\/a$, anchor: "north")
  content((-ex, -0.15), $-pi\/a$, anchor: "north")

  line(..curva(-1.6, 1.6, libre), stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed"))
  line(..curva(-1, 1, k => banda(k, -1)), stroke: 1.4pt + acento)
  line(..curva(1, 1.6, k => banda(k, 1)), stroke: 1.4pt + acento)
  line(..curva(-1.6, -1, k => banda(k, 1)), stroke: 1.4pt + acento)

  line(p(1.68, 1 - v), p(1.68, 1 + v), stroke: 0.9pt + calido, mark: (start: "stealth", end: "stealth", fill: calido, scale: 0.6))
  content(p(1.74, 1), text(fill: calido)[$E_g$], anchor: "west")
})
