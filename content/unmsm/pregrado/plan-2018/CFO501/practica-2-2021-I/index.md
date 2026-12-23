---
title: "Óptica: segunda práctica 2021-I"
layout: "exam"
exam: "Segunda práctica calificada"
semester: "2021-I"
author: "victor-anthony-garcia-rivera"
original: "https://drive.google.com/file/d/1gGa_XCQG-rb0Ok7rEVuGpDiUwsdrvp8P/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Fibra óptica.** En el modelo simplificado de una fibra óptica (cilindro
circular de vidrio), calcule el ángulo de incidencia máximo $\theta$ en la
entrada de la fibra para el cual el haz de luz será guiado dentro de la fibra
por reflexiones totales sucesivas, en función del índice de refracción de la
fibra $n$.

{{< svg src="fibra.typ" alt="Cilindro de vidrio de índice n. Un rayo entra por la cara izquierda con un ángulo theta respecto al eje y se refleja en las paredes" >}}

{{< details "Solución" >}}

Dentro de la fibra el rayo forma un ángulo $\theta_t$ con el eje, con
$\operatorname{sen}\theta = n\operatorname{sen}\theta_t$. Sobre la pared incide
con $90^\circ - \theta_t$. Para que haya reflexión total,

$$
\operatorname{sen}(90^\circ-\theta_t) = \cos\theta_t \geq \frac{1}{n}
$$

En el límite, $\operatorname{sen}\theta_t = \sqrt{1-1/n^2}$ y

$$
\theta_{\max} = \operatorname{arcsen}\sqrt{n^2-1}
$$

Si $n \geq \sqrt{2}$, la raíz llega a 1 o lo supera y la fibra guía la luz que
entra con cualquier ángulo. Es el caso del vidrio común en aire, con $n =
1{,}5$.

{{< /details >}}

## Problema 2

**Lámina en el experimento de Young.** En el experimento de Young, con la luz
incidiendo perpendicularmente a la pantalla donde se encuentran los dos
orificios, se coloca una lámina delgada transparente de caras paralelas e índice
de refracción $n$ sobre uno de los orificios. Esto produce un dislocamiento de
$m$ franjas en la figura de la interferencia (la franja central se disloca a la
posición que era ocupada por la franja brillante de orden $m$). La longitud de
onda de la luz es $\lambda$. ¿Cuál es la espesura $d$ de la lámina?

{{< details "Solución" >}}

La lámina reemplaza un tramo $d$ de aire por uno de camino óptico $nd$. Agrega
entonces $(n-1)d$ a uno de los haces. Un corrimiento de $m$ franjas equivale a
$m$ longitudes de onda:

$$
(n-1)d = m\lambda \quad\Rightarrow\quad d = \frac{m\lambda}{n-1}
$$

{{< /details >}}

## Problema 3

**Órdenes pares ausentes.** En una red de difracción, el espaciamiento entre las
ranuras es igual al doble del ancho de cada ranura. Demuestre que todos los
máximos principales de orden par están ausentes.

{{< details "Solución" >}}

Sean $a$ el ancho de cada ranura y $d = 2a$ el espaciamiento. La intensidad de
una red de $N$ ranuras es

$$
I = I_0\left(\frac{\operatorname{sen}\beta}{\beta}\right)^2\left(\frac{\operatorname{sen}N\gamma}{\operatorname{sen}\gamma}\right)^2, \qquad \beta = \frac{\pi a\operatorname{sen}\theta}{\lambda}, \qquad \gamma = \frac{\pi d\operatorname{sen}\theta}{\lambda}
$$

Los máximos principales están en $\gamma = m\pi$. Como $d = 2a$, ahí $\beta =
\gamma/2 = m\pi/2$. Si $m = 2p$ con $p \neq 0$, entonces $\beta = p\pi$ y

$$
\frac{\operatorname{sen}\beta}{\beta} = 0
$$

Cada máximo de orden par, salvo el central, cae sobre un cero de la difracción
de una ranura y no aparece.

{{< /details >}}

## Problema 4

**Suma de ondas circulares.** Dos ondas circularmente polarizadas con la misma
frecuencia se propagan en la misma dirección, con amplitudes $a$ y $2a$,
respectivamente. Describa la polarización de la onda resultante: a) si ambas son
circularmente polarizadas a la izquierda, y b) si la de $a$ es circular a la
izquierda y la de $2a$ es circular a la derecha.

{{< details "Solución" >}}

Se representa el campo en el plano transversal como un número complejo. Un giro
en un sentido es $e^{i\omega t}$ y en el otro, $e^{-i\omega t}$. Sea $\varphi$
el desfase entre las dos ondas.

a) Las dos giran en el mismo sentido:

$$
E = a\left(1+2e^{i\varphi}\right)e^{i\omega t}
$$

El módulo no depende del tiempo. La resultante es circular a la izquierda, con
amplitud $a\sqrt{5+4\cos\varphi}$, que vale $3a$ si están en fase y $a$ si están
en oposición.

b) Giran en sentidos opuestos:

$$
E = a\,e^{i\omega t} + 2a\,e^{-i(\omega t-\varphi)}
$$

El módulo va de $2a - a = a$ a $2a + a = 3a$. La resultante es **elíptica**, con
semiejes $3a$ y $a$. Gira a la derecha, el sentido de la onda de mayor amplitud,
y $\varphi$ solo fija la orientación de la elipse.

{{< /details >}}
