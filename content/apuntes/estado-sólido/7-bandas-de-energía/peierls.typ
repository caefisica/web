#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Bands of the half-filled chain, E = +-2B sqrt(cos^2 + d^2 sin^2), with d = 0
// (dashed) and d = 0.2. x runs over ka from -pi/2 to pi/2.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let d = 0.2
  let (sx, sy) = (2.0, 1.15)
  let banda(signo, d) = {
    let n = 160
    range(n + 1).map(i => -calc.pi / 2 + calc.pi * i / n).map(x => (sx * x, signo * 2 * sy * calc.sqrt(calc.pow(calc.cos(x), 2) + d * d * calc.pow(calc.sin(x), 2))))
  }
  let borde = sx * calc.pi / 2
  for x in (-borde, borde) { line((x, -2.6), (x, 2.6), stroke: (paint: tenue, thickness: 0.7pt, dash: "dotted")) }
  for s in (1, -1) { line(..banda(s, 0), stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed")) }
  line(..banda(1, d), stroke: 1.1pt + acento)
  line(..banda(-1, d), stroke: 2.4pt + acento)
  line((-borde - 0.3, 0), (borde + 0.5, 0), stroke: 0.7pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -2.6), (0, 2.9), stroke: 0.7pt + tinta, mark: (end: "stealth", fill: tinta))
  content((0.15, 2.9), anchor: "west", $E$)
  content((borde + 0.6, 0), anchor: "west", $k$)
  content((-borde, -2.7), anchor: "north", $-pi\/2a$)
  content((borde, -2.7), anchor: "north", $pi\/2a$)
  let g = 2 * d * sy
  line((borde + 0.2, -g), (borde + 0.2, g), stroke: 1pt + calido, mark: (start: "stealth", end: "stealth", fill: calido, scale: 0.6))
  content((borde + 0.35, 0.4), anchor: "west", text(fill: calido, $4 B delta$))

  // The chain before and after the distortion.
  let cadena(y, corre) = {
    let x(i) = 5.9 + 0.95 * i + corre * (if calc.rem(i, 2) == 0 { 1 } else { -1 })
    for i in range(5) {
      let corto = corre > 0 and calc.rem(i, 2) == 0
      line((x(i), y), (x(i + 1), y), stroke: (if corto { 2.4pt } else { 0.8pt }) + tinta)
    }
    for i in range(6) { circle((x(i), y), radius: 0.16, fill: acento, stroke: none) }
    let fin = if corre > 0 { 2 } else { 1 }
    line((x(0), y - 0.45), (x(fin), y - 0.45), stroke: 0.7pt + tenue, mark: (start: "stealth", end: "stealth", fill: tenue, scale: 0.5))
    content(((x(0) + x(fin)) / 2, y - 0.55), anchor: "north", if corre > 0 { $2a$ } else { $a$ })
  }
  cadena(1.5, 0)
  cadena(-0.9, 0.14)
})
