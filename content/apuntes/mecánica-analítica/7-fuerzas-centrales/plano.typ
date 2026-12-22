#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// J is normal to the plane that holds r and v.
#let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  line(p(2.2, -3, 0), p(2.2, 3, 0), p(-2.2, 3, 0), p(-2.2, -3, 0), close: true, stroke: eje, fill: fondo)
  let orbita = range(0, 41).map(i => {
    let t = i * 9deg
    p(1.5 * calc.cos(t), 2 * calc.sin(t), 0)
  })
  line(..orbita, stroke: guia)
  line(p(0, 0, 0), p(0, 0, 3), ..vec(acento))
  content((0.2, 2.9), $arrow(J)$, anchor: "west")
  let q = (1.5 * calc.cos(50deg), 2 * calc.sin(50deg))
  line(p(0, 0, 0), p(..q, 0), ..vec(tinta))
  line(p(..q, 0), p(q.at(0) - 1.15, q.at(1) + 1.29 * 0.85, 0), ..vec(calido))
  content((0.35, -0.42), $arrow(r)$, anchor: "north")
  content((2.0, -0.22), $arrow(v)$, anchor: "north")
})
