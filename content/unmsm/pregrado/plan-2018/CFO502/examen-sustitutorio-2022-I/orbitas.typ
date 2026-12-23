#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-0.85, 1.6), (-0.25, 0.25), ancho: 9.8, alto: 2)
  marco(p, xs: (-0.5, 0, 0.5, 1, 1.5), ys: (-0.2, 0, 0.2), nombres: ($x thick (10^11 "m")$, $y thick (10^11 "m")$))
  // Both ellipses have a focus at the centre of mass and reach 1,5 and 0,75.
  let e = 0.986
  let elipse(s) = puntos(t => {
    let a = 1.5 / (1 + e)
    en(p, s * a * (e + calc.cos(t)), s * a * calc.sqrt(1 - e * e) * calc.sin(t))
  }, 0deg, 360deg, n: 180)
  line(..elipse(1), stroke: objeto)
  line(..elipse(-0.5), stroke: segundo)
  punto(en(p, 0, 0), radio: 0.07)
  rotulo(en(p, 0.75, 0.126), text(acento, $m_1$), ancla: "south", sep: 0.06)
  rotulo(en(p, -0.375, 0.063), text(calido, $m_2$), ancla: "south", sep: 0.06)
})
