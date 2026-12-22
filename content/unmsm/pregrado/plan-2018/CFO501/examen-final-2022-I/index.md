---
title: "Óptica: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/1kK7Wf5_TW0X5FcZZiDGldndfc2a68dhy/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 1 hora. Cada pregunta vale 2 puntos.

## Problema 1

**Dos filtros paralelos.** Tenemos dos filtros Polaroid con ejes de polarización
paralelos entre ellos. Hacemos incidir luz sobre los filtros dispuestos
paralelos a sus ejes. Explique lo que sucede con la luz al pasar por cada uno de
ellos.

{{< details "Solución" >}}

Si la luz es natural, el primer filtro deja pasar solo la componente de
$\vec{E}$ paralela a su eje. La luz sale con polarización lineal y la mitad de
la intensidad, $I_0/2$.

El segundo filtro tiene el eje en la misma dirección. Por la ley de Malus, con
$\theta = 0$, deja pasar toda esa luz. La intensidad sigue en $I_0/2$ si los
filtros son ideales. Un filtro real absorbe algo más.

{{< /details >}}

## Problema 2

**Reflejo en la vereda.** Luz que es reflejada de la superficie de la vereda de
una calle estará parcialmente polarizada. Explique cómo estará dispuesto el
plano de vibración de las ondas de luz polarizada con respecto a la superficie
reflectante.

{{< details "Solución" >}}

La componente de $\vec{E}$ perpendicular al plano de incidencia se refleja más
que la otra. Esa dirección es paralela a la superficie. El campo de la luz
reflejada vibra entonces sobre todo en dirección **horizontal**. En el ángulo de
Brewster solo queda esa componente. Por eso los lentes de sol polarizados llevan
el eje de transmisión vertical.

{{< /details >}}

## Problema 3

**Campo que gira.** Una onda EM, al pasar por un polarizador, mantiene la
intensidad de su campo eléctrico constante en el tiempo mientras que la
dirección de este campo varía en el tiempo con velocidad angular constante.
Explique cómo está polarizada la luz que emerge. ¿Cuál es la diferencia de fase
entre las componentes del campo eléctrico? Haga un gráfico del tipo de
polarización.

{{< details "Solución" >}}

La polarización es **circular**. Las dos componentes tienen la misma amplitud y
una diferencia de fase de $\pm\pi/2$:

$$
E_x = E_0\cos(kz-\omega t), \qquad E_y = \pm E_0\operatorname{sen}(kz-\omega t)
$$

El módulo es constante, $E_x^2 + E_y^2 = E_0^2$. En un plano fijo, la punta de
$\vec{E}$ recorre un círculo de radio $E_0$ con velocidad angular $\omega$. El
signo decide si gira a la derecha o a la izquierda. El gráfico es el círculo del
[problema 5](#problema-5).

{{< /details >}}

## Problema 4

**Filtro a 45 grados.** Una onda EM linealmente polarizada de manera vertical
tiene una intensidad de $A$ W/m². Pasa por un filtro Polaroid incidiendo a
$\pi/4$ con respecto a la vertical del filtro. Explique cómo será la intensidad
de la onda transmitida.

{{< details "Solución" >}}

Por la ley de Malus,

$$
I = A\cos^2\frac{\pi}{4} = \frac{A}{2}\ \text{W/m}^2
$$

La onda transmitida tiene la mitad de la intensidad y queda polarizada en la
dirección del eje del filtro.

{{< /details >}}

## Problema 5

**Un tipo de luz.** El siguiente dibujo ¿qué tipo de luz representa? Explique.

{{< img src="circulo.png" alt="Círculo centrado en el origen de dos ejes perpendiculares" >}}

{{< details "Solución" >}}

Representa luz con **polarización circular**. El círculo es la trayectoria de la
punta de $\vec{E}$ en un plano perpendicular a la propagación. Las componentes
en los dos ejes tienen igual amplitud y un desfase de $\pi/2$. El dibujo no
tiene una flecha de giro, así que no se sabe si es derecha o izquierda.

{{< /details >}}

## Problema 6

**Un patrón de franjas.** En la figura, tenemos un patrón de interferencia o
difracción. Discuta y explique.

{{< img src="franjas.png" alt="Franjas verticales claras y oscuras, de igual ancho y brillo" >}}

{{< details "Solución" >}}

Es un patrón de **interferencia** de dos haces, como el de la doble rendija de
Young. Las franjas están igualmente espaciadas y tienen el mismo ancho y brillo:

$$
I = 4I_0\cos^2\left(\frac{\pi d\operatorname{sen}\theta}{\lambda}\right), \qquad \Delta y = \frac{\lambda L}{d}
$$

En la difracción por una rendija, la franja central es más ancha y brillante que
las demás. Con dos rendijas reales ese efecto también está presente, pero no se
nota si las rendijas son muy angostas.

{{< /details >}}

## Problema 7

**Dos fuentes puntuales.** En el gráfico se muestran los patrones individuales
de difracción de dos fuentes puntuales (curvas sólidas) y los patrones
resultantes (curvas punteadas) para varias separaciones angulares en cada caso.
¿Qué puede decir de las fuentes y de los patrones resultantes en cada caso?

{{< img src="resolucion.png" alt="Tres casos: en a los dos picos están separados, en b se tocan y la suma tiene un pequeño valle, en c casi coinciden y la suma tiene un solo pico" >}}

{{< details "Solución" >}}

Las fuentes son incoherentes: la curva punteada es la suma de las dos
intensidades, sin franjas de interferencia. El criterio de Rayleigh para una
abertura circular de diámetro $D$ es $\theta_{\min} = 1{,}22\,\lambda/D$.

- **(a)** La separación supera $\theta_{\min}$. Se ven dos picos: las fuentes
  están resueltas.
- **(b)** El máximo de una cae sobre el primer mínimo de la otra. La suma tiene
  un pequeño valle: las fuentes están justo resueltas.
- **(c)** La separación es menor que $\theta_{\min}$. La suma tiene un solo
  pico: las fuentes no están resueltas.

{{< /details >}}

## Problema 8

**Otro patrón.** Explique a qué corresponde la siguiente figura:

{{< img src="bandas.png" alt="Banda central brillante y ancha, con bandas más angostas y tenues a ambos lados" >}}

{{< details "Solución" >}}

Es el patrón de **difracción de Fraunhofer de una rendija**. La banda central es
la más brillante y tiene el doble de ancho que las demás. Las laterales pierden
intensidad con rapidez: la primera tiene cerca del $5\,\%$ de la central. Los
mínimos están en

$$
a\operatorname{sen}\theta = m\lambda, \qquad m = \pm1, \pm2, \dots
$$

Las bandas son horizontales, así que la rendija también es horizontal: la luz se
abre en la dirección en que la rendija es angosta.

{{< /details >}}

## Problema 9

**Interferencia de dos fuentes.** Se representa un gráfico 2D del proceso de
interferencia de dos fuentes puntuales $S_1$ y $S_2$. Cada línea del plano
corresponde a una franja brillante del patrón. ¿Cuál debe ser la relación entre
las distancias de las fuentes a un punto $P$ sobre una de las líneas y la
longitud de onda de la luz? Explique.

{{< img src="hiperbolas.png" alt="Dos fuentes S1 y S2 en el eje vertical y una familia de curvas con los órdenes m de menos 3 a 3. P está sobre la curva de m igual a 2" >}}

{{< details "Solución" >}}

Si las fuentes emiten en fase, las ondas llegan en fase a $P$ cuando la
diferencia de caminos es un número entero de longitudes de onda:

$$
r_2 - r_1 = m\lambda, \qquad m = 0, \pm1, \pm2, \dots
$$

Aquí $r_1$ y $r_2$ son las distancias de $S_1$ y $S_2$ a $P$. Los puntos con una
diferencia constante de distancias a dos puntos fijos forman una **hipérbola**
con focos en $S_1$ y $S_2$. Cada orden $m$ da una rama. Con $m = 0$ resulta la
mediatriz, el eje $x$. El punto $P$ de la figura está en la curva $m = 2$, así
que $r_2 - r_1 = 2\lambda$.

{{< /details >}}

## Problema 10

**Placa compensadora.** Explique qué papel juega la placa compensadora en un
interferómetro de Michelson y qué sucedería con el patrón de interferencia si
cambiamos esta placa por otra con índice de refracción distinto, pero
manteniendo las dimensiones de la placa compensadora original.

{{< details "Solución" >}}

El divisor de haz tiene su capa reflectante en una de las caras. Uno de los
haces cruza su vidrio tres veces y el otro, solo una. La placa compensadora, del
mismo vidrio, grosor e inclinación, se coloca en el segundo brazo y agrega los
dos cruces que faltan. Así los dos haces recorren igual camino en vidrio **para
todas las longitudes de onda**. Eso permite ver franjas con luz blanca.

Si la placa tiene otro índice, los caminos ópticos ya no son iguales. En
incidencia casi normal la diferencia que aparece es del orden de $2t(n'-n)$:

- Con luz monocromática de gran coherencia, las franjas se desplazan. El patrón
  se recupera moviendo un espejo.
- Con luz blanca, la dispersión de los dos vidrios es distinta y el espejo no
  puede compensar todos los colores a la vez. Las franjas pierden contraste o
  desaparecen.

{{< /details >}}
