#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // A fall from 100 m with a drag proportional to the square of the speed.
  let (h, k) = (0.05, 0.04)
  let a(v) = -9.8 + k * v * v
  let (z, v) = (100, 0)
  let datos = ((0, z, v, a(v)),)
  for i in range(150) {
    let vm = v + h / 2 * a(v)
    z += h * vm
    v += h * a(vm)
    datos.push((h * (i + 1), z, v, a(v)))
  }
  for (i, (y, marcas, nombre)) in (
    ((-10, 105), (0, 25, 50, 75, 100), $z thick ("m")$),
    ((-17, 1), (-15, -10, -5, 0), $v_z thick ("m/s")$),
    ((-10.5, 0.6), (-10, -5, 0), $a_z thick ("m/s"^2)$),
  ).enumerate() {
    let p = plano((0, 7.8), y, ancho: 3.4, alto: 3.4, origen: (6.1 * i, 0))
    marco(p, xs: (0, 2.5, 5, 7.5), ys: marcas, nombres: ($t thick ("s")$, nombre))
    line(..datos.map(d => en(p, d.at(0), d.at(i + 1))), stroke: objeto)
  }
})
