#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The two branches of a chain of masses m and 2m with equal springs, in units
// where K/m = 1. k runs over the first Brillouin zone, in units of pi/a.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey) = (3, 1.9)
  let rama(signo) = range(-60, 61).map(i => {
    let k = i / 60
    let suma = 1 + 1 / 2
    let raiz = calc.sqrt(suma * suma - 2 * calc.pow(calc.sin(k * 90deg), 2))
    (k * ex, ey * calc.sqrt(calc.max(0, suma + signo * raiz)))
  })

  rect((-ex, ey * 1), (ex, ey * calc.sqrt(2)), fill: tenue.transparentize(88%), stroke: none)
  for x in (-ex, ex) { line((x, 0), (x, ey * 1.95), stroke: (paint: tenue, thickness: 0.6pt, dash: "dotted")) }
  line((-ex - 0.4, 0), (ex + 0.6, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, ey * 2.05), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((ex + 0.7, 0), $k$, anchor: "west")
  content((0.12, ey * 2.05), $omega$, anchor: "west")
  content((ex, -0.15), $pi\/a$, anchor: "north")
  content((-ex, -0.15), $-pi\/a$, anchor: "north")

  line(..rama(-1), stroke: 1.4pt + acento)
  line(..rama(1), stroke: 1.4pt + calido)
  content((ex + 0.15, ey * 0.95), text(fill: acento)[acústica], anchor: "west")
  content((ex + 0.15, ey * 1.45), text(fill: calido)[óptica], anchor: "west")
})
