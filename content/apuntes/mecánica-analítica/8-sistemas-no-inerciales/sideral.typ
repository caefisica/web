#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The orbital step is drawn at 35 degrees; the real one is about one degree.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let polar(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let R = 6
  circle((0, 0), radius: 0.5, fill: calido, stroke: none)
  content((0, -0.75), [Sol], anchor: "north")
  arc(polar(R, -28deg), start: -28deg, stop: 26deg, radius: R, stroke: guia, mark: (end: "stealth", fill: tenue))
  for (a, nombre) in ((-20deg, [1]), (15deg, [2])) {
    let c = polar(R, a)
    line(polar(0.6, a), polar(R - 0.6, a), stroke: guia)
    circle(c, radius: 0.6, fill: fondo, stroke: (paint: acento, thickness: 1.4pt))
    line(c, (c.at(0) + 1.25 * calc.cos(160deg), c.at(1) + 1.25 * calc.sin(160deg)), ..vec(tinta))
    content((c.at(0) + 0.8, c.at(1)), nombre, anchor: "west")
  }
  let c = polar(R, 15deg)
  arc(
    (c.at(0) + 1.7 * calc.cos(160deg), c.at(1) + 1.7 * calc.sin(160deg)),
    start: 160deg, stop: 195deg, radius: 1.7, stroke: eje, mark: (end: "stealth", fill: tinta),
  )
  content((c.at(0) - 1.75, c.at(1) + 0.8), [falta girar esto], anchor: "south-east")
})
