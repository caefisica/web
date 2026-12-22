#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let panel(x0, s, titulo) = group({
    translate((x0, 0))
    line((0, 0), (0, 3.6), stroke: guia)
    line(..range(0, 31).map(i => {
      let a = 60deg * i / 30
      (s * 3.6 * (1 - calc.cos(a)), 3.6 * calc.sin(a))
    }), stroke: (paint: acento, thickness: 1.4pt), mark: (end: "stealth", fill: acento))
    circle((0, 0), radius: 0.1, fill: tinta, stroke: none)
    let a = 30deg
    let q = (s * 3.6 * (1 - calc.cos(a)), 3.6 * calc.sin(a))
    line(q, (q.at(0) + s * 1.3 * calc.cos(a), q.at(1) - 1.3 * calc.sin(a)), ..vec(calido))
    circle(q, radius: 0.1, fill: tinta, stroke: none)
    content((0, -0.6), titulo, anchor: "north")
  })
  panel(0, 1, [hemisferio norte])
  panel(7, -1, [hemisferio sur])
})
