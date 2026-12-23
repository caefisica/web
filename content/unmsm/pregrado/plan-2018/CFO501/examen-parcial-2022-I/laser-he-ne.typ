#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Energies are in electronvolts; the levels of one group are spread to tell them apart.
  let e(v) = 2.2 * (v - 16.4)
  let chico(cuerpo) = text(size: 0.85em, cuerpo)
  line((0, 0), (0, e(21.1)), stroke: eje)
  for v in (17.4, 18.6, 19.8, 21.1) {
    line((0, e(v)), (0.12, e(v)), stroke: eje)
    rotulo((0, e(v)), numero(v), ancla: "east")
  }
  content((-1.25, e(18.8)), angle: 90deg)[energía (eV)]
  for (x, n) in ((1.3, [He]), (4.4, [Ne])) { content((x, e(21.75)), n, frame: "rect", padding: 0.1, stroke: borde) }
  for (x, v, n) in ((1.46, 20.61, $2^1 S$), (1, 19.8, $2^3 S$)) {
    line((0.75, e(v)), (1.8, e(v)), stroke: borde)
    rotulo((0.75, e(v)), chico(n), ancla: "south-west", sep: 0.05)
    flecha((x, 0), (x, e(v)))
  }
  let grupo(x, niveles, nombre, sep: 1.65) = {
    for (v, n) in niveles {
      line((x, e(v)), (x + 1.2, e(v)), stroke: borde)
      if n != none { rotulo((x + 1.2, e(v)), chico(n), ancla: "west", sep: 0.06) }
    }
    let alturas = niveles.map(n => n.at(0))
    rotulo((x + sep, e(alturas.sum() / alturas.len())), nombre, ancla: "west")
  }
  grupo(3.2, ((20.7, [2]), (20.62, none), (20.54, none), (20.46, [5])), $3 s$)
  grupo(5, ((20.36, [1]), (20.2, [4]), (20.02, [10])), $3 p$)
  grupo(3.2, ((19.82, [2]), (19.74, none), (19.66, none), (19.58, [5])), $2 s$, sep: 1.9)
  grupo(5.2, ((19, [1]), (18.8, [4]), (18.6, [10])), $2 p$)
  grupo(3.2, ((17, [2]), (16.9, none), (16.8, none), (16.7, [5])), $1 s$)
  for v in (20.63, 19.8) { flecha((1.95, e(v)), (3.1, e(v)), grosor: 1.6pt) }
  flecha((3.7, e(20.7)), (5.4, e(20.2)))
  flecha((5.3, e(20.2)), (3.9, e(19.82)))
  flecha((3.8, e(19.82)), (5.6, e(18.8)))
  flecha((3.7, e(20.7)), (6, e(18.8)), color: calido, grosor: 1.4pt)
  for (x, v) in ((3.6, 17), (3.85, 16.9), (4.1, 16.8)) { flecha((5.7, e(18.8)), (x, e(v))) }
  for (x, v, n) in ((1.85, 18.75, 1), (2.5, 21.15, 2), (6.4, 19.75, 3), (3.9, 17.75, 4)) {
    circle((x, e(v)), radius: 0.22, fill: fondo, stroke: eje)
    content((x, e(v)), chico[#n])
  }
  rotulo((1.6, e(18.2)), chico[energía\ de bombeo], ancla: "west")
  rotulo((2.62, e(20.21)), chico[transferencia\ por colisión], ancla: "center", sep: 0)
  rotulo((4.2, e(19.2)), chico[línea posible\ 1,1523 µm], ancla: "east")
  rotulo((6.2, e(19.4)), chico(text(calido)[línea láser común del He-Ne\ 0,6328 µm]), ancla: "west")
  rotulo((5.9, e(20.85)), chico[nivel láser superior\ de la línea de 0,6328 µm], ancla: "west", sep: 0.1)
  flecha((5.9, e(20.85)), (5.3, e(20.66)))
  rotulo((7.9, e(18.8)), chico[nivel láser inferior\ de la línea de 0,6328 µm], ancla: "west", sep: 0.1)
  flecha((7.9, e(18.8)), (7.45, e(18.8)))
  rotulo((5.2, e(17.7)), chico[decaimiento espontáneo], ancla: "west")
})
