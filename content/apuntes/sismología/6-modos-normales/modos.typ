#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 1.3
  let base(x, nombre) = {
    circle((x, 0), radius: r, stroke: guia)
    rotulo((x, -1.95), nombre, ancla: "north")
  }
  // 0S0
  base(0, $attach(S, bl: 0, br: 0)$)
  circle((0, 0), radius: 1.6, stroke: objeto)
  circle((0, 0), radius: 1.0, stroke: segundo)
  // 0S2, both extremes
  base(4.5, $attach(S, bl: 0, br: 2)$)
  circle((4.5, 0), radius: (1.1, 1.7), stroke: objeto)
  circle((4.5, 0), radius: (1.5, 0.95), stroke: segundo)
  // 0T2
  base(9, $attach(T, bl: 0, br: 2)$)
  circle((9, 0), radius: r, stroke: borde)
  anillo((9, 0), r, 0.3, oculta: true)
  curva-flecha(puntos(a => (9 + 0.95 * calc.cos(a), 0.75 + 0.22 * calc.sin(a)), 200deg, 340deg, n: 40), color: acento, grosor: 1.4pt)
  curva-flecha(puntos(a => (9 + 0.95 * calc.cos(a), -0.65 + 0.22 * calc.sin(a)), 340deg, 200deg, n: 40), color: calido, grosor: 1.4pt)
})
