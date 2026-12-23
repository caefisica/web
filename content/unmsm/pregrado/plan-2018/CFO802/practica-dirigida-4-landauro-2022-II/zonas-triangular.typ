#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Each zone covers the middle of the one drawn before it.
  let zona(ps, color) = {
    line(..ps, close: true, fill: fondo, stroke: none)
    line(..ps, close: true, fill: color, stroke: eje)
  }
  let r = 2.6
  let vertices(n, desde, radio) = range(n).map(k => polar(radio, desde + 360deg / n * k))
  zona(vertices(6, 0deg, r), tenue.transparentize(75%))
  for desde in (0deg, 60deg) {
    line(..vertices(3, desde, r), close: true, fill: fondo, stroke: none)
  }
  for desde in (0deg, 60deg) {
    for k in range(3) {
      let t = desde + 120deg * k
      let lado = r / calc.sqrt(3)
      line(polar(r, t), polar(lado, t + 30deg), polar(lado, t - 30deg), close: true, fill: calido.transparentize(65%), stroke: eje)
    }
  }
  zona(vertices(6, 30deg, r / calc.sqrt(3)), acento.transparentize(60%))
  for desde in (0deg, 60deg) { line(..vertices(3, desde, r), close: true, stroke: eje) }
  for q in vertices(6, 0deg, r) + ((0, 0),) { punto(q) }
  content((0.45, 0))[1]
  content((1.65, 0))[2]
  content((1.55, 1.0))[3]
})
