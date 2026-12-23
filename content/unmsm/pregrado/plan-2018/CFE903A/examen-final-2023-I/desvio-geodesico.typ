#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let k = 0.42
  for (x, nombre, f) in ((0, [curvatura nula], y => 1), (4.2, [curvatura positiva], y => calc.cos(k * y)), (8.8, [curvatura negativa], y => calc.cosh(k * y))) {
    for s in (-1, 1) { curva-flecha(puntos(y => (x + s * f(y), 1.25 * y), 0, 3), color: acento, grosor: 1.4pt, escala: 0.9) }
    for (i, y) in (0, 1.35, 2.55).enumerate() {
      flecha((x - f(y), 1.25 * y), (x + f(y), 1.25 * y), color: calido, nombre: if i == 0 { $xi$ }, en: 0.5, ancla: "south")
    }
    content((x, 4.4), nombre)
  }
})
