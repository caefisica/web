#import "/assets/typst/figura.typ": *
#show: figura

// Circular faults with a stress drop of 3 MPa. The vertical axis is log10 A and
// the horizontal one is log10 f measured from its left end, 10^-3.5 Hz.
#lienzo({
  import cetz.draw: *
  let inicio = -3.5
  let p = plano((0, 4.5), (15, 23), ancho: 8.5, alto: 5.8)
  let potencia(k) = $10^#k$
  marco(p, xs: (-3, -2, -1, 0, 1).map(k => (k - inicio, potencia(k))), ys: (16, 18, 20, 22).map(k => (k, potencia(k))), nombres: ($f$ + [ (Hz)], $A$ + [ (N·m)]))
  for M in (5, 6, 7, 8, 9) {
    let m0 = 1.5 * M + 9.1
    let radio = calc.pow(7 / 16 * calc.pow(10, m0) / 3e6, 1 / 3)
    let tr = 2 * radio / 2450
    // Rupture time, slip time and the time to cross the width, in fixed ratios.
    let tiempos = (tr, tr / 5, tr / 10)
    // The envelope: each factor is 1 below its corner and 1/x above.
    let nivel(x) = {
      let w = 2 * calc.pi * calc.pow(10, x + inicio)
      m0 - tiempos.map(t => calc.max(0, calc.log(w * t / 2))).sum()
    }
    let fin = range(451).map(j => j * 0.01).rev().find(x => nivel(x) >= 15)
    traza(p, nivel, 0, fin, n: 200)
    rotulo(en(p, 0.05, m0), [#M], ancla: "south-west", sep: 0.08)
  }
  for (f, nombre) in ((0.05, $M_s$), (1, $m_b$)) {
    let x = calc.log(f) - inicio
    line(en(p, x, 15), en(p, x, 22.6), stroke: guia)
    rotulo(en(p, x, 22.6), text(fill: calido, nombre), ancla: "south")
  }
})
