#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 2500), (0, 10.5), ancho: 8.5, alto: 5)
  marco(p, xs: (0, 500, 1000, 1500, 2000, 2500), ys: (0, 2, 4, 6, 8, 10), nombres: ($lambda thick "(nm)"$, $R_lambda thick (10^13 thick "W/m"^3)$))
  // Planck's law with the wavelength in micrometres and T in thousands of kelvin.
  let r(t) = x => { let l = x / 1000; 37.418 / calc.pow(l, 5) / (calc.exp(14.3878 / (l * t)) - 1) }
  traza(p, r(4), 60, 2500, trazo: (paint: tinta, thickness: 1.4pt))
  traza(p, r(5), 60, 2500)
  traza(p, r(6), 60, 2500, trazo: segundo)
  rotulo(en(p, 620, 8.6), text(fill: calido)[6000 K], ancla: "west")
  rotulo(en(p, 580, 4.05), text(fill: acento)[5000 K], ancla: "south", sep: 0.06)
  rotulo(en(p, 724, 1.33), [4000 K], ancla: "south", sep: 0.06)
})
