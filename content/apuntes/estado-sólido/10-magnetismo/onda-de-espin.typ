#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A spin wave of wavelength 10 a. Each spin leans 0.45 rad and turns 36° more than
// the one before; the circle is the precession seen in perspective. Below, the
// energy of the wave in a chain, 2 J (1 − cos ka) for spin 1/2.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let paso = 0.95
  let (alto, radio) = (1.35, 0.42)
  let punta(i) = {
    let f = i * 36deg
    (i * paso + radio * calc.cos(f), alto + 0.35 * radio * calc.sin(f))
  }
  line((-0.4, 0), (10 * paso + 0.4, 0), stroke: 0.7pt + tenue)
  for i in range(0, 11) {
    circle((i * paso, alto), radius: (radio, 0.35 * radio), stroke: 0.6pt + tenue)
  }
  line(..range(0, 201).map(j => punta(j / 20)), stroke: (paint: calido, thickness: 1pt))
  for i in range(0, 11) {
    line((i * paso, 0), punta(i), stroke: 1.4pt + acento, mark: (end: "stealth", fill: acento))
    circle((i * paso, 0), radius: 0.07, fill: tinta, stroke: none)
  }
  let (ox, oy, ex, ey) = (1.6, -4.4, 2.0, 0.75)
  line((ox, oy), (ox + calc.pi * ex + 0.6, oy), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((ox, oy), (ox, oy + 4 * ey + 0.6), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  let curva(f, tope) = range(0, 81).map(i => {
    let k = tope * i / 80
    (ox + k * ex, oy + f(k) * ey)
  })
  line(..curva(k => k * k, 2.05), stroke: (paint: tenue, thickness: 1pt, dash: "dashed"))
  line(..curva(k => 2 * (1 - calc.cos(k)), calc.pi), stroke: 1.6pt + acento)
  line((ox + calc.pi * ex, oy), (ox + calc.pi * ex, oy - 0.1), stroke: 0.8pt + tinta)
  content((ox + calc.pi * ex, oy - 0.2), $pi\/a$, anchor: "north")
  content((ox + calc.pi * ex + 0.65, oy), $k$, anchor: "west")
  line((ox, oy + 4 * ey), (ox - 0.1, oy + 4 * ey), stroke: 0.8pt + tinta)
  content((ox - 0.2, oy + 4 * ey), $4 J$, anchor: "east")
  content((ox + 0.15, oy + 4 * ey + 0.6), $E(k)$, anchor: "west")
  content((ox + 1.75 * ex, oy + 3.7 * ey), text(fill: tenue, $D k^2$), anchor: "east")
})
