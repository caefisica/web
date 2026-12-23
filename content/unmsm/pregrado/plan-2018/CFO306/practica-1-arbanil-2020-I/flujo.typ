#import "/assets/typst/figura.typ": *
#import "/assets/typst/flujo.typ": lazo
#show: figura

#lienzo({
  import cetz.draw: *
  lazo(
    (("extremo", [Inicio]), ("paso", [Abrir los archivos]), ("paso", $i = 1$)),
    [¿$i <= 2$?],
    (
      ("dato", [Leer planeta, $M$, $R$]),
      ("paso", $g = G M \/ R^2$),
      ("dato", [Imprimir resultados]),
      ("paso", $i = i + 1$),
    ),
    (("paso", [Cerrar los archivos]), ("extremo", [Fin])),
  )
})
