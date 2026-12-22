#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let r = 1.6
  let h = 0.2
  let panel(ox, titulo, paso, n) = {
    line((ox - 2.9, 0), (ox + 2.9, 0), stroke: eje, mark: punta)
    line((ox, -2.9), (ox, 2.9), stroke: eje, mark: punta)
    content((ox + 3, 0), $q$, anchor: "west")
    content((ox + 0.15, 3), $v$, anchor: "south")
    circle((ox, 0), radius: r, stroke: guia)
    let (q, v) = (1.0, 0.0)
    for _ in range(n) {
      circle((ox + r * q, r * v), radius: 0.06, fill: acento, stroke: none)
      (q, v) = paso(q, v)
    }
    content((ox, -3.2), titulo, anchor: "north")
  }
  panel(0, [Euler], (q, v) => (q + v * h, v - q * h), 32)
  panel(7.4, [Verlet], (q, v) => {
    let n = q + v * h - q * h * h / 2
    (n, v - (q + n) / 2 * h)
  }, 32)
})
