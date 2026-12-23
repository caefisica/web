#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for (y, x, t) in ((3.4, 1.6, [inicio]), (0, 0, [después de $Delta t$])) {
    let borde-comun = if x > 0 { 4 } else { 0 }
    line((borde-comun, y - 0.3), (borde-comun, y + 1.7), stroke: guia)
    bloque((2, y + 0.25), 4, 0.5, nombre: [barra 1], color: tinta.transparentize(90%))
    bloque((x + 1.2, y + 1.05), 2.4, 0.5, nombre: [barra 2])
    flecha((x - 0.1, y + 1.05), (x - 1, y + 1.05), nombre: $v$, en: 0.5, ancla: "south", color: calido, grosor: 1.2pt)
    rotulo((-1.2, y + 1.9), t, ancla: "west", sep: 0)
  }
  cota((0, -0.3), (4, -0.3), $L$, ancla: "north")
})
