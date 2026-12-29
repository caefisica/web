#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Ideal diode at 300 K with J_0 = 1e-12 A/cm², dark and with a photocurrent
// of 40 mA/cm². The rectangle touches the curve at the largest power, at
// 0.551 V and 38.2 mA/cm².
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey) = (10, 0.06)
  let j(v) = 1e-9 * (calc.exp(v / 0.025852) - 1)
  let curva(luz) = range(0, 361).map(i => {
    let v = -0.2 + 0.9 * i / 360
    (v * ex, (j(v) - luz) * ey)
  }).filter(p => p.at(1) <= 45 * ey)
  rect((0, 0), (0.551 * ex, -38.2 * ey), fill: calido.transparentize(80%), stroke: none)
  line((-0.22 * ex, 0), (0.76 * ex, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -50 * ey), (0, 50 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((0.77 * ex, 0), $U " (V)"$, anchor: "west")
  content((0.15, 50 * ey), $J " (mA/cm"^2")"$, anchor: "west")
  for v in (0.2, 0.4) {
    line((v * ex, 0), (v * ex, 0.1), stroke: 0.8pt + tinta)
    content((v * ex, 0.18), [#v], anchor: "south")
  }
  for y in (-40, -20, 20, 40) {
    line((0, y * ey), (-0.1, y * ey), stroke: 0.8pt + tinta)
    content((-0.18, y * ey), if y < 0 { $-#calc.abs(y)$ } else { $#y$ }, anchor: if y == -40 { "north-east" } else { "east" })
  }
  line(..curva(0), stroke: 1.6pt + acento)
  line(..curva(40), stroke: 1.6pt + calido)
  circle((0.551 * ex, -38.2 * ey), radius: 0.08, fill: calido, stroke: none)
  content((0.275 * ex, -19 * ey), text(fill: calido)[potencia máxima])
  content((0.6 * ex, 32 * ey), text(fill: acento)[sin luz], anchor: "east")
  content((0.65 * ex, -20 * ey), text(fill: calido)[con luz], anchor: "west")
})
