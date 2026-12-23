#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let R = 1.7
  circle((0, 0), radius: R, fill: relleno, stroke: borde)
  anillo((0, 0), R, 0.36, trazo: eje, oculta: true)
  flecha((0, 0), (0, 2.8), nombre: $z$, ancla: "south")
  flecha((0, 0), polar(3.2, 36.4deg), nombre: $r$, ancla: "south-west", sep: 0.05)
  angulo((0, 0), 36.4deg, 90deg, radio: 0.9, nombre: $theta$)
  flecha((0, 0), polar(R, 231deg), nombre: $a$, en: 0.6, ancla: "north-west", sep: 0.06)
  for (y, v) in ((1.1, $+V$), (-1.1, $-V$)) { flecha((-2.5, y), (-1.36, y * 0.93), nombre: v, en: 0, ancla: "east") }
})
