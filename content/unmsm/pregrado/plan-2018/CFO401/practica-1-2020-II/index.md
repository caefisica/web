---
title: "Electricidad y Magnetismo: práctica calificada 1, 2020-II"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2020-II"
original: "https://drive.google.com/file/d/1BGZQf96-lcPb7_Iu0iTloam149RPfUL4/view"
date: 2026-12-22
draft: false
math: true
---

En las soluciones, $k = 1/(4\pi\varepsilon_0)$.

## Problema 1

(1 punto) Tres pequeñas esferas $q_1$, $q_2$ y $q_3$ portan cargas de magnitudes
iguales, y con los signos mostrados en la figura. Están situados en los vértices
de un triángulo isósceles con la distancia entre $q_1$ y $q_2$ igual a la
distancia $q_1$ y $q_3$. Las esferas $q_2$ y $q_3$ se mantienen fijas en su
lugar, pero la esfera $q_1$ tiene la libertad de moverse sobre la superficie sin
fricción. ¿Qué trayectoria tomará la esfera $q_1$ cuando se la libera y por qué
sucede esto?

{{< img src="esferas.png" alt="Triángulo isósceles con la carga positiva q1 arriba, la positiva q2 abajo a la izquierda y la negativa q3 abajo a la derecha. De q1 salen cinco trayectorias posibles, A, B, C, D y E" >}}

{{< details "Solución" >}}

**Trayectoria D.**

Al inicio, $q_2$ repele a $q_1$ y $q_3$ la atrae. Las dos fuerzas tienen la
misma magnitud, porque las distancias y las cargas son iguales. Sus componentes
verticales se cancelan y las horizontales se suman, así que $q_1$ parte hacia la
derecha.

En cuanto se mueve a la derecha, $q_1$ queda más cerca de $q_3$ que de $q_2$. La
atracción supera a la repulsión y aparece una componente hacia abajo. La
trayectoria se curva hacia $q_3$. La trayectoria C, recta, exigiría que las
componentes verticales se cancelaran siempre.

{{< /details >}}

## Problema 2

(1 punto) La figura muestra las líneas de campo eléctrico para dos cargas
puntuales separadas por una pequeña distancia.

- (a) Determine la razón $q_1/q_2$.
- (b) ¿Cuáles son los signos de $q_1$ y $q_2$?

{{< img src="lineas-de-campo.png" alt="Dieciocho líneas de campo salen de la carga q2, arriba. Seis de ellas terminan en la carga q1, abajo, y las otras doce se alejan" >}}

{{< details "Solución" >}}

**(a)** El número de líneas que salen de una carga o llegan a ella es
proporcional a su magnitud. De $q_2$ salen 18 líneas y a $q_1$ llegan 6. Con los
signos de la parte (b),

$$
\frac{q_1}{q_2} = -\frac{6}{18} = -\frac13
$$

**(b)** Las líneas salen de las cargas positivas y terminan en las negativas:
$q_2$ es positiva y $q_1$ es negativa.

{{< /details >}}

## Problema 3

(2 puntos) Dos partículas (un electrón y un protón) se colocan cada uno en
reposo en un campo eléctrico uniforme de magnitud 800 N/C. Calcular la velocidad
de cada partícula 20,0 ns después de ser liberados.

{{< details "Solución" >}}

La fuerza $eE$ es constante, así que la aceleración también lo es y $v = eEt/m$.
El producto $eEt$ es el mismo para las dos partículas:

$$
eEt = (1{,}602\times10^{-19})(800)(20{,}0\times10^{-9}) = 2{,}56\times10^{-24}\ \text{kg·m/s}
$$

Para el electrón y el protón:

$$
v_e = \frac{2{,}56\times10^{-24}}{9{,}11\times10^{-31}} = 2{,}81\times10^{6}\ \text{m/s}
$$

$$
v_p = \frac{2{,}56\times10^{-24}}{1{,}673\times10^{-27}} = 1{,}53\times10^{3}\ \text{m/s}
$$

El electrón se mueve en sentido opuesto a $\vec E$ y el protón en el sentido de
$\vec E$. El electrón llega apenas al 1 % de la velocidad de la luz, así que la
mecánica clásica es suficiente.

{{< /details >}}

## Problema 4

(4 puntos) Una línea de carga positiva tiene forma de semicírculo de radio $R$,
como se muestra en la figura. La carga por unidad de longitud a lo largo del
semicírculo se describe por medio de $\lambda = \lambda_0\cos\theta+4$. Calcular
la fuerza eléctrica ejercida sobre una carga $Q$ ubicada en el centro $O$.

{{< img src="semicirculo.png" alt="Semicírculo de radio R sobre el eje x, con centro O, donde está la carga Q. El ángulo theta se mide desde el eje x positivo" >}}

{{< details "Solución" >}}

Un elemento de arco en el ángulo $\theta$ tiene carga $dq = \lambda R\,d\theta$
y está a distancia $R$ de $O$. El campo que produce en $O$ apunta del arco hacia
el centro, es decir, en la dirección $-(\cos\theta,\ \operatorname{sen}\theta)$:

$$
d\vec E = -\frac{k\lambda\,d\theta}{R}\,(\cos\theta\,\hat x+\operatorname{sen}\theta\,\hat y)
$$

Las dos integrales son

$$
\int_0^\pi(\lambda_0\cos\theta+4)\cos\theta\,d\theta = \frac{\pi\lambda_0}{2}
$$

$$
\int_0^\pi(\lambda_0\cos\theta+4)\operatorname{sen}\theta\,d\theta = 8
$$

La fuerza sobre $Q$ es

$$
\vec F = Q\vec E = -\frac{kQ}{R}\left(\frac{\pi\lambda_0}{2}\,\hat x+8\,\hat y\right)
$$

El término 4 de la densidad tiene las mismas unidades que $\lambda_0$, así que
el 8 también es una carga por unidad de longitud.

{{< /details >}}

## Problema 5

(4 puntos) En una capa esférica con densidad superficial $+2\sigma$, se suprime
un casquete esférico de 60°, como indica la figura. Una vez retirado el
casquete, este es descargado completamente y luego cargado con una densidad de
carga $-4\sigma$. Aplicando el principio de superposición calcular el campo
eléctrico en el centro de la esfera $O$.

{{< img src="casquete.png" alt="Esfera de radio R con centro O. El casquete superior, alrededor del eje Z, se ve desde el centro con un ángulo de 60 grados" >}}

**Nota:** el enunciado no dice qué pasa después con el casquete. Aquí se supone
que vuelve a su lugar con la nueva carga. Al final está también el campo sin el
casquete.

{{< details "Solución" >}}

El ángulo de 60° es el del cono completo, así que el borde del casquete está a
$\alpha = 30°$ del eje $Z$.

**Campo de un casquete.** Un casquete con densidad $s$ se divide en anillos de
carga $dq = s\,2\pi R^2\operatorname{sen}\theta\,d\theta$. Cada uno produce en
$O$ un campo hacia abajo, $k\,dq\cos\theta/R^2$:

$$
E_z = -\frac{s}{2\varepsilon_0}\int_0^{\alpha}\operatorname{sen}\theta\cos\theta\,d\theta = -\frac{s\,\operatorname{sen}^2\alpha}{4\varepsilon_0} = -\frac{s}{16\varepsilon_0}
$$

**Superposición.** La esfera con el casquete puesto equivale a una esfera
completa con densidad $2\sigma$ más un casquete con densidad $-6\sigma$, porque
$2\sigma-6\sigma = -4\sigma$. La esfera completa no produce campo en su
interior. Queda solo el casquete de $-6\sigma$:

$$
\vec E = \frac{6\sigma}{16\varepsilon_0}\,\hat z = \frac{3\sigma}{8\varepsilon_0}\,\hat z
$$

El campo apunta hacia el casquete negativo.

**Sin el casquete**, la capa abierta equivale a la esfera completa más un
casquete de $-2\sigma$, y el campo es $\vec E =
\dfrac{\sigma}{8\varepsilon_0}\,\hat z$.

{{< /details >}}

## Problema 6

(4 puntos) Un electrón es proyectado como en la figura, con una velocidad de
$v_0 = 5{,}83\times10^{6}$ m/s y a un ángulo $\theta = 39°$, $E = 1870$ N/C
(dirigido hacia arriba), $d = 1{,}97$ cm y $L = 6{,}2$ cm. ¿Golpeará el electrón
a cualquiera de las placas? Si golpea a una placa, ¿a cuál de ellas golpeará y a
qué distancia del extremo izquierdo?

{{< img src="placas.png" alt="Dos placas horizontales de longitud L separadas una distancia d, con el campo E hacia arriba. El electrón sale del extremo izquierdo de la placa inferior con velocidad v0 y ángulo theta" >}}

{{< details "Solución" >}}

**Movimiento.** El electrón tiene carga negativa, así que su aceleración es
opuesta a $\vec E$, hacia abajo:

$$
a = \frac{eE}{m} = \frac{(1{,}602\times10^{-19})(1870)}{9{,}11\times10^{-31}} = 3{,}29\times10^{14}\ \text{m/s}^2
$$

Las componentes de la velocidad inicial son

$$
v_{0x} = v_0\cos39° = 4{,}53\times10^{6}\ \text{m/s}
$$

$$
v_{0y} = v_0\operatorname{sen}39° = 3{,}67\times10^{6}\ \text{m/s}
$$

**¿Llega a la placa superior?** Sin placas, la altura máxima sería

$$
h = \frac{v_{0y}^2}{2a} = 2{,}05\ \text{cm}
$$

Es mayor que $d = 1{,}97$ cm, así que el electrón alcanza la altura de la placa
superior. Falta ver si lo hace antes de salir.

**Punto de choque.** La primera solución de $d = v_{0y}t-\frac12at^2$ es

$$
t = \frac{v_{0y}-\sqrt{v_{0y}^2-2ad}}{a} = 9{,}00\times10^{-9}\ \text{s}
$$

$$
x = v_{0x}t = 4{,}08\ \text{cm}
$$

Como $x$ es menor que $L = 6{,}2$ cm, el electrón **golpea la placa superior a
4,1 cm del extremo izquierdo**.

{{< /details >}}

## Problema 7

(4 puntos) En las esquinas de un cuadrado de lado $a$, como se muestra en la
figura, existen cuatro partículas con carga.

- (a) Determine la magnitud y dirección del campo eléctrico en la ubicación de
  la carga $q$.
- (b) ¿Cuál es la fuerza eléctrica total ejercida sobre $q$?

{{< img src="cuadrado.png" alt="Cuadrado de lado a con las cargas 2q arriba a la izquierda, q arriba a la derecha, 3q abajo a la izquierda y 4q abajo a la derecha" >}}

{{< details "Solución" >}}

**(a)** Las otras tres cargas son positivas y sus campos se alejan de ellas. Con
el eje $x$ hacia la derecha y el eje $y$ hacia arriba:

- $2q$ está a la izquierda, a distancia $a$. Su campo es
  $\dfrac{kq}{a^2}\,2\,\hat x$.
- $4q$ está debajo, a distancia $a$. Su campo es $\dfrac{kq}{a^2}\,4\,\hat y$.
- $3q$ está en la diagonal, a distancia $\sqrt2\,a$. Su campo es
  $\dfrac{kq}{a^2}\cdot\dfrac32\cdot\dfrac{\hat x+\hat y}{\sqrt2}$.

La suma es

$$
\vec E = \frac{kq}{a^2}\,(3{,}06\,\hat x+5{,}06\,\hat y)
$$

La magnitud y el ángulo con el eje $x$ son

$$
E = 5{,}91\,\frac{kq}{a^2}, \qquad \phi = \arctan\frac{5{,}06}{3{,}06} = 58{,}8°
$$

**(b)** La fuerza es $\vec F = q\vec E$. Su magnitud es $5{,}91\,kq^2/a^2$ y
tiene la misma dirección que el campo.

{{< /details >}}
