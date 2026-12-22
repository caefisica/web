#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Bloch-Grueneisen resistivity against T / Theta, in units of its value at
// Theta, for a pure metal and two with impurities. Integrated by midpoints.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let integral(t) = {
    let (limite, pasos) = (calc.min(1 / t, 40), 160)
    let h = limite / pasos
    let suma = range(pasos).map(i => {
      let x = (i + 0.5) * h
      calc.pow(x, 5) * calc.exp(-x) / calc.pow(1 - calc.exp(-x), 2)
    }).sum()
    calc.pow(t, 5) * suma * h
  }
  let uno = integral(1)
  let (ex, ey) = (10, 6)
  let curva = range(1, 71).map(i => (i / 100, integral(i / 100) / uno))

  line((0, 0), (0.75 * ex, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 0.85 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((0.75 * ex + 0.1, 0), $T\/Theta$, anchor: "west")
  content((0.15, 0.85 * ey), $rho(T)\/rho_"fon" (Theta)$, anchor: "west")
  for t in (0.2, 0.4, 0.6) {
    line((t * ex, 0), (t * ex, -0.1), stroke: 0.8pt + tinta)
    content((t * ex, -0.2), [#t], anchor: "north")
  }
  for r in (0.2, 0.4, 0.6) {
    line((0, r * ey), (-0.1, r * ey), stroke: 0.8pt + tinta)
    content((-0.2, r * ey), [#r], anchor: "east")
  }
  for (resto, trazo) in ((0, 1.4pt + acento), (0.06, 1.2pt + calido), (0.12, 1.2pt + calido)) {
    line((0, resto * ey), ..curva.map(((t, r)) => (t * ex, (r + resto) * ey)), stroke: trazo)
  }
  content((0.55 * ex, 0.4 * ey), text(fill: acento)[puro], anchor: "north-west")
  content((0.34 * ex, 0.44 * ey), text(fill: calido)[con impurezas], anchor: "south-east")
})
