#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let tiempo(origen, titulo, f) = {
    let p = plano((10, 35), (-1.4, 1.4), ancho: 6.4, alto: 3.4, origen: origen)
    marco(p, xs: (10, 15, 20, 25, 30, 35), ys: (-1, -0.5, 0, 0.5, 1), nombres: ($t thick "(s)"$, none))
    traza(p, f, 10, 35, n: 700)
    rotulo(suma(origen, (3.2, 3.6)), titulo, ancla: "south")
  }
  let (lenta, rapida) = (t => calc.sin(t), t => 0.25 * calc.sin(10 * t))
  tiempo((0, 5.8), [Señal original], t => lenta(t) + rapida(t))
  let p = plano((0, 2.2), (0, 0.6), ancho: 6.4, alto: 3.4, origen: (9.2, 5.8))
  marco(p, xs: (0, 0.5, 1, 1.5, 2), ys: (0, 0.1, 0.2, 0.3, 0.4, 0.5), nombres: ($f thick "(Hz)"$, none))
  line(en(p, 0.5, 0), en(p, 0.5, 0.4), stroke: guia)
  rotulo(en(p, 0.5, 0.3), [corte], ancla: "west")
  for (f, a) in ((0.159, 0.5), (1.59, 0.031)) { line(en(p, f - 0.016, 0), en(p, f, a), en(p, f + 0.016, 0), stroke: objeto) }
  rotulo(en(p, 0.159, 0.45), [0,159 Hz], ancla: "west", sep: 0.08)
  rotulo(en(p, 1.59, 0.031), [1,59 Hz], ancla: "south")
  rotulo((12.4, 9.4), [Espectro de potencias], ancla: "south")
  tiempo((0, 0), [Pasabajo, corte en 0,5 Hz], lenta)
  tiempo((9.2, 0), [Pasaalto, corte en 0,5 Hz], rapida)
})
