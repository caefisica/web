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
  apoyo((-0.6, 0), (6, 0))
  apoyo((6, 0), (6, -3.2))
  let q = polar(2.5, -72deg)
  pendulo(0, 18deg, $theta_1$)
  let r = polar(2.5, -72deg, desde: (2.7, 0))
  pendulo(2.7, 18deg, $theta_2$)
  resorte(q, r, vueltas: 9, radio: 0.15, cabo: 0.45)
  resorte(r, (6, r.at(1)), vueltas: 4, radio: 0.15, cabo: 0.45)
  let m = (6, r.at(1))
  rotulo(entre(q, r, 0.5), $k$, ancla: "south", sep: 0.25)
  rotulo(entre(r, m, 0.5), $k'$, ancla: "south", sep: 0.25)
  rotulo(entre(q, r, 0.5), text(size: 0.85em)[resorte fuerte], ancla: "north", sep: 0.3)
  rotulo(entre(r, m, 0.5), text(size: 0.85em)[resorte débil], ancla: "north", sep: 0.3)
  bola(q)
  bola(r)
})
