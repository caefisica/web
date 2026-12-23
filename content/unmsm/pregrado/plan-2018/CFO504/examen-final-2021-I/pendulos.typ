#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let pendulo(x, giro, nombre) = {
    let q = polar(2.5, giro - 90deg, desde: (x, 0))
    line((x, 0), (x, -1.9), stroke: guia)
    line((x, 0), q, stroke: borde)
    angulo((x, 0), -90deg, giro - 90deg, radio: 1.4, nombre: nombre, sep: 0.33)
    rotulo((x, -0.9), $L$, ancla: "east")
  }
  let bola(q) = { circle(q, radius: 0.22, fill: fondo, stroke: borde); content(q, text(size: 0.85em, $m$)) }
  apoyo((-0.6, 0), (4, 0))
  let q = polar(2.5, -72deg)
  pendulo(0, 18deg, $theta_1$)
  let r = polar(2.5, -61.4deg, desde: (2.7, 0))
  pendulo(2.7, 28.6deg, $theta_2$)
  resorte(q, r, vueltas: 8, radio: 0.15, cabo: 0.45)
  rotulo(entre(q, r, 0.5), $k$, ancla: "north", sep: 0.25)
  bola(q)
  bola(r)
})
