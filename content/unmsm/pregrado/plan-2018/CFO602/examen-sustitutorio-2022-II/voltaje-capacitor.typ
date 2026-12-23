#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 20), (-14, 14), ancho: 9, alto: 4.4)
  marco(p, xs: (0, 5, 10, 15, 20), ys: (-12, -6, 0, 6, 12), nombres: ($t thick ("ms")$, $"voltaje" thick ("V")$))
  line(..((0, 12), (10, 12), (10, -12), (20, -12)).map(q => en(p, ..q)), stroke: guia)
  traza(p, t => if t < 10 { 6 - 12 * calc.exp(-t / 0.2) } else { -6 + 12 * calc.exp(-(t - 10) / 0.2) }, 0, 20, n: 800)
  rotulo(en(p, 5, 6), $v_C$, ancla: "north")
  rotulo(en(p, 5, 12), [fuente], ancla: "north", sep: 0.08)
})
