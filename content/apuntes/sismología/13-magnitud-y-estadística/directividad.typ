#import "/assets/typst/figura.typ": *
#show: figura

// Trapezoids of equal area: rupture time from equation (3), 4 s for each point.
#lienzo({
  import cetz.draw: *
  let p = plano((0, 70), (0, 0.1), ancho: 8.5, alto: 4)
  marco(p, xs: (0, 20, 40, 60), ys: (), nombres: ([s], $dot(M)$))
  let subida = 4
  for (coseno, trazo, color, nombre, x) in ((1, objeto, acento, [adelante], 12), (0, segundo, calido, [a un lado], 29), (-1, borde, tinta, [atrás], 56)) {
    let dura = 100 * (1 / 2.8 - coseno / 4)
    let alto = 1 / dura
    line(en(p, 0, 0), en(p, subida, alto), en(p, dura, alto), en(p, dura + subida, 0), stroke: trazo)
    rotulo(en(p, x, alto), text(fill: color, nombre), ancla: "south-west", sep: 0.08)
  }
})
