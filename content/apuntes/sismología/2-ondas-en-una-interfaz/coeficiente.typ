#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 90), (0, 1.1), ancho: 8, alto: 4.2)
  marco(p, xs: (0, 30, 60, 90).map(a => (a, $#a°$)), ys: (0, 0.5, 1), nombres: ($j_1$, $|R|$))
  let r(a) = {
    let s = calc.sin(a * 1deg) * 4.6 / 3.9
    if s >= 1 { return 1 }
    let (x, y) = (2.8 * 3.9 * calc.cos(a * 1deg), 3.3 * 4.6 * calc.sqrt(1 - s * s))
    calc.abs((x - y) / (x + y))
  }
  let jc = 57.976
  traza(p, r, 0, 54, n: 200)
  // The curve rises vertically at the critical angle.
  traza(p, r, 54, jc, n: 400)
  traza(p, r, jc, 90, n: 2)
  line(en(p, jc, 0), en(p, jc, 1), stroke: guia)
  rotulo(en(p, jc, 0.35), $j_c$, ancla: "west")
})
