#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // A fall of 2 kg from 100 m with a drag of 2,8 kg/s times the speed.
  let v(t) = -7 * (1 - calc.exp(-1.4 * t))
  let z(t) = 100 - 7 * t + 5 * (1 - calc.exp(-1.4 * t))
  for (i, (f, y, marcas, nombre)) in (
    (z, (0, 105), (0, 25, 50, 75, 100), $z thick ("m")$),
    (v, (-7.5, 0.4), (-6, -4, -2, 0), $v_z thick ("m/s")$),
    (t => v(t) * v(t), (0, 53), (0, 10, 20, 30, 40, 50), $E_c thick ("J")$),
  ).enumerate() {
    let p = plano((0, 15.6), y, ancho: 3.4, alto: 3.4, origen: (6.1 * i, 0))
    marco(p, xs: (0, 5, 10, 15), ys: marcas, nombres: ($t thick ("s")$, nombre))
    traza(p, f, 0, 15)
  }
})
