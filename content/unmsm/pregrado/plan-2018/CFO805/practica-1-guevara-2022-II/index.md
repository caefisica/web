---
title: "Astronomía y Astrofísica: práctica 1, 2022-II (Guevara)"
layout: "exam"
exam: "Práctica 1 (Guevara)"
semester: "2022-II"
author: "walter-robert-guevara-day"
original: "https://drive.google.com/file/d/1RBRoAVoZi04458VD2P9T-XyKr8BNwYa9/view"
date: 2026-12-22
draft: false
math: true
---

Esfera celeste.

En las figuras de las soluciones, Z es el cenit, Nd el nadir, PNC y PSC los
polos celestes norte y sur, y N, E, S, O los puntos cardinales. El horizonte va
en verde, el ecuador celeste en azul y el eje del mundo en rojo. La línea
punteada queda detrás de la esfera.

## Problema 1

Decir qué se entiende por:

- a) Una esfera.
- b) Circunferencia máxima.
- c) Circunferencia menor.
- d) Ángulo diedro.
- e) Ángulo esférico.
- f) Triángulo esférico.
- g) Esfera celeste.

{{< details "Solución" >}}

- a) **Esfera**: conjunto de los puntos del espacio que están a la misma
  distancia $R$ de un punto fijo, el centro.
- b) **Circunferencia máxima**: corte de la esfera con un plano que pasa por su
  centro. Su radio es $R$, el mayor posible. El camino más corto entre dos
  puntos de la esfera es un arco de circunferencia máxima.
- c) **Circunferencia menor**: corte de la esfera con un plano que no pasa por
  el centro. Si el plano está a una distancia $d$ del centro, su radio es
  $\sqrt{R^2 - d^2}$.
- d) **Ángulo diedro**: ángulo entre dos semiplanos que comparten una recta, la
  arista. Se mide en un plano perpendicular a la arista.
- e) **Ángulo esférico**: ángulo que forman dos arcos de circunferencia máxima
  en el punto donde se cortan. Es igual al ángulo diedro entre los planos de
  esas circunferencias.
- f) **Triángulo esférico**: región de la esfera limitada por tres arcos de
  circunferencia máxima. Sus lados se miden como ángulos vistos desde el centro,
  y sus tres ángulos suman más de $180^\circ $.
- g) **Esfera celeste**: esfera imaginaria de radio arbitrario, con centro en el
  observador, sobre la que se proyectan los astros. Solo indica direcciones, no
  distancias.

{{< /details >}}

## Problema 2

Responda:

**a)** Encontrar la relación entre las longitudes de los arcos $S$ y $S'$ en
función del ángulo $\varphi$, en una esfera de radio $R$ como la de la figura.

**b)** Dada una esfera de radio unidad, si el valor de $\theta$ es de $22^\circ
$ y el valor de $\varphi$ es de $30^\circ $, calcule el valor de $S$ y el de
$S'$.

**c)** Repita el cálculo para $S'$ si ahora $\varphi = 70^\circ $. Comente.

{{< img src="esfera-arcos.png" alt="Esfera de centro O y eje PP'. Dos meridianos separados un ángulo θ cortan el arco S en el ecuador y el arco S' en un paralelo. El ángulo φ se mide en el centro, desde el eje hasta el paralelo" >}}

{{< details "Solución" >}}

**a)** El arco $S$ está en el ecuador, que tiene radio $R$:

$$
S = R\,\theta
$$

El arco $S'$ abarca el mismo ángulo $\theta$, pero en un paralelo. En la figura,
$\varphi$ se mide desde el eje, así que el radio del paralelo es $R\sin\varphi$:

$$
S' = R\sin\varphi\;\theta = S\sin\varphi
$$

**b)** En radianes, $\theta = 22^\circ = 0{,}384$. Con $R = 1$:

$$
S = 0{,}384 \qquad S' = 0{,}384\,\sin 30^\circ  = 0{,}192
$$

**c)** Con $\varphi = 70^\circ $:

$$
S' = 0{,}384\,\sin 70^\circ  = 0{,}361
$$

El ángulo $\theta$ no cambia, pero el arco crece a medida que el paralelo se
aleja del polo. En el polo ($\varphi = 0$) vale cero y en el ecuador ($\varphi =
90^\circ $) es igual a $S$. Por eso una misma diferencia de ángulo horario
corresponde a una separación menor en el cielo cuando los astros están cerca del
polo.

{{< /details >}}

## Problema 3

Dibujar una esfera celeste para un observador ubicado en: latitud $= -34^\circ
54'$. Indicar en el dibujo:

- a) Horizonte
- b) Cenit y nadir
- c) Polo norte y polo sur celeste
- d) Ecuador celeste
- e) Puntos cardinales
- f) Meridiano del lugar
- g) Primer vertical

{{< details "Solución" >}}

La altura del polo elevado es igual al valor absoluto de la latitud. Como la
latitud es sur, el polo elevado es el sur (PSC), a $34^\circ 54'$ sobre el punto
cardinal sur. El polo norte (PNC) queda a la misma profundidad bajo el punto
norte.

{{< img src="esfera-sur.png" alt="Esfera celeste para la latitud −34°54'. El polo sur celeste está sobre el horizonte, del lado sur, y el ecuador celeste se inclina hacia el norte" >}}

- El **horizonte** es el círculo máximo perpendicular a la vertical, que une el
  cenit con el nadir.
- El **ecuador celeste** es perpendicular al eje del mundo. Corta el horizonte
  en los puntos este y oeste, y cruza el meridiano a $90^\circ - 34^\circ 54' =
  55^\circ 06'$ de altura, hacia el norte.
- El **meridiano del lugar** pasa por los polos, el cenit y el nadir. Corta el
  horizonte en los puntos norte y sur.
- El **primer vertical** pasa por el cenit y por los puntos este y oeste.

{{< /details >}}

## Problema 4

Dibujar una esfera celeste similar a la del ejercicio 3, pero ahora para un
observador ubicado en el Observatorio Astronómico de Mauna Kea (Hawaii) (latitud
$= 19^\circ 49'$).

{{< details "Solución" >}}

Ahora la latitud es norte. El polo elevado es el norte (PNC), a $19^\circ 49'$
sobre el punto cardinal norte. El ecuador celeste cruza el meridiano hacia el
sur, a $90^\circ - 19^\circ 49' = 70^\circ 11'$ de altura.

{{< img src="esfera-mauna-kea.png" alt="Esfera celeste para la latitud 19°49'. El polo norte celeste está poco elevado sobre el punto norte y el ecuador celeste se inclina hacia el sur" >}}

{{< /details >}}

## Problema 5

Responda:

**a)** Dibujar una esfera celeste para un observador ubicado en latitud $=
-34^\circ 54'$. ¿Cómo es el movimiento aparente diurno de las estrellas?

**b)** Indicar el punto de culminación superior e inferior de un astro
cualquiera en la esfera del inciso a).

**c)** Definir y graficar las llamadas esfera celeste recta, oblicua y paralela;
comente cada una de esas configuraciones aparentes. ¿A qué caso corresponde la
esfera celeste para un observador en latitud $= -34^\circ 54'$?

{{< details "Solución" >}}

**a)** La Tierra gira de oeste a este, así que las estrellas parecen moverse de
este a oeste. Cada una recorre en un día sidéreo una circunferencia paralela al
ecuador celeste, con centro en el eje del mundo. Visto desde esta latitud, un
astro que no es circumpolar sale por el lado este, alcanza su mayor altura en el
meridiano y se pone por el lado oeste. Mirando al sur, las estrellas giran
alrededor del PSC en sentido horario.

**b)** Las culminaciones son los dos cruces del paralelo del astro con el
meridiano. En la superior (CS) la altura es máxima. En la inferior (CI) es
mínima. La figura muestra un astro circumpolar, de declinación $\delta =
-70^\circ $, que tiene las dos sobre el horizonte.

{{< img src="culminaciones.png" alt="Esfera celeste para la latitud −34°54' con el paralelo de un astro circumpolar alrededor del polo sur celeste y sus culminaciones superior e inferior sobre el meridiano" >}}

**c)** Las tres configuraciones dependen de la latitud:

{{< img src="esferas-recta-oblicua-paralela.png" alt="Tres esferas celestes. En la recta los paralelos son perpendiculares al horizonte, en la oblicua están inclinados y en la paralela son paralelos al horizonte" >}}

- **Recta** ($\varphi = 0^\circ $, ecuador terrestre): los polos están en el
  horizonte y los astros se mueven en planos perpendiculares a él. Todos salen y
  se ponen, y cada uno está 12 horas sobre el horizonte.
- **Oblicua** (latitudes intermedias): los paralelos cortan el horizonte con
  inclinación. Hay astros que salen y se ponen, astros siempre visibles
  (circumpolares) y astros que nunca se ven.
- **Paralela** ($\varphi = \pm 90^\circ $, polos terrestres): el polo celeste
  coincide con el cenit y el ecuador con el horizonte. Los astros giran a altura
  constante, sin salir ni ponerse, y solo se ve un hemisferio.

La latitud $-34^\circ 54'$ corresponde a la esfera oblicua.

{{< /details >}}
