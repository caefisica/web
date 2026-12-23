#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let v = ((0, 0), (3.4, 0), (1.5, 2.6))
  line(..v, close: true, fill: relleno, stroke: objeto)
  for i in range(3) {
    for p in (v.at(i), entre(v.at(i), v.at(calc.rem(i + 1, 3)), 0.5)) { flecha(p, suma(p, (0.28, 0.68)), color: calido, grosor: 1.2pt) }
  }
  content((1.7, 4.3))[plano: el vector vuelve igual]
  let e = esfera(0deg, 22deg, radio: 2, centro: (8, 1))
  contorno(e, color: relleno)
  curva-esfera(e, t => direccion(t, 0deg), 0deg, 360deg, trazo: (paint: tenue, thickness: 0.7pt))
  for l in (-45deg, 45deg) { curva-esfera(e, t => direccion(l, t), 0deg, 90deg, trazo: objeto) }
  curva-esfera(e, t => direccion(t, 0deg), -45deg, 45deg, trazo: objeto)
  // The unit vector that points south along the meridian of `l`, at the latitude `b`.
  let sur(l, b) = (calc.sin(b) * calc.cos(l), calc.sin(b) * calc.sin(l), -calc.cos(b))
  let vector(l, b, color) = {
    let q = direccion(l, b)
    flecha(sitio(e, q), sitio(e, q.zip(sur(l, b)).map(((a, d)) => a + 0.36 * d)), color: color, grosor: 1.2pt)
  }
  for (l, b) in ((-45deg, 90deg), (-45deg, 45deg), (-45deg, 0deg), (0deg, 0deg), (45deg, 0deg), (45deg, 45deg)) { vector(l, b, calido) }
  vector(45deg, 90deg, tinta)
  let polo = sitio(e, (0, 0, 1))
  rotulo(polo, [polo], ancla: "south", sep: 0.25)
  rotulo(suma(polo, (-0.5, 0)), text(calido)[inicial], ancla: "south-east", sep: 0.25)
  rotulo(suma(polo, (0.5, 0)), [final], ancla: "south-west", sep: 0.25)
  content((8, 4.3))[esfera: el vector vuelve girado $90 degree$]
})
