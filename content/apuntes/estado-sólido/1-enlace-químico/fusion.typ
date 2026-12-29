#import "/assets/typst/figura.typ": *
#show: figura

// Free energy of a solid and its liquid. Both fall faster as the temperature
// rises; the liquid has more energy and more entropy. They meet at T = 5.
#let solido(T) = 2.0 - 0.03 * T * T
#let liquido(T) = solido(T) + 0.32 * (5 - T)

#let p = plano((0, 9), (-2.4, 4), ancho: 7.5, alto: 4.6)
#let discontinua = (paint: tenue, thickness: 0.6pt, dash: "dashed")

#lienzo({
  marco(p, xs: ((5, $T_f$),), nombres: ($T$, $F$), rejilla: false)
  traza(p, solido, 0, 5, trazo: acento + 1.6pt)
  traza(p, solido, 5, 8.6, trazo: (paint: acento, thickness: 0.9pt, dash: "dashed"))
  traza(p, liquido, 0, 5, trazo: (paint: calido, thickness: 0.9pt, dash: "dashed"))
  traza(p, liquido, 5, 8.6, trazo: calido + 1.6pt)
  cetz.draw.line(en(p, 5, -2.4), en(p, 5, solido(5)), stroke: discontinua)
  cetz.draw.circle(en(p, 5, solido(5)), radius: 0.07, fill: tinta, stroke: none)
  rotulo(en(p, 1.2, solido(1.2)), text(fill: acento)[Sólido], ancla: "north", sep: 0.15)
  rotulo(en(p, 1.6, liquido(1.6)), text(fill: calido)[Líquido], ancla: "south-west", sep: 0.1)
})
