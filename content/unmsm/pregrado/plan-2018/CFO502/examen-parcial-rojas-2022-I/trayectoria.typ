#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 9), (1.5, 5), ancho: 9, alto: 5.6)
  marco(p, xs: (0, 2, 4, 6, 8), ys: (2, 3, 4, 5), nombres: ($x thick ("m")$, $z thick ("m")$))
  // A ball of 0,4 kg with drag 0,02 kg/s, thrown at 45° with the wind force `f`.
  let tiro(f, v0) = {
    let h = 0.02
    let (x, z, u, v) = (0, 1.8, v0 / calc.sqrt(2), v0 / calc.sqrt(2))
    let ps = ((x, z),)
    while x < 7.99 {
      let (ax, az) = ((f - 0.02 * u) / 0.4, -9.8 - 0.05 * v)
      let paso = calc.min(h, (8 - x) / u)
      x += u * paso
      z += v * paso
      u += ax * paso
      v += az * paso
      ps.push((x, z))
    }
    ps
  }
  for (f, v0, trazo) in ((0, 9.384, (paint: tinta, thickness: 1.2pt)), (0.784, 8.694, objeto), (-0.784, 10.343, segundo)) {
    line(..tiro(f, v0).map(q => en(p, ..q)), stroke: trazo)
  }
  for (i, (trazo, nombre)) in (
    (segundo, text(calido)[en contra, $v_0 = 10","34 thick "m/s"$]),
    ((paint: tinta, thickness: 1.2pt), [sin viento, $v_0 = 9","38 thick "m/s"$]),
    (objeto, text(acento)[a favor, $v_0 = 8","69 thick "m/s"$]),
  ).enumerate() {
    let y = 1.6 - 0.5 * i
    line((1.6, y), (2.2, y), stroke: trazo)
    rotulo((2.2, y), nombre, ancla: "west")
  }
  punto(en(p, 8, 2.5), nombre: [canastilla], ancla: "north")
})
