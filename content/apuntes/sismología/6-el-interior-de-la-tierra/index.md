---
title: "El interior de la Tierra"
description:
  "Los tiempos de viaje de miles de sismos dan la velocidad a cada profundidad y
  muestran un núcleo líquido con centro sólido."
lead:
  "Los tiempos de viaje de miles de sismos dan la velocidad a cada profundidad y
  muestran un núcleo líquido con centro sólido."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 60
types: ["física"]
---

Más allá de unos cientos de kilómetros la Tierra ya no parece plana. Los rayos
se curvan, vuelven a la superficie y cuentan lo que cruzaron. Este capítulo
sigue las clases 25 a 29.

## Rayos en una esfera

En capas esféricas la ley de Snell incluye el radio:

$$
p = \frac{r\,\text{sen}\,i}{v} = \frac{dT}{d\Delta}. \tag{1}
$$

$i$ es el ángulo con el radio y $\Delta$, la distancia angular entre el sismo y
la estación. $p$ es constante a lo largo del rayo. En el punto más profundo $i =
90°$, así que ahí $p = r_p/v(r_p)$. Y $p$ se mide: es la pendiente de la curva
de tiempos.

**Ejemplo.** Un rayo que baja hasta 2000 km, donde $v = 12.9$ km/s, tiene $p =
4371/12.9 = 339$ s por radián, o 5.91 s por grado.

La velocidad crece con la profundidad casi siempre. El rayo se aleja de la
vertical, da la vuelta y sube. Un rayo que sale más empinado tiene $p$ menor,
baja más y llega más lejos.

## Lo que dice una curva de tiempos

| La velocidad con la profundidad | Efecto en $T(\Delta)$                                              |
| ------------------------------- | ------------------------------------------------------------------ |
| Crece poco a poco               | Una sola curva, cóncava hacia abajo                                |
| Salta hacia arriba              | **Triplicación**: tres arribos para una misma distancia            |
| Baja                            | **Zona de sombra**: una franja de la superficie sin rayos directos |

Los saltos a 410 y 660 km de profundidad producen triplicaciones cerca de 15° y
22°.

Para pasar de los tiempos a la velocidad hay dos caminos. Uno prueba modelos
hasta que los tiempos calculados igualan a los medidos. El otro es la integral
de Herglotz y Wiechert, que da directamente el radio $r_1$ del punto más
profundo del rayo que llega a $\Delta_1$:

$$
\int_0^{\Delta_1}\cosh^{-1}\frac{p(\Delta)}{p(\Delta_1)}\,d\Delta = \pi\ln\frac{r_0}{r_1}, \tag{2}
$$

con $r_0$ el radio de la Tierra. No sirve si hay una capa de baja velocidad,
porque ningún rayo da la vuelta dentro de ella.

## Nombres de las fases

Cada letra es un tramo del camino:

| Letra | Tramo                                      |
| ----- | ------------------------------------------ |
| P, S  | Onda P o S en el manto o la corteza        |
| p, s  | Sale hacia arriba desde el foco            |
| K     | P en el núcleo externo                     |
| I, J  | P o S en el núcleo interno                 |
| c     | Rebota en la superficie del núcleo         |
| i     | Rebota en la superficie del núcleo interno |

PP rebota una vez en la superficie. ScS baja como S, rebota en el núcleo y
vuelve como S. SKS cruza el núcleo como P. La diferencia entre pP y P da la
profundidad del sismo.

## La sombra del núcleo

{{< svg src="rayos.typ" alt="Corte de la Tierra con rayos P que salen de un sismo en la parte superior. Los que no tocan el núcleo llegan hasta cierta distancia. Los que lo tocan se doblan hacia adentro y salen mucho más lejos. Entre los dos grupos queda una franja sin rayos." caption="Rayos P y PKP en un modelo simple, sin núcleo interno. La franja sin rayos es la zona de sombra." >}}

Al entrar al núcleo la P baja de 13.7 a 8.1 km/s y el rayo se dobla hacia el
centro. Por eso no llega P directa entre unos 98° y 145°. La S directa
desaparece más allá de los 98° y nunca cruza: el **núcleo externo es líquido**.

La sombra no está vacía. Llegan PP, SS, la P difractada por el borde del núcleo
y una onda débil, PKiKP o PKIKP. Con esa onda débil Inge Lehmann descubrió el
núcleo interno en 1936.

**Ejemplo.** En el borde del núcleo la densidad sube de 5.5 a 9.9 g/cm³ mientras
la velocidad de la P baja. Las impedancias quedan casi iguales y una P vertical
se refleja con $R = -0.031$. Por eso PcP es débil. ScS es fuerte, porque una S
horizontal no puede pasar a un líquido.

## El modelo

{{< svg src="prem.typ" alt="Velocidades P y S y densidad contra la profundidad. La P sube de 8 a 13,7 en el manto y cae a 8 en el núcleo. La S sube de 4,5 a 7,3, es cero en el núcleo externo y vale 3,6 en el interno. La densidad salta de 5,6 a 9,9 en el borde del núcleo." caption="Velocidades y densidad del modelo PREM. La curva $\beta$ es cero en el núcleo externo." >}}

- **Corteza.** De unos 7 km bajo el océano y 35 km en promedio bajo los
  continentes. Bajo los Andes pasa de 60 km.
- **Tapa rápida.** Es la litosfera sísmica: casi cero en las dorsales y hasta
  unos 200 km bajo los cratones.
- **Zona de baja velocidad.** Coincide con la astenosfera, caliente y débil.
- **Zona de transición.** Entre los saltos de 410 y 660 km.
- **Manto inferior.** La velocidad crece despacio, casi solo por la compresión.
- **D″.** Los últimos 200 o 300 km, muy irregulares. Pegadas al núcleo hay
  láminas de 10 a 20 km donde la velocidad baja 10 % o más.
- **Núcleo externo**, líquido, desde 2891 km, y **núcleo interno**, sólido,
  desde 5150 km.

## Preguntas

**1.** Un rayo tiene $p = 8.0$ s por grado y sale de un sismo superficial donde
$v = 5.8$ km/s. ¿Con qué ángulo sale?

{{< details "Solución" >}}

$p = 8.0(180/\pi) = 458$ s por radián. De (1), $\text{sen}\,i = 458(5.8)/6371$ e
$i = 24.7°$ desde la vertical.

{{< /details >}}

**2.** ¿Cuánto tardaría una P en recorrer 60° en una Tierra uniforme de 10 km/s?
El valor real es cercano a 10 min. ¿Qué indica?

{{< details "Solución" >}}

El rayo es la cuerda, $2a\,\text{sen}\,30° = 6371$ km, y tarda 10.6 min. El
tiempo real se parece porque 10 km/s es un buen promedio para ese camino. Un
solo tiempo no revela las capas. Hace falta la curva completa.

{{< /details >}}

**3.** ScS llega justo encima del sismo 15.5 min después. Halla la velocidad
media de la S en el manto.

{{< details "Solución" >}}

Recorre dos veces 2891 km: $5782/930 = 6.2$ km/s.

{{< /details >}}
