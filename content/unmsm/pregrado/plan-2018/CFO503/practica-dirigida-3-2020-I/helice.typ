#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, e, h, paso) = (1.4, 0.36, 4.8, 1)
  let q(t) = (r * calc.cos(t), 0.55 + e * calc.sin(t) + paso * (t - 180deg) / 360deg)
  anillo((0, 0), r, e, oculta: true)
  line((-r, 0), (-r, h), stroke: borde)
  line((r, 0), (r, h), stroke: borde)
  anillo((0, h), r, e)
  for i in range(4) {
    let t = 360deg * i
    line(..puntos(q, t + 180deg, t + 360deg), stroke: segundo)
    line(..puntos(q, t + 360deg, t + 540deg), stroke: guia + (paint: calido))
  }
})
