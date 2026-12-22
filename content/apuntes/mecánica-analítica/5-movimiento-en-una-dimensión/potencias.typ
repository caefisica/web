#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let trazos = (
    (1, calido, $n = 1$),
    (2, tinta, $n = 2$),
    (3, acento, $n = 3$),
  )
  line((-2.6, 0), (2.7, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 3.6), stroke: eje, mark: punta)
  content((2.8, 0), $x$, anchor: "west")
  content((0, 3.7), $U(x)$, anchor: "south")
  for (n, c, _) in trazos {
    let xm = calc.min(2.4, calc.pow(3.2 * calc.fact(n) / 1.3, 1 / n))
    line(..range(0, 81).map(i => {
      let x = -xm + 2 * xm * i / 80
      (x, 1.3 / calc.fact(n) * calc.pow(calc.abs(x), n))
    }), stroke: (paint: c, thickness: 1.4pt))
  }
  let o = 5.4
  line((o, 0), (o + 5, 0), stroke: eje, mark: punta)
  line((o, 0), (o, 3.6), stroke: eje, mark: punta)
  content((o + 5.1, 0), $E$, anchor: "west")
  content((o, 3.7), $T(E)$, anchor: "south")
  // T is drawn relative to its value at E = 2, where the three curves cross.
  for (n, c, l) in trazos {
    let f(e) = 1.7 * calc.pow(e / 2, 1 / n - 0.5)
    line(..range(0, 81).map(i => {
      let e = 0.03 + 4.4 * calc.pow(i / 80, 2)
      (o + e, f(e))
    }).filter(p => p.at(1) < 3.5), stroke: (paint: c, thickness: 1.4pt))
    let ancla = if n == 3 { "north-west" } else if n == 2 { "south-west" } else { "west" }
    content((o + 4.6, f(4.43)), l, anchor: ancla)
  }
})
