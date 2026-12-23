#import "/assets/typst/figura.typ": *
#show: figura

// Z2 = 3 Z1 and v2 = v1 / 3, so R = -1/2, T = 1/2 and the pulse shrinks to a third.
#lienzo({
  import cetz.draw: *
  let pulso(x, c, ancho) = calc.exp(-calc.pow((x - c) / ancho, 2))
  let foto(y, f, nombre) = {
    line(..puntos(x => (x, y + f(x)), -4.4, 0, n: 160), stroke: objeto)
    line(..puntos(x => (x, y + f(x)), 0, 4.4, n: 160), stroke: (paint: calido, thickness: 2.6pt))
    rotulo((-4.5, y), nombre, ancla: "east")
  }
  line((0, -0.9), (0, 3.6), stroke: guia)
  foto(2.2, x => 1.1 * pulso(x, -2.4, 0.6), [antes])
  foto(0, x => if x < 0 { -0.55 * pulso(x, -2.7, 0.6) } else { 0.55 * pulso(x, 0.9, 0.2) }, [después])
  flecha((-1.7, 2.8), (-0.8, 2.8))
  flecha((-3.5, -0.45), (-4.2, -0.45))
  flecha((1.3, 0.4), (1.8, 0.4))
  rotulo((-3.6, 3.4), $Z_1$)
  rotulo((3.6, 3.4), $Z_2 = 3 Z_1$)
})
