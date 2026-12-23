---
title: "Mecánica Clásica I: práctica calificada 1 2022-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/1mfw6432xJkBvo-BiaFBsIVHfKucLeDZG/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

La posición de una partícula que se está moviendo en el eje $X$ se determina por
la ecuación:

$$\frac{d^2x}{dt^2} + 2\frac{dx}{dt} + 8x = 16\cos 2t.$$

Determine la frecuencia natural de la vibración y la frecuencia del forzante. (5
puntos)

{{< details "Solución" >}}
Comparamos con $\ddot x + 2\gamma\dot x + \omega_0^2x = f\cos\omega t$:

$$\omega_0 = \sqrt 8 = 2\sqrt 2\ \text{rad/s}, \qquad \omega = 2\ \text{rad/s}.$$

En ciclos por segundo son $\omega_0/2\pi = \sqrt 2/\pi\approx 0.45$ y
$\omega/2\pi = 1/\pi\approx 0.32$. Aquí $\gamma=1$, así que sin el forzante el
sistema oscila con $\sqrt{\omega_0^2-\gamma^2}=\sqrt 7$ rad/s, un poco menos que
$\omega_0$.
{{< /details >}}

## Problema 2

Una fuerza $F = -F_0e^{-x/\lambda}$ ($F_0>0$, $\lambda>0$) actúa sobre una
partícula que está inicialmente en $x_0=0$ y se mueve con velocidad $v_0>0$.
Determine su velocidad $V(x)$ y dibuje y grafique las posibles velocidades. (5
puntos)

{{< details "Solución" >}}
El trabajo de la fuerza es igual al cambio de energía cinética:

$$\frac{m}{2}(V^2-v_0^2) = -F_0\int_0^xe^{-x'/\lambda}dx' = -F_0\lambda\left(1-e^{-x/\lambda}\right).$$

Entonces

$$V(x) = \pm\sqrt{v_0^2 - v_c^2\left(1-e^{-x/\lambda}\right)}, \qquad v_c = \sqrt{\frac{2F_0\lambda}{m}}.$$

Hay tres casos:

1. Si $v_0>v_c$, la partícula escapa y su velocidad tiende a
   $\sqrt{v_0^2-v_c^2}$.
2. Si $v_0=v_c$, la velocidad es $V = v_ce^{-x/2\lambda}$ y tiende a cero en el
   infinito.
3. Si $v_0<v_c$, la partícula se detiene en $x_m =
   -\lambda\ln\left(1-\dfrac{v_0^2}{v_c^2}\right)$ y regresa con el signo menos.
   Pasa por $x=0$ con velocidad $-v_0$ y sigue acelerando hacia $x<0$.
{{< /details >}}

## Problema 3

Una partícula de masa $m$ está sujeta a una fuerza $\vec F =
(-kx+bx^3)\,\hat\imath$, siendo $k$ y $b$ constantes positivas. Grafique y
explique el movimiento a partir del diagrama de energía. Determine la frecuencia
de las pequeñas oscilaciones alrededor de un punto de equilibrio estable. (5
puntos)

{{< details "Solución" >}}
La energía potencial, con $U(0)=0$, es

$$U(x) = \frac{k}{2}x^2 - \frac{b}{4}x^4.$$

Tiene un mínimo en $x=0$, que es el equilibrio estable, y dos máximos en
$x=\pm\sqrt{k/b}$, que son equilibrios inestables. La altura de los máximos es
$U_m = \dfrac{k^2}{4b}$.

- Si $0<E<U_m$ y la partícula está entre los máximos, oscila entre dos puntos de
  retorno.
- Si $E<U_m$ y está fuera de los máximos, se acerca, rebota y se aleja al
  infinito.
- Si $E>U_m$, no hay puntos de retorno y la partícula pasa de un lado al otro.
- Si $E=U_m$, se acerca al máximo cada vez más despacio y no llega en un tiempo
  finito.

Cerca de $x=0$ el término $bx^3$ es despreciable, así que $m\ddot x=-kx$ y

$$\omega = \sqrt{\frac{k}{m}}.$$
{{< /details >}}

## Problema 4

Una partícula de masa $m$ y carga $q$ se mueve en un campo electromagnético. El
campo eléctrico es constante, $E\,\hat k$, y tiene la dirección de la figura
(perpendicular al campo magnético). El campo magnético también es constante,
$B\,\hat\imath$, en la dirección que se muestra. El movimiento se da en el plano
$ZY$. La fuerza que actúa es $\vec F = q(\vec E+\vec v\times\vec B)$. Las
condiciones iniciales para $t=0$ son $\dot y(0)=\dot z(0)=0$, $y(0)=z(0)=0$.

{{< svg src="cicloide.typ" alt="Ejes x, y, z con el campo B a lo largo de x y el campo E a lo largo de z. La trayectoria son arcos iguales sobre el eje y que tocan el eje en 0, a, b y c." >}}

Demuestre que el movimiento es circular y está dado por la siguiente relación:

$$(y-R\omega t)^2 + (z-R)^2 = R^2,$$

donde $R$ es el radio de la órbita y está definido como $R\equiv\dfrac{E}{\omega
B}$, y la frecuencia ciclotrónica está definida como
$\omega\equiv\dfrac{qB}{m}$. (5 puntos)

{{< details "Solución" >}}
Con $\vec v = (0,\dot y,\dot z)$ el producto es $\vec v\times\vec B = (0,\ B\dot
z,\ -B\dot y)$. Las ecuaciones de movimiento son

$$\ddot y = \omega\dot z, \qquad \ddot z = \omega\left(\frac{E}{B}-\dot y\right) = \omega(\omega R-\dot y).$$

La primera se integra con las condiciones iniciales: $\dot y=\omega z$. En la
segunda queda

$$\ddot z + \omega^2z = \omega^2R \quad\Rightarrow\quad z = R(1-\cos\omega t).$$

Integramos $\dot y = \omega R(1-\cos\omega t)$:

$$y = R(\omega t-\sin\omega t).$$

Entonces $y-R\omega t = -R\sin\omega t$ y $z-R = -R\cos\omega t$. La suma de sus
cuadrados es $R^2$. La partícula gira en un círculo de radio $R$ cuyo centro
avanza por el eje $y$ con velocidad $\omega R=E/B$. La curva es una cicloide.
{{< /details >}}
