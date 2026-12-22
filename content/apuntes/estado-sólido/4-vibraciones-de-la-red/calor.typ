#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Debye's molar heat capacity against T / Theta_D, integrated by midpoints.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let gas = 8.314
  let debye(t) = {
    let (limite, pasos) = (calc.min(1 / t, 40), 200)
    let h = limite / pasos
    let suma = range(pasos).map(i => {
      let x = (i + 0.5) * h
      calc.pow(x, 4) * calc.exp(-x) / calc.pow(1 - calc.exp(-x), 2)
    }).sum()
    9 * gas * t * t * t * suma * h
  }
  let (ex, ey) = (6, 0.13)

  line((0, 3 * gas * ey), (1.25 * ex, 3 * gas * ey), stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed"))
  content((1.25 * ex + 0.1, 3 * gas * ey), text(fill: tenue)[$3R$], anchor: "west")
  line((0, 0), (1.3 * ex, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 29 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((1.3 * ex + 0.1, 0), $T\/Theta_D$, anchor: "west")
  content((0.15, 29 * ey), [$C$ (J mol#super[−1] K#super[−1])], anchor: "west")
  for t in (0.5, 1) {
    line((t * ex, 0), (t * ex, -0.1), stroke: 0.8pt + tinta)
    content((t * ex, -0.2), [#t], anchor: "north")
  }
  for c in (10, 20) {
    line((0, c * ey), (-0.1, c * ey), stroke: 0.8pt + tinta)
    content((-0.2, c * ey), [#c], anchor: "east")
  }
  let puntos = range(1, 101).map(i => {
    let t = i / 80
    (t * ex, debye(t) * ey)
  })
  line((0, 0), ..puntos, stroke: 1.4pt + acento)
})
