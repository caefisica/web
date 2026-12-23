#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let R = 1.7
  let arcos = (
    (0deg, (paint: calido, thickness: 2pt), text(calido, $phi.alt = V$), "south-west"),
    (90deg, (paint: tenue, thickness: 2pt), $phi.alt = 0$, "south-east"),
    (180deg, (paint: acento, thickness: 2pt), text(acento, $phi.alt = -V$), "north-east"),
    (270deg, (paint: tenue, thickness: 2pt), $phi.alt = 0$, "north-west"),
  )
  flecha((-2.5, 0), (2.6, 0), nombre: $x$)
  flecha((0, -2.4), (0, 2.6), nombre: $y$, ancla: "south")
  for (a, trazo, nombre, ancla) in arcos {
    line(..puntos(g => polar(R, g), a + 2deg, a + 88deg), stroke: trazo)
    rotulo(polar(R, a + 45deg), nombre, ancla: ancla, sep: 0.08)
  }
  flecha((0, 0), polar(1.2, 50deg), nombre: $r$, en: 0.7, ancla: "south-east", sep: 0.05)
  angulo((0, 0), 0deg, 50deg, radio: 0.55, nombre: $theta$)
})
