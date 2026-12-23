#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let paneles = (($M_1 != M_2$, 1, 2), ($M_1 = M_2$, 1.5, 1.5))
  for (i, (titulo, m1, m2)) in paneles.enumerate() {
    let p = plano((-1, 1), (0, 2.1), ancho: 5, alto: 3.8, origen: (6.6 * i, 0))
    let s = 1 / m1 + 1 / m2
    let raiz(k) = calc.sqrt(calc.max(0, s * s - 4 * calc.pow(calc.sin(calc.pi * k / 2), 2) / (m1 * m2)))
    marco(p, xs: ((-1, $-pi \/ a$), (0, $0$), (1, $pi \/ a$)), nombres: ($k$, $omega$), rejilla: false)
    for x in (-1, 1) { line(en(p, x, 0), en(p, x, 2), stroke: guia) }
    traza(p, k => calc.sqrt(s + raiz(k)), -1, 1, trazo: segundo)
    traza(p, k => calc.sqrt(calc.max(0, s - raiz(k))), -1, 1, n: 240)
    if i == 0 {
      rotulo(en(p, 0.08, 1.62), text(calido)[óptica], ancla: "north-west", sep: 0.1)
      rotulo(en(p, 0.3, 0.32), text(acento)[acústica], ancla: "north-west", sep: 0.1)
    }
    content(suma(en(p, 0, 0), (0, -1)), titulo)
  }
})
