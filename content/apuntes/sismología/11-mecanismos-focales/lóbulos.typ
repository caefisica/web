#import "/assets/typst/figura.typ": *
#show: figura

// Radiation in the plane of the normal and the slip; the fault is horizontal.
#lienzo({
  import cetz.draw: *
  let dibujo(x, nombre, amplitud, trazo) = group({
    translate((x, 0))
    line((-2.4, 0), (2.4, 0), stroke: borde)
    line((0, -2.2), (0, 2.2), stroke: guia)
    line(..puntos(a => polar(2 * calc.abs(amplitud(a * 1deg)), a * 1deg), 0, 360, n: 240), stroke: trazo)
    flecha((-0.55, 0.16), (0.55, 0.16), color: tinta)
    flecha((0.55, -0.16), (-0.55, -0.16), color: tinta)
    rotulo((0, 2.3), nombre, ancla: "south", sep: 0.2)
  })
  dibujo(0, [onda P], a => calc.sin(2 * a), objeto)
  for (a, signo) in ((45deg, $+$), (135deg, $-$), (225deg, $+$), (315deg, $-$)) {
    rotulo(polar(1.35, a), signo, ancla: "center", sep: 0)
  }
  dibujo(6.4, [onda S], a => calc.cos(2 * a), segundo)
})
