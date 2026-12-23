#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1), (0, 1.05), ancho: 7.5, alto: 4)
  marco(p, xs: (0, 0.2, 0.4, 0.6, 0.8, 1), ys: (0, 0.5, 1), nombres: ($f$ + [ (Hz)], $A\/A_0$))
  traza(p, f => calc.exp(-calc.pi * f), 0, 1, n: 80)
  traza(p, f => calc.exp(-4 * calc.pi * f), 0, 1, n: 120, trazo: segundo)
  rotulo(en(p, 0.35, 0.36), text(fill: acento, [P, $t^* = 1$ s]), ancla: "south-west")
  rotulo(en(p, 0.19, 0.08), text(fill: calido, [S, $t^* = 4$ s]), ancla: "south-west", sep: 0.05)
})
