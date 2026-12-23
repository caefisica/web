---
title: "Geofísica General: examen parcial, 2023-II"
layout: "exam"
exam: "Examen parcial"
semester: "2023-II"
author: "oscar-rolando-baltuano-elias"
date: 2026-12-22
draft: false
math: true
---

Las ocho preguntas ya salieron en los exámenes de 2022-II. Aquí va la respuesta
corta de cada una y el enlace a la solución completa.

## Problema 1

(2 puntos) Si consideramos un planeta Tierra sin movimiento de rotación, la
aceleración de la gravedad no es la misma en el ecuador y en los polos. Explique
por qué y dónde es mayor.

{{< details "Solución" >}}

Es mayor en los polos. La Tierra está achatada, y un punto del polo está unos 21
km más cerca del centro que uno del ecuador. Las cifras están en el
[problema 1 del parcial 2022-II](../examen-parcial-2022-ii/#problema-1).

{{< /details >}}

## Problema 2

(2 puntos) ¿Qué es el geoide? ¿Qué es el elipsoide de referencia? ¿Cómo y por
qué son diferentes?

{{< details "Solución" >}}

El geoide es la superficie equipotencial del campo de gravedad que coincide con
el nivel medio del mar. El elipsoide de referencia es la figura matemática que
la aproxima. Difieren hasta en unos 100 m porque la masa de la Tierra no está
distribuida de manera regular. La explicación completa está en el
[problema 2 del parcial 2022-II](../examen-parcial-2022-ii/#problema-2).

{{< /details >}}

## Problema 3

(2 puntos) La onda plana armónica de la figura está dibujada en $t = 0$ y viaja
en la dirección $x$ a $5\ \text{km/s}$.

(a) Escriba una ecuación para esta onda que describa el desplazamiento $u$ como
una función de $x$ y $t$.

(b) ¿Cuál es la máxima deformación de esta onda?

{{< svg src="../examen-parcial-2022-II/onda.typ" alt="Onda armónica del desplazamiento u contra x en t igual a 0. Vale cero en el origen y crece hacia la derecha. La amplitud es 0,04 m, la distancia entre dos crestas es 8 km y la onda viaja hacia la derecha a 5 km/s." >}}

{{< details "Solución" >}}

**(a)** Con $k = 2\pi/\lambda = 0{,}785\ \text{km}^{-1}$ y $\omega = kv =
3{,}93\ \text{rad/s}$:

$$
u(x,t) = 0{,}04\operatorname{sen}(0{,}785\,x - 3{,}93\,t)
$$

con $u$ en metros, $x$ en kilómetros y $t$ en segundos.

**(b)** La deformación es $\partial u/\partial x$, y su valor máximo es

$$
\varepsilon_{\max} = Ak = (0{,}04\ \text{m})(7{,}85\times 10^{-4}\ \text{m}^{-1}) = 3{,}14\times 10^{-5}
$$

El desarrollo está en el
[problema 3 del parcial 2022-II](../examen-parcial-2022-ii/#problema-3).

{{< /details >}}

## Problema 4

(3 puntos) Deducir el modelo de atmósfera estándar internacional (ISA) para la
troposfera:

$$
P_{ISA}(z) = P_0\left(1 - \frac{\delta}{T_0}z\right)^{g/\delta R}
$$

Considerando que la troposfera cumple con la ley general de los gases ideales y
además:

$$
\frac{dP}{dz} = -\rho g, \qquad T = T_0 - \delta z
$$

Donde $\rho$ es la densidad y $R_s$ es la constante del aire seco.

{{< details "Solución" >}}

La ley de gases ideales es $P = \rho R_s T$. Al reemplazar $\rho = P/(R_s T)$ en
la ecuación hidrostática:

$$
\frac{dP}{P} = -\frac{g}{R_s}\,\frac{dz}{T_0 - \delta z}
$$

Al integrar desde el suelo hasta la altura $z$ sale la expresión pedida. La $R$
del exponente es la constante $R_s$ del aire seco. La integral está en el
[problema 4 del parcial 2022-II](../examen-parcial-2022-ii/#problema-4).

{{< /details >}}

## Problema 5

(3 puntos) Considerando el modelo de atmósfera estándar internacional (ISA) para
la troposfera, determinar a qué altitud la presión y la densidad se hacen la
mitad del valor en el suelo ($P_0 = 101\ \text{kPa}$, $\delta =
6{,}5\ \text{K/km}$, $T_0 = 288\ \text{K}$, $R_s = 287{,}06\ \text{J/(kg·K)}$).

{{< details "Solución" >}}

La presión se reduce a la mitad a $5{,}47\ \text{km}$ y la densidad a
$6{,}66\ \text{km}$. El cálculo está en el
[problema 5 del parcial 2022-II](../examen-parcial-2022-ii/#problema-5).

{{< /details >}}

## Problema 6

(3 puntos) Considerando el modelo de atmósfera estándar internacional, estimar
la masa total de la atmósfera.

{{< details "Solución" >}}

La presión en el suelo sostiene el peso de todo el aire. Con $R = 6{,}37\times
10^6\ \text{m}$:

$$
M = \frac{4\pi R^2 P_0}{g} \approx 5{,}2\times 10^{18}\ \text{kg}
$$

El detalle, con la parte que corresponde a la troposfera, está en el
[problema 6 del parcial 2022-II](../examen-parcial-2022-ii/#problema-6).

{{< /details >}}

## Problema 7

(3 puntos) Explique el modelo dinámico de la estructura interna de la Tierra y
cuáles son las evidencias físicas que soportan este modelo.

{{< details "Solución" >}}

El modelo dinámico divide la Tierra según cómo responde a los esfuerzos:
litosfera rígida, astenosfera que fluye despacio, mesosfera, núcleo externo
líquido y núcleo interno sólido. La evidencia principal viene de las ondas
sísmicas. Las capas y las evidencias se explican en el
[problema 1 del examen final 2022-II](../examen-final-2022-ii/#problema-1).

{{< /details >}}

## Problema 8

(2 puntos) Como resultado de la actividad de las placas, los continentes se
mueven a velocidades de cm/año. Explique usted qué efectos observables en la
superficie nos indican la existencia de las placas y su continua actividad.

{{< details "Solución" >}}

Los sismos y los volcanes se alinean en los bordes de las placas, donde también
están las cordilleras, las fosas y las dorsales. Las estaciones de GPS miden el
movimiento, de algunos centímetros por año. La lista completa está en el
[problema 8 del parcial 2022-II](../examen-parcial-2022-ii/#problema-8).

{{< /details >}}
