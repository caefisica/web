#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Stereographic projections. Each group is closed from its generators by
// moving one general point until no new point appears. The lines are the
// upper halves of the mirror planes, given by their normals.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let raiz = calc.sqrt(3) / 2
  let giro-z(c, s) = ((c, -s, 0), (s, c, 0), (0, 0, 1))
  let c3 = giro-z(-0.5, raiz)
  let espejo-x = ((-1, 0, 0), (0, 1, 0), (0, 0, 1))
  let aplica(m, v) = m.map(f => f.zip(v).map(((a, b)) => a * b).sum())
  let lejos(u, v) = u.zip(v).map(((a, b)) => calc.abs(a - b)).sum() > 0.001

  let orbita(generadores, inicio) = {
    let puntos = (inicio,)
    let i = 0
    while i < puntos.len() {
      for m in generadores {
        let q = aplica(m, puntos.at(i))
        if puntos.all(p => lejos(p, q)) { puntos.push(q) }
      }
      i += 1
    }
    puntos
  }

  let radio = 1.3
  let proyecta(x, (a, b, c)) = {
    let k = radio / (1 + calc.abs(c))
    (x + k * a, k * b)
  }

  let dibuja(x, simbolo, orden, generadores, normales, inicio: (0.70, 0.19, 0.69)) = {
    circle((x, 0), radius: radio, stroke: (paint: tenue, thickness: 0.8pt, dash: "dashed"))
    for (a, b, c) in normales {
      let largo = calc.sqrt(a * a + b * b)
      let u = (-b / largo, a / largo, 0)
      let n = calc.sqrt(a * a + b * b + c * c)
      // The second unit vector of the plane, chosen with z above zero.
      let w = (-a * c / (largo * n), -b * c / (largo * n), largo / n)
      let arco = range(31).map(i => {
        let t = i * 6deg
        proyecta(x, u.zip(w).map(((p, q)) => p * calc.cos(t) + q * calc.sin(t)))
      })
      line(..arco, stroke: 0.9pt + calido)
    }
    let puntos = orbita(generadores, inicio)
    assert(puntos.len() == orden)
    for p in puntos {
      if p.at(2) > 0 {
        circle(proyecta(x, p), radius: 0.075, fill: acento, stroke: none)
      } else {
        circle(proyecta(x, p), radius: 0.095, fill: none, stroke: 1.1pt + acento)
      }
    }
    content((x, -1.75), simbolo)
  }

  let media-vuelta-x = ((1, 0, 0), (0, -1, 0), (0, 0, -1))
  dibuja(0, $C_(2v)$, 4, (giro-z(-1, 0), espejo-x), ((1, 0, 0), (0, 1, 0)))
  dibuja(3.1, $C_(3v)$, 6, (c3, espejo-x), ((1, 0, 0), (-0.5, raiz, 0), (-0.5, -raiz, 0)))
  dibuja(6.2, $D_3$, 6, (c3, media-vuelta-x), ())
  dibuja(9.3, $T_d$, 24, inicio: (0.24, 0.50, 0.832),
    (((0, 0, 1), (1, 0, 0), (0, 1, 0)), ((0, 1, 0), (1, 0, 0), (0, 0, 1)), giro-z(-1, 0)),
    ((1, 1, 0), (1, -1, 0), (1, 0, 1), (1, 0, -1), (0, 1, 1), (0, 1, -1)))
})
