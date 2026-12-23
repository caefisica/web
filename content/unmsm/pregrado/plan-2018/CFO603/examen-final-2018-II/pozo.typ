#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // The curves of an even and an odd bound state meet the circle of radius z₀ = 4.
  let p = plano((0, 4.6), (0, 5), ancho: 8, alto: 5.6)
  marco(p, xs: ((calc.pi / 2, $pi \/ 2$), (calc.pi, $pi$), (4, $z_0$)), ys: (0, 1, 2, 3, 4), nombres: ($z$, none))
  let tangente(z) = z * calc.tan(z)
  let cotangente(z) = -z / calc.tan(z)
  let discontinua = segundo + (dash: "dashed")
  traza(p, tangente, 0, 1.5, trazo: objeto)
  traza(p, tangente, calc.pi, 4.5, trazo: objeto)
  traza(p, cotangente, calc.pi / 2, 3.05, trazo: discontinua)
  traza(p, z => calc.sqrt(calc.max(0, 16 - z * z)), 0, 4, trazo: borde, n: 300)
  for z in (1.2524, 2.4746, 3.5953) { punto(en(p, z, calc.sqrt(16 - z * z))) }
  rotulo(en(p, 1.1, 2.1), text(acento, $z tan z$), ancla: "east", sep: 0.15)
  rotulo(en(p, 2.05, 1.05), text(calido, $-z cot z$), ancla: "west", sep: 0.15)
  rotulo(en(p, 0.05, 3.98), $sqrt(z_0^2 - z^2)$, ancla: "south-west")
})
