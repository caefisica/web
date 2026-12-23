#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 1.3
  // Equal-area projection of a plane that strikes north and dips 45 degrees.
  let arco(lado) = puntos(s => {
    let (norte, este, abajo) = (calc.cos(s), lado * calc.sin(s) * calc.cos(45deg), calc.sin(s) * calc.sin(45deg))
    let f = r / calc.sqrt(1 + abajo)
    (f * este, f * norte)
  }, 0deg, 180deg, n: 60)
  let en-x(x, ps) = ps.map(p => (p.at(0) + x, p.at(1)))
  let color = acento.lighten(35%)
  let titulo(x, nombre) = rotulo((x, 1.45), nombre, ancla: "south")

  // Left-lateral on the north-south plane: compression in the NE and SW.
  titulo(0, [de rumbo])
  circle((0, 0), radius: r, stroke: borde, fill: fondo)
  for a in (0deg, 180deg) {
    line((0, 0), ..puntos(q => polar(r, q), a, a + 90deg, n: 40), close: true, fill: color, stroke: borde)
  }
  line((0, -3.6), (0, -2), stroke: objeto)
  flecha((0.35, -3.3), (0.35, -2.3), color: calido, grosor: 1.2pt)
  flecha((-0.35, -2.3), (-0.35, -3.3), color: calido, grosor: 1.2pt)

  let lente(x) = en-x(x, arco(1) + arco(-1).rev())
  titulo(4.5, [inversa])
  circle((4.5, 0), radius: r, stroke: borde, fill: fondo)
  line(..lente(4.5), close: true, fill: color, stroke: borde)
  titulo(9, [normal])
  circle((9, 0), radius: r, stroke: borde, fill: color)
  line(..lente(9), close: true, fill: fondo, stroke: borde)

  // Cross sections: the fault dips to the right and the right block is on top.
  for (x, s) in ((4.5, 1), (9, -1)) {
    let c = 0.25 * s
    line((x - 1.5, -2.1), (x - 0.7, -2.1), (x + 0.7, -3.5), (x - 1.5, -3.5), close: true, stroke: borde, fill: relleno)
    line((x - 0.7 - c, -2.1 + c), (x + 1.5 - c, -2.1 + c), (x + 1.5 - c, -3.5 + c), (x + 0.7 - c, -3.5 + c), close: true, stroke: borde, fill: relleno)
    let (a, b) = ((x + 0.6, -3.0), (x + 0.0, -2.4))
    if s == 1 { flecha(a, b, color: calido, grosor: 1.2pt) } else { flecha(b, a, color: calido, grosor: 1.2pt) }
  }
})
