#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-60, 60), (-80, 140), ancho: 8, alto: 5)
  marco(p, xs: range(-60, 61, step: 20), ys: range(-80, 121, step: 40), nombres: ($T_C "(°C)"$, $T_F "(°F)"$))
  traza(p, t => t, -60, 60, trazo: tinta + 1pt)
  traza(p, t => 9 / 5 * t + 32, -60, 60)
  punto(en(p, -40, -40), nombre: $(-40; -40)$, ancla: "north-west", color: calido, sep: 0)
  rotulo(en(p, 0, 100), text(fill: acento, $T_F = 9 / 5 T_C + 32$), ancla: "east", sep: 0.2)
  rotulo(en(p, 40, 38), $T_F = T_C$, ancla: "north-west", sep: 0.05)
})
