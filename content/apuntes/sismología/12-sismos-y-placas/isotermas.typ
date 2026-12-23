#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 100), (120, 0), ancho: 8.5, alto: 4.6)
  marco(p, xs: (0, 20, 40, 60, 80), ys: (0, 40, 80, 120), nombres: ([], []))
  // Inverse error function of T / 1350, and 2 sqrt(kappa t) with t in Myr.
  for (T, s, trazo) in ((300, 0.1993, objeto), (700, 0.5019, objeto), (1100, 0.9372, segundo)) {
    let z(t) = s * 2 * calc.sqrt(1e-6 * t * 3.156e13) / 1000
    line(..puntos(q => en(p, q * q, z(q * q)), 0, 10, n: 80), stroke: trazo)
    rotulo(en(p, 100, z(100)), [#T °C], ancla: "west")
  }
  rotulo(en(p, 50, 0), [edad (millones de años)], ancla: "south", sep: 0.45)
  rotulo(en(p, 0, 60), [km], ancla: "east", sep: 0.9)
})
