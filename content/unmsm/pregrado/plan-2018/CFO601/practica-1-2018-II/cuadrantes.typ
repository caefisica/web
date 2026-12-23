#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let R = 1.7
  let arcos = (
    (0deg, (paint: calido, thickness: 2pt), text(calido, $V$), "south-west"),
    (90deg, (paint: tenue, thickness: 2pt), $0$, "south-east"),
    (180deg, (paint: acento, thickness: 2pt), text(acento, $-V$), "north-east"),
    (270deg, (paint: tenue, thickness: 2pt), $0$, "north-west"),
  )
  flecha((-2.5, 0), (2.6, 0), nombre: $x$)
  flecha((0, -2.4), (0, 2.6), nombre: $y$, ancla: "south")
  for (a, trazo, nombre, ancla) in arcos {
    line(..puntos(g => polar(R, g), a + 2deg, a + 88deg), stroke: trazo)
    rotulo(polar(R, a + 45deg), nombre, ancla: ancla, sep: 0.08)
  }
})
