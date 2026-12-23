#import "/assets/typst/figura.typ": *
#show: figura

// 100 km = 1 unit. The slab dips 60 degrees and is 120 km thick.
#lienzo({
  import cetz.draw: *
  let y(z) = -(z - 300) / 100
  let borde-izq(z) = 2.6 + (z - 300) / 100 / calc.tan(60deg)
  let ancho = 1.2 / calc.sin(60deg)
  let (arriba, abajo) = (300, 780)
  line(
    (borde-izq(arriba), y(arriba)), (borde-izq(arriba) + ancho, y(arriba)),
    (borde-izq(abajo) + ancho, y(abajo)), (borde-izq(abajo), y(abajo)),
    close: true, fill: relleno, stroke: none,
  )
  let limite(z, corrido, color) = {
    let (a, b) = (borde-izq(z), borde-izq(z) + ancho)
    line((0, y(z)), (a, y(z)), stroke: color + 1.2pt)
    line((b, y(z)), (8, y(z)), stroke: color + 1.2pt)
    line((a, y(z)), (b, y(z)), stroke: guia)
    let n = z + corrido
    line((borde-izq(n), y(n)), (borde-izq(n) + ancho, y(n)), stroke: color + 1.2pt)
    rotulo((0, y(z)), [#z km], ancla: "east")
  }
  limite(410, -43, acento)
  limite(660, 25, calido)
  rotulo((borde-izq(780) + ancho / 2, y(780)), [placa fría], ancla: "north")
  rotulo((8, y(535)), [zona de transición], ancla: "east")
})
