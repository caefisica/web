#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-4, 4), (-4, 2), ancho: 9, alto: 5.4)
  // Energies in eV and lengths in angstroms.
  let (c, v0, a) = (3.80998, 41, 2)
  let fun(e, x) = {
    let (k, q) = (calc.sqrt(e / c), calc.sqrt((v0 - e) / c))
    let f(x) = calc.cos(k * (x + a)) + q / k * calc.sin(k * (x + a))
    let d(x) = -k * calc.sin(k * (x + a)) + q * calc.cos(k * (x + a))
    if x < -a { calc.exp(q * (x + a)) } else if x <= a { f(x) } else {
      let s = q * (x - a)
      (f(a) + d(a) / q) / 2 * calc.exp(s) + (f(a) - d(a) / q) / 2 * calc.exp(-s)
    }
  }
  rect(en(p, -2, -4), en(p, 2, 2), fill: relleno, stroke: none)
  marco(p, xs: (-4, -2, 0, 2, 4), ys: (-4, -2, 0, 2), nombres: ($x thick (upright(Å))$, $phi$))
  traza(p, x => fun(25, x), -4, 4)
  traza(p, x => fun(27.0988, x), -4, 4, trazo: segundo)
  rotulo(en(p, 2.95, -3), text(fill: acento)[$E = 25$ eV], ancla: "west", sep: 0.15)
  rotulo(en(p, 2.1, 0), text(fill: calido)[$E = 27","1$ eV], ancla: "south-west", sep: 0.1)
})
