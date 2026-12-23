#import "/assets/typst/figura.typ": *
#show: figura

// v = A - B r^2 in each shell, close to the P speeds of the mantle and the core.
#let (a, cmb) = (6371, 3480)
#let manto = (16.12, 2.001e-7)
#let nucleo = (10.61, 2.071e-7)
#let rapidez(m, r) = m.at(0) - m.at(1) * r * r
#let paso = 80
// Follows a ray from the surface. i is the angle with the outward radius.
#let rayo(salida) = {
  let (r, t, i, m) = (a, 0, 180deg - salida, manto)
  let ps = ()
  let d(r, i, m) = {
    let v = rapidez(m, r)
    (calc.cos(i), calc.sin(i) / r, calc.sin(i) * (-2 * m.at(1) * r / v - 1 / r))
  }
  for _ in range(400) {
    ps.push((r, t))
    let k = d(r, i, m)
    let q = d(r + k.at(0) * paso / 2, i + k.at(2) * paso / 2 * 1rad, m)
    let nuevo = r + q.at(0) * paso
    if nuevo >= a {
      let f = (a - r) / (nuevo - r)
      ps.push((a, t + q.at(1) * paso * f))
      break
    }
    let cruza = (r - cmb) * (nuevo - cmb) < 0
    t += q.at(1) * paso
    i += q.at(2) * paso * 1rad
    r = nuevo
    if cruza {
      let otro = if m == manto { nucleo } else { manto }
      let s = calc.sin(i) * rapidez(otro, cmb) / rapidez(m, cmb)
      if s >= 1 { break }
      i = if calc.cos(i) < 0 { 180deg - calc.asin(s) } else { calc.asin(s) }
      m = otro
    }
  }
  ps
}
#lienzo({
  import cetz.draw: *
  let e = 3.6 / a
  let xy(p) = (e * p.at(0) * calc.sin(p.at(1) * 1rad), e * p.at(0) * calc.cos(p.at(1) * 1rad))
  circle((0, 0), radius: 3.6, stroke: borde, fill: relleno)
  circle((0, 0), radius: e * cmb, stroke: borde, fill: fondo)
  let roce = calc.asin(cmb * rapidez(manto, a) / (a * rapidez(manto, cmb)))
  for k in range(7) {
    line(..rayo(roce + 0.4deg + k * 6deg).map(xy), stroke: acento + 0.9pt)
  }
  for f in (0.97, 0.85, 0.7, 0.55, 0.4, 0.2) {
    line(..rayo(roce * f).map(xy), stroke: calido + 0.9pt)
  }
  punto((0, 3.6))
  rotulo((0, 3.6), [sismo], ancla: "south")
  rotulo((-1, 0.2), [núcleo], ancla: "center")
  rotulo((-2.3, 1.6), [manto], ancla: "center")
  let P = xy(rayo(roce + 6.4deg).last())
  rotulo(P, text(fill: acento)[P], ancla: "west", sep: 0.2)
  let K = xy(rayo(roce * 0.7).last())
  rotulo(K, text(fill: calido)[PKP], ancla: "north", sep: 0.2)
})
