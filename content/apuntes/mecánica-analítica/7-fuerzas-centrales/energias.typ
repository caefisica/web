#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Same curve as efectivo.typ. Turning points of x^2 E + x - 1/2 = 0.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let (sx, sy) = (0.95, 3.6)
  let panel(x0, e, cortes, nombres, titulo) = {
    group({
      translate((x0, 0))
      line((0, -2.2), (0, 2.8), stroke: eje, mark: punta)
      line((0, 0), (6.1, 0), stroke: eje, mark: punta)
      content((6.2, 0), $r$, anchor: "west")
      content((-0.15, 2.7), $U_"ef"$, anchor: "east")
      line(..range(0, 81).map(i => {
        let x = 0.385 + 5.2 * i / 80
        (sx * x, sy * (1 / (2 * x * x) - 1 / x))
      }), stroke: curva)
      let hasta = if cortes.len() == 1 { 5.2 } else { sx * cortes.at(1) }
      line((0, sy * e), (5.4, sy * e), stroke: guia)
      line((sx * cortes.at(0), sy * e), (hasta, sy * e), stroke: (paint: calido, thickness: 1.4pt))
      content((-0.15, sy * e), $E$, anchor: "east")
      for (c, n) in cortes.zip(nombres) {
        if e < 0 { line((sx * c, sy * e), (sx * c, 0), stroke: guia) }
        circle((sx * c, sy * e), radius: 0.09, fill: tinta, stroke: none)
        content((sx * c + 0.08, calc.max(sy * e, 0) + 0.2), n, anchor: "south-west")
      }
      content((2.7, -2.7), titulo)
    })
  }
  panel(0, 0.35, (0.434,), ($r_"mín"$,), [$E > 0$: no ligado])
  panel(9, -0.17, (0.553, 5.33), ($r_"mín"$, $r_"máx"$), [$E < 0$: ligado])
})
