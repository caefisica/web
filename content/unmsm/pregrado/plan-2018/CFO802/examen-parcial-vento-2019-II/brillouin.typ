#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let u = 1.3
  ejes((-3.2, 3.3), (-3.2, 3.3), nombres: ($k_x$, $k_y$))
  rect((-u / 2, -u / 2), (u / 2, u / 2), fill: relleno, stroke: borde)
  for i in range(-2, 3) { for j in range(-2, 3) { punto((u * i, u * j), color: acento) } }
  flecha((0, 0), (u, 0), nombre: $arrow(b)_1$, ancla: "south-west", color: calido, grosor: 1.4pt, sep: 0.05)
  flecha((0, 0), (0, u), nombre: $arrow(b)_2$, ancla: "south-west", color: calido, grosor: 1.4pt, sep: 0.05)
  cota((-u / 2, -0.85), (u / 2, -0.85), none)
  rotulo((0.1, -0.85), $pi \/ a$, ancla: "north-west", sep: 0.08)
})
