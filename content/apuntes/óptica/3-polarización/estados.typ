#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The tip of E at z = 0: x = cos(wt), y = cos(wt - delta). The wave comes out
// of the page, so a positive delta turns anticlockwise.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let paso = 4
  for (i, delta) in (0deg, 90deg, 45deg).enumerate() {
    let ox = i * paso
    let punto(t) = (ox + 1.15 * calc.cos(t), 1.15 * calc.cos(t - delta))
    line((ox - 1.6, 0), (ox + 1.6, 0), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
    line((ox, -1.6), (ox, 1.6), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
    line(..range(73).map(n => punto(n * 5deg)), stroke: 1.3pt + acento)
    if delta != 0deg {
      line(punto(66deg), punto(74deg), stroke: 1.3pt + acento, mark: (end: "stealth", fill: acento, scale: 1.4))
    }
    line((ox, 0), punto(25deg), stroke: 1.3pt + calido, mark: (end: "stealth", fill: calido))
    content((ox + 1.6, -0.3), $x$)
    content((ox + 0.3, 1.6), $y$)
    content((ox, -2.1), ([lineal], [circular], [elíptica]).at(i))
  }
})
