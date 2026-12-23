#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, c) = (1.5, 0.2)
  let q(t) = oblicua((r * calc.cos(t), r * calc.sin(t), c * t / 1rad))
  let t = 360deg + 70deg
  let (z, m) = (c * t / 1rad, q(t))
  let pie = oblicua((r * calc.cos(t), r * calc.sin(t), 0))
  ejes3(oblicua, (3, 2.8, 4), anclas: ("north-east", "west", "south"))
  line(..puntos(q, 0deg, 850deg, n: 240), stroke: objeto)
  line((0, z), m, pie, (0, 0), stroke: guia)
  rotulo(entre((0, z), m, 0.5), $r$, ancla: "south")
  rotulo((0, z), $z$, ancla: "east")
  line(..puntos(t => oblicua((1.1 * calc.cos(t), 1.1 * calc.sin(t), 0)), 0deg, 70deg), stroke: eje)
  content(oblicua((0.5, 0.38, 0)), $phi$)
  masa(m, nombre: $m$, radio: 0.14)
})
