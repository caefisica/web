#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Eq. (35) with Omega_1 = 12 Omega; a real pendulum has a ratio of thousands.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let a = 3
  circle((0, 0), radius: a, stroke: guia)
  line((-3.6, 0), (3.9, 0), stroke: eje, mark: punta)
  line((0, -3.6), (0, 3.9), stroke: eje, mark: punta)
  content((4, 0), $x$, anchor: "west")
  content((0.15, 3.9), $y$, anchor: "west")
  line(..range(0, 301).map(i => {
    let w = 75deg * i / 300
    (a * calc.cos(w) * calc.cos(12 * w), -a * calc.sin(w) * calc.cos(12 * w))
  }), stroke: (paint: acento, thickness: 1pt))
  circle((a, 0), radius: 0.1, fill: tinta, stroke: none)
  arc((3.4 * calc.cos(-8deg), 3.4 * calc.sin(-8deg)), start: -8deg, stop: -55deg, radius: 3.4, stroke: (paint: calido, thickness: 1.4pt), mark: (end: "stealth", fill: calido))
  content((3.4 * calc.cos(-32deg) + 0.2, 3.4 * calc.sin(-32deg)), $Omega t$, anchor: "west")
})
