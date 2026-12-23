#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 2
  let a = 46deg
  let (x, y) = polar(r, a)
  line(..puntos(t => polar(r, t), a, 180deg - a), close: true, fill: relleno, stroke: none)
  circle((0, 0), radius: r, stroke: borde)
  anillo((0, 0), r, 0.36, oculta: true)
  anillo((0, y), x, 0.25, oculta: true)
  line((0, 0), (r, 0), stroke: guia)
  punto((0, 0), radio: 0.05)
  rotulo((r / 2, 0), $r$, ancla: "south", sep: 0.08)
  line((0, r), (2.7, r), stroke: guia)
  line((x, y), (2.7, y), stroke: guia)
  cota((2.6, y), (2.6, r), $h$, ancla: "west")
  let c = 6.4
  let (r1, r2, b, t) = (1.2, 2, -1.3, 1.3)
  anillo((c, t), r1, 0.2)
  anillo((c, b), r2, 0.36, oculta: true)
  line((c - r1, t), (c - r2, b), stroke: borde)
  line((c + r1, t), (c + r2, b), stroke: borde)
  line((c, t), (c + r1, t), stroke: guia)
  line((c, b), (c + r2, b), stroke: guia)
  punto((c, t), radio: 0.05)
  punto((c, b), radio: 0.05)
  rotulo((c + r1 / 2, t + 0.15), $r$, ancla: "south", sep: 0.08)
  rotulo((c + 0.35 * r2, b), $R$, ancla: "south", sep: 0.03)
  cota((c + 2.5, b), (c + 2.5, t), $h$, ancla: "west")
})
