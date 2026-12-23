#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 31.4), (-60, 85), ancho: 9.4, alto: 4.6)
  marco(p, xs: (0, 5, 10, 15, 20, 25, 30), ys: (-50, -25, 0, 25, 50, 75), nombres: ($t thick ("s")$, $theta thick ("grados")$))
  let curva(amortiguamiento) = {
    let (h, x, v) = (0.05, 80 * calc.pi / 180, 0)
    let ps = ((0, 80),)
    let a(x, v) = -amortiguamiento * v - calc.sin(x)
    for i in range(628) {
      let (xm, vm) = (x + h / 2 * v, v + h / 2 * a(x, v))
      x += h * vm
      v += h * a(xm, vm)
      ps.push((h * (i + 1), x * 180 / calc.pi))
    }
    ps
  }
  line(..curva(0.2).map(q => en(p, ..q)), stroke: objeto)
  line(..curva(0.4).map(q => en(p, ..q)), stroke: segundo)
  rotulo(en(p, 20, 62), text(acento, $Q = 0","2$), ancla: "west")
  rotulo(en(p, 20, 40), text(calido, $Q = 0","4$), ancla: "west")
})
