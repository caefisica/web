#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Loss functions of a free electron gas with ħω_p = 15 eV and ħγ = 0.8 eV:
// Im(−1/ε) inside the metal and Im(−1/(ε+1)) at its surface.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (wp, g) = (15, 0.8)
  let ws = wp / calc.sqrt(2)
  let (ex, ey) = (0.38, 0.22)
  let pico(w, w0, a) = a * w0 * w0 * g * w / (calc.pow(w0 * w0 - w * w, 2) + g * g * w * w)
  let es = range(0, 441).map(i => i * 0.05)
  line((0, 0), (22 * ex + 0.6, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 19.5 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for v in (5, 10, 15, 20) {
    line((v * ex, 0), (v * ex, -0.1), stroke: 0.8pt + tinta)
    content((v * ex, -0.2), [#v], anchor: "north")
  }
  line(..es.map(w => (w * ex, pico(w, ws, 0.5) * ey)), stroke: 1.6pt + calido)
  line(..es.map(w => (w * ex, pico(w, wp, 1) * ey)), stroke: 1.6pt + acento)
  content((15.8 * ex, 17 * ey), text(fill: acento)[$op("Im")(-1 \/ epsilon)$], anchor: "west")
  content((9.9 * ex, 6.3 * ey), text(fill: calido)[$op("Im")(-1 \/ (epsilon + 1))$], anchor: "east")
  content((11 * ex, -0.8), [energía perdida (eV)], anchor: "north")
})
