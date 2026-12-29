#import "/assets/typst/figura.typ": *
#show: figura

// The molar heat capacity against T / Theta_D in the classical, Debye and
// Einstein models.
#let gas = 8.314

/// Debye's integral, by midpoints. Above x = 40 the integrand is zero.
#let debye(t) = {
  let (limite, pasos) = (calc.min(1 / t, 40), 200)
  let h = limite / pasos
  let suma = range(pasos).map(i => {
    let x = (i + 0.5) * h
    calc.pow(x, 4) * calc.exp(-x) / calc.pow(1 - calc.exp(-x), 2)
  }).sum()
  9 * gas * t * t * t * suma * h
}

/// With Theta_E = sqrt(3/5) Theta_D both models agree at high temperature.
#let einstein(t) = {
  let x = calc.sqrt(3 / 5) / t
  3 * gas * x * x * calc.exp(-x) / calc.pow(1 - calc.exp(-x), 2)
}

#let p = plano((0, 1), (0, 29), ancho: 8, alto: 4.4)

#lienzo({
  marco(
    p, rejilla: false, nombres: ($T\/Theta_D$, [$C$ (J mol#super[−1] K#super[−1])]),
    xs: ((0.5, $0.5$), (1, $1$)), ys: (10, 20),
  )

  cetz.draw.line(en(p, 0, 3 * gas), en(p, 1, 3 * gas), stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed"))
  traza(p, einstein, 0.02, 1, trazo: calido + 1.4pt)
  traza(p, debye, 0.01, 1, trazo: acento + 1.4pt)

  rotulo(en(p, 1, 3 * gas), text(fill: tenue)[$3R$], ancla: "west", sep: 0.12)
  rotulo(en(p, 0.25, 12.4), text(fill: acento)[Debye], ancla: "south-east", sep: 0.1)
  rotulo(en(p, 0.17, 6), text(fill: calido)[Einstein], ancla: "north-west", sep: 0.1)
})
