#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// E = -g mu_N B m for I = 3/2 and g > 0.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let largo = 5
  let paso = 0.95
  line((0, 0), (largo + 2.6, 0), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
  line((0, -2.1), (0, 2.2), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
  content((largo + 2.85, 0), $B$)
  content((-0.3, 2.15), $E$)

  for (m, t) in ((1.5, $m = +3\/2$), (0.5, $m = +1\/2$), (-0.5, $m = -1\/2$), (-1.5, $m = -3\/2$)) {
    let y = -m * paso
    line((0, 0), (largo, y), stroke: 1.2pt + acento)
    content((largo + 0.15, y), t, anchor: "west")
  }
  let x = 4
  let a = 0.5 * paso * x / largo
  let b = 1.5 * paso * x / largo
  line((x, a), (x, b), stroke: 0.9pt + calido, mark: (start: "stealth", end: "stealth", fill: calido))
  content((x - 0.15, b + 0.35), text(fill: calido)[$Delta E$])
})
