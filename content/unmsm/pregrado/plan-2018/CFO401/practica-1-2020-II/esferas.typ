#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let q = (3, 4.2)
  let camino(fin, giro, nombre, ancla) = {
    let m = entre(q, fin, 0.5)
    let c = polar(giro * distancia(q, fin), rumbo(q, fin) + 90deg, desde: m)
    let b(t) = entre(entre(q, c, t), entre(c, fin, t), t)
    let ps = puntos(b, 0.1, 1, n: 30)
    line(..ps.slice(0, 23), stroke: (paint: acento, thickness: 1.1pt, dash: "dashed"))
    curva-flecha(ps.slice(22), color: acento, grosor: 1.1pt, escala: 0.8)
    rotulo(fin, nombre, ancla: ancla, sep: 0.08)
  }
  camino((1.6, 5.2), -0.15, [A], "south-east")
  camino((4, 5.6), -0.2, [B], "south-west")
  camino((5.2, 4.2), 0, [C], "west")
  camino((4.4, 2.9), 0.25, [D], "north-west")
  camino((3.35, 2.4), 0.1, [E], "north")
  punto(q, nombre: [$q_1$ (+)], ancla: "north-east", radio: 0.16, sep: 0)
  punto((0, 0), nombre: [$q_2$ (+)], ancla: "north", radio: 0.16)
  punto((6, 0), nombre: [$q_3$ (−)], ancla: "north", radio: 0.16)
})
