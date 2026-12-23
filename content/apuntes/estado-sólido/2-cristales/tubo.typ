#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A copper tube at 35 kV: Kramers' continuum plus the two K lines. The height
// of the lines is not to scale.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let corte = 12.398 / 35
  let fondo-continuo(l) = if l <= corte { 0 } else { 4 * (l / corte - 1) * calc.pow(corte / l, 2) }
  let linea(l, centro, alto) = alto * calc.exp(-calc.pow((l - centro) / 0.008, 2))
  let total(l) = 1.4 * fondo-continuo(l) + linea(l, 1.392, 1.2) + linea(l, 1.542, 3.4)
  let sx = 4.4
  let n = 1100
  let puntos = range(n + 1).map(i => corte + (2 - corte) * i / n).map(l => (l * sx, total(l)))
  line((corte * sx, 0), ..puntos, stroke: 1.3pt + acento)

  line((0, 0), (2.12 * sx, 0), stroke: 0.7pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 4.9), stroke: 0.7pt + tinta, mark: (end: "stealth", fill: tinta))
  for l in (0.5, 1, 1.5, 2) {
    line((l * sx, 0), (l * sx, -0.1), stroke: 0.7pt + tinta)
    content((l * sx, -0.18), anchor: "north", $#l$)
  }
  content((1.06 * sx, -0.75), anchor: "north", [longitud de onda (Å)])
  content((0.15, 4.9), anchor: "west", [intensidad])
  content((corte * sx - 0.12, 0.35), anchor: "east", text(fill: calido, $lambda_"mín"$))
  circle((corte * sx, 0), radius: 0.07, fill: calido, stroke: none)
  content((1.392 * sx, total(1.392) + 0.1), anchor: "south", $K_beta$)
  content((1.542 * sx, total(1.542) + 0.1), anchor: "south", $K_alpha$)
})
