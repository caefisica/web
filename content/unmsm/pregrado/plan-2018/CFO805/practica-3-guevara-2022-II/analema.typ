#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Equation of time in minutes and declination of the Sun in degrees, on the
  // 1st and the 15th of each month.
  let datos = (
    (-3.6, -23), (-9.4, -21.1), (-13.6, -17), (-14.1, -12.6), (-12.3, -7.5), (-8.9, -2), (-3.9, 4.6), (-0.1, 9.9),
    (2.9, 15.2), (3.6, 18.9), (2.1, 22.1), (-0.5, 23.3), (-3.9, 23.1), (-6, 21.5), (-6.4, 17.9), (-4.5, 14),
    (0, 8.2), (4.8, 2.9), (10.3, -3.3), (14.2, -8.6), (16.4, -14.5), (15.4, -18.5), (11, -21.8), (4.9, -23.3),
  )
  let meses = (
    ([ene], "north"), ([feb], "east"), ([mar], "east"), ([abr], "south-east"), ([may], "west"), ([jun], "south-west"),
    ([jul], "south"), ([ago], "east"), ([sep], "west"), ([oct], "west"), ([nov], "west"), ([dic], "north-west"),
  )
  let p = plano((-20, 20), (-27, 27), ancho: 7, alto: 8)
  marco(p, xs: (-20, -10, 10, 20), ys: (-20, -10, 10, 20), nombres: (none, [declinación del Sol (°)]))
  rotulo(suma(en(p, 0, -27), (0, -0.4)), [ecuación del tiempo (min)], ancla: "north")
  line(..datos.map(q => en(p, ..q)), close: true, stroke: objeto)
  for (i, q) in datos.enumerate() {
    punto(en(p, ..q), radio: 0.06, color: acento)
    if calc.even(i) {
      let (mes, ancla) = meses.at(calc.quo(i, 2))
      rotulo(en(p, ..q), text(size: 0.85em)[1 #mes], ancla: ancla, sep: 0.15)
    }
  }
})
