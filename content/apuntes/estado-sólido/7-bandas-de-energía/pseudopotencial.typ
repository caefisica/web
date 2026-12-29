#import "/assets/typst/figura.typ": *
#show: figura

// The potential of an ion, the pseudopotential that replaces it, and the wave
// of a valence electron in each one. Outside r = 1 (the radius r_c) both agree.
#let coulomb(r) = -1 / r
#let suave(r) = if r > 1 { -1 / r } else { -1.5 + 0.5 * r * r }

#let fuera(r) = 0.62 * r * calc.exp(-0.42 * r)
#let onda(r) = if r > 1 { fuera(r) } else { fuera(r) - 0.95 * calc.sin(2 * calc.pi * r) * calc.pow(1 - r, 2) * 1.6 }

#let p = plano((0, 4), (-3, 1.1), ancho: 7.5, alto: 5)

#lienzo({
  marco(p, xs: ((1, $r_c$),), nombres: ($r$, []), rejilla: false)
  cetz.draw.line(en(p, 1, -3), en(p, 1, 1.1), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))

  let real = (paint: tinta, thickness: 1pt, dash: "dashed")
  traza(p, coulomb, 0.3, 4, trazo: real)
  traza(p, suave, 0, 4, trazo: acento + 1.6pt)
  traza(p, onda, 0, 1, trazo: real)
  traza(p, fuera, 0, 4, trazo: calido + 1.6pt)

  rotulo(en(p, 2.6, fuera(2.6)), text(fill: calido)[Onda], ancla: "south", sep: 0.12)
  rotulo(en(p, 2, -0.55), text(fill: acento)[Potencial], ancla: "north-west", sep: 0.12)
})
