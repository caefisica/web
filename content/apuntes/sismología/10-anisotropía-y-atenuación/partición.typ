#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (fi, dt) = (30deg, 1)
  let s(t) = calc.exp(-calc.pow((t - 8) / 2, 2)) * calc.cos((t - 8) * 45deg)
  let R(t) = s(t) * calc.pow(calc.cos(fi), 2) + s(t - dt) * calc.pow(calc.sin(fi), 2)
  let T(t) = (s(t) - s(t - dt)) / 2 * calc.sin(2 * fi)
  let fila(y, f, trazo, nombre) = {
    line((0, y), (8, y), stroke: guia)
    line(..puntos(t => (t / 2.5, y + 1.3 * f(t)), 0, 20, n: 200), stroke: trazo)
    rotulo((0, y), nombre, ancla: "east")
  }
  fila(2, R, objeto, [radial])
  fila(0, T, segundo, [transversal])
  line((0, -0.9), (8.2, -0.9), stroke: eje, mark: (end: ">", fill: tinta))
  for t in (0, 5, 10, 15, 20) {
    line((t / 2.5, -0.9), (t / 2.5, -1), stroke: borde)
    rotulo((t / 2.5, -1), [#t], ancla: "north")
  }
  rotulo((8.2, -0.9), $t$ + [ (s)], ancla: "west")
})
