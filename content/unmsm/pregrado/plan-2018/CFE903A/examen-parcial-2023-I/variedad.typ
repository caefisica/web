#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let elipse((x, y), a, b) = puntos(t => (x + a * calc.cos(t), y + b * calc.sin(t)), 0deg, 360deg, n: 120)
  let dentro((x, y), (cx, cy), a, b) = calc.pow((x - cx) / a, 2) + calc.pow((y - cy) / b, 2) <= 1
  // The overlap of two ellipses of the same half axes: the points of each one inside the other.
  let comun(p, q, a, b) = {
    let ps = elipse(p, a, b).filter(r => dentro(r, q, a, b)) + elipse(q, a, b).filter(r => dentro(r, p, a, b))
    let medio = entre(p, q, 0.5)
    line(..ps.sorted(key: r => rumbo(medio, r).deg()), close: true, fill: tinta.transparentize(75%), stroke: none)
  }
  line(..suave(((0.5, 6), (1.6, 7.5), (4, 7.7), (6.2, 7.6), (8.6, 7.7), (9.5, 6.2), (8.4, 4.6), (5.8, 4.5), (3.4, 4.3), (1.3, 4.7)), cerrada: true), stroke: borde)
  content((8.6, 6.9), $M$)
  let (u1, u2) = ((4.1, 6), (6, 6))
  for (p, color) in ((u1, acento), (u2, calido)) { circle(p, radius: (1.5, 0.95), fill: color.transparentize(85%), stroke: color + 1.2pt) }
  comun(u1, u2, 1.5, 0.95)
  content((3.3, 6), text(acento, $U_1$))
  content((6.8, 6), text(calido, $U_2$))
  for (x, color, s) in ((0.6, acento, 1), (6.4, calido, -1)) {
    ejes((0, 3.4), (0, 2.8), nombres: ($bb(R)^n$, none), origen: (x, 0))
    let c = (x + 1.65, 1.4)
    circle(c, radius: (1.25, 0.95), fill: color.transparentize(85%), stroke: color + 1.2pt)
    comun(c, suma(c, (1.45 * s, 0)), 1.25, 0.95)
  }
  flecha((3.2, 4.9), (2.5, 2.5), nombre: text(acento, $phi_1$), en: 0.5, ancla: "east", color: acento, grosor: 1pt)
  flecha((6.9, 4.9), (7.7, 2.5), nombre: text(calido, $phi_2$), en: 0.5, ancla: "west", color: calido, grosor: 1pt)
  curva-flecha(puntos(t => (3.15 + 4 * t, 1.4 + 2.4 * t * (1 - t)), 0, 1), grosor: 1pt)
  rotulo((5.15, 2), $phi_2 compose phi_1^(-1)$, ancla: "south")
})
