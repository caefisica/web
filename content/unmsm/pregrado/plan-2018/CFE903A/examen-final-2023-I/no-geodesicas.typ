#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let centro = direccion(28.6deg, 55deg)
  let u = (0.479, -0.878, 0)
  let w = (
    centro.at(1) * u.at(2) - centro.at(2) * u.at(1),
    centro.at(2) * u.at(0) - centro.at(0) * u.at(2),
    centro.at(0) * u.at(1) - centro.at(1) * u.at(0),
  )
  let menor(t) = range(3).map(i => calc.cos(40deg) * centro.at(i) + calc.sin(40deg) * (calc.cos(t) * u.at(i) + calc.sin(t) * w.at(i)))
  // The latitude of a loxodrome is the gudermannian of a multiple of the longitude.
  let loxodroma(t) = direccion(t, 90deg - 2 * calc.atan(calc.exp(-0.28 * t.rad())))
  let casos = (
    ([paralelo], t => direccion(t, 40deg), 0deg, 360deg),
    ([círculo menor inclinado], menor, 0deg, 360deg),
    ([loxodroma], loxodroma, -515deg, 515deg),
    ([curva ondulada], t => direccion(t, 16deg * calc.sin(5 * t)), 0deg, 360deg),
  )
  for (i, (nombre, f, a, b)) in casos.enumerate() {
    let e = esfera(0deg, 22deg, radio: 1.6, centro: (4.1 * i, 0))
    contorno(e, color: relleno)
    curva-esfera(e, t => direccion(t, 0deg), 0deg, 360deg, trazo: (paint: tenue, thickness: 0.7pt))
    curva-esfera(e, f, a, b, trazo: segundo, n: 400)
    content((4.1 * i, 2.05), nombre)
  }
})
