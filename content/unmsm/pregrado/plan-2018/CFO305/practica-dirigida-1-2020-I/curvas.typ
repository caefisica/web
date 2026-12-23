#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Every curve sits in a box 3 wide, 3 deep and 2.4 high, whatever its ranges.
  let dibujo(origen, titulo, x, y, z, xs, ys, zs, ..curvas) = {
    let vista = camara(-58deg, 24deg)
    let q(a, b, c) = {
      let u(v, r, l) = ((v - r.at(0)) / (r.at(1) - r.at(0)) - 0.5) * l
      suma(origen, vista((u(a, x, 3), u(b, y, 3), u(c, z, 2.4))))
    }
    let fina = tenue.transparentize(65%) + 0.5pt
    let ((x0, x1), (y0, y1), (z0, z1)) = (x, y, z)
    for v in (x0, ..xs, x1) { line(q(v, y0, z0), q(v, y1, z0), q(v, y1, z1), stroke: fina) }
    for v in (y0, ..ys, y1) { line(q(x1, v, z0), q(x0, v, z0), q(x0, v, z1), stroke: fina) }
    for v in (z0, ..zs, z1) { line(q(x0, y0, v), q(x0, y1, v), q(x1, y1, v), stroke: fina) }
    line(q(x0, y0, z0), q(x1, y0, z0), q(x1, y1, z0), q(x1, y1, z1), stroke: eje)
    let chico(p, n, ancla) = rotulo(p, text(size: 0.8em, numero(n)), ancla: ancla, sep: 0.1)
    for v in xs { chico(q(v, y0, z0), v, "north-east") }
    for v in ys { chico(q(x1, v, z0), v, "north-west") }
    for v in zs { chico(q(x1, y1, v), v, "west") }
    rotulo(suma(q((x0 + x1) / 2, y0, z0), (-0.55, -0.6)), $x$)
    rotulo(suma(q(x1, (y0 + y1) / 2, z0), (0.6, -0.35)), $y$)
    rotulo(suma(q(x1, y1, (z0 + z1) / 2), (0.75, 0)), $z$)
    for (f, a, b) in curvas.pos() { line(..puntos(t => q(..f(t)), a, b), stroke: objeto) }
    rotulo(suma(origen, (0, 2.45)), titulo)
  }
  let uno = (-1, 0, 1)
  dibujo((0, 0), [a) $z = x^2 + y^2$, $y = x$], (-1.6, 1.6), (-1.6, 1.6), (0, 5), uno, uno, (0, 2, 4), (t => (t, t, 2 * t * t), -1.5, 1.5))
  let rama(s) = z => (s * calc.sqrt((1 + z * z) / 5), 2 * s * calc.sqrt((1 + z * z) / 5), z)
  dibujo((6.6, 0), [b) $x^2 + y^2 - z^2 = 1$, $y = 2x$], (-1.6, 1.6), (-3.2, 3.2), (-3.3, 3.3), uno, (-2, 0, 2), (-2, 0, 2), (rama(1), -3.2, 3.2), (rama(-1), -3.2, 3.2))
  dibujo((0, -6), [c) $x^2 + y^2 = 9$, $z = 9 - x^2$], (-3.3, 3.3), (-3.3, 3.3), (0, 9.5), (-2, 0, 2), (-2, 0, 2), (0, 3, 6, 9), (t => (3 * calc.cos(t), 3 * calc.sin(t), 9 * calc.pow(calc.sin(t), 2)), 0deg, 360deg))
  dibujo((6.6, -6), [d) $z = x^2 + y^2$, $z = 1$], (-1.3, 1.3), (-1.3, 1.3), (0, 2), uno, uno, (0, 1, 2), (t => (calc.cos(t), calc.sin(t), 1), 0deg, 360deg))
  dibujo((0, -12), [e) $x + y + z = 1$, $y = x$], (-1.6, 1.6), (-1.6, 1.6), (-2.2, 4.2), uno, uno, (-2, 0, 2, 4), (t => (t, t, 1 - 2 * t), -1.5, 1.5))
  dibujo((6.6, -12), [f) $3x - 2y + z = 6$, $x = 1$], (0, 2), (-1.6, 1.6), (0, 6.2), (0, 1, 2), uno, (0, 2, 4, 6), (t => (1, t, 3 + 2 * t), -1.5, 1.5))
})
