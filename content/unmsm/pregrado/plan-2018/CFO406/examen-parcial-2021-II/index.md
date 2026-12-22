---
title: "Física Matemática II: examen parcial 2021-II"
layout: "exam"
exam: "Examen parcial"
semester: "2021-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1gnQNZKP3GsHfrmLsgHxrn7_D25SPFPww/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(2-2 puntos)

a) Sea $\vec r(t) = (t, 2t^2, 4t^2)$ el vector posición de una partícula (en
centímetros) en un tiempo $t$ (en segundos), donde $t\in[0,10]$. Encontrar:

- La velocidad y la aceleración después de los dos primeros segundos.
- Para el intervalo de tiempo establecido, graficar la velocidad y aceleración
  en función del tiempo.

b) Mostrar que los vectores $\vec A = (3,-2,1)$, $\vec B = (1,-3,5)$ y $\vec C =
(2,1,-4)$ forman un triángulo rectángulo.

{{< details "Solución" >}}

a) Está resuelto, con las gráficas, en el
[problema 1 del parcial 2020-II](../examen-parcial-2020-ii/#problema-1): $\vec
v(2) = (1,8,16)$ cm/s y $\vec a = (0,4,8)$ cm/s².

b) Está resuelto en el
[problema 1 del sustitutorio 2020-II](../examen-sustitutorio-2020-ii/#problema-1):
$\vec A = \vec B+\vec C$ y $\vec A\cdot\vec C = 0$.

{{< /details >}}

## Problema 2

(2-2 puntos)

a) Sea $C$ el límite del triángulo con vértices en $(0,0)$, $(3,0)$, $(4,5)$,
orientados en sentido antihorario. Encontrar:

$$
\int_C3y\,dx+6x\,dy
$$

b) Evalúe:

$$
\iint_S\vec F\cdot\vec n\,dS
$$

donde $\vec F = x\,\vec i+y\,\vec j+z\,\vec k$ y $S$ es la parte del paraboloide
$z = 4-x^2-y^2$ que se encuentra por encima del plano $xy$.

{{< details "Solución" >}}

Es el mismo
[problema 2 del parcial 2020-II](../examen-parcial-2020-ii/#problema-2). Los
resultados son a) $22{,}5$ y b) $24\pi$.

{{< /details >}}

## Problema 3

(2-2 puntos) Realizar las siguientes integrales por el método del residuo:

a) $\displaystyle\int_0^\pi\frac{d\theta}{2-\cos\theta}$

b) $\displaystyle\int_{|z|=2}\frac{dz}{(z^2-1)z^2}$

{{< details "Solución" >}}

a) El integrando es par, así que la integral es la mitad de la que va de $0$ a
$2\pi$. Con $z=e^{i\theta}$, $\cos\theta = (z+1/z)/2$ y $d\theta = dz/(iz)$:

$$
\int_0^{2\pi}\frac{d\theta}{2-\cos\theta} = 2i\oint_{|z|=1}\frac{dz}{z^2-4z+1}
$$

De los dos polos, $2\pm\sqrt3$, solo $2-\sqrt3$ está dentro. Su residuo es
$1/(2z-4) = -1/(2\sqrt3)$:

$$
2i\cdot2\pi i\cdot\left(-\frac{1}{2\sqrt3}\right) = \frac{2\pi}{\sqrt3} \quad\Rightarrow\quad \int_0^\pi\frac{d\theta}{2-\cos\theta} = \frac{\pi}{\sqrt3}
$$

b) Los polos $0$, $1$ y $-1$ están dentro del círculo. En $z=0$, doble, la
función es par y el residuo es 0. En $z=1$ vale $1/2$ y en $z=-1$ vale $-1/2$.
La suma es cero y la integral vale 0.

{{< /details >}}

## Problema 4

(4 puntos) A través del método de integrales complejas, calcular el valor de la
integral:

$$
\int_0^\infty\frac{\cos x}{x^4+1}\,dx
$$

donde $x$ es un número real.

{{< details "Solución" >}}

El integrando es par, así que

$$
I = \frac12\,\text{Re}\int_{-\infty}^\infty\frac{e^{ix}}{x^4+1}\,dx
$$

Se cierra el camino por el semiplano superior, donde $|e^{iz}|\le1$ y el arco no
aporta. Los polos de adentro son $z_1 = e^{i\pi/4}$ y $z_2 = e^{3i\pi/4}$. Como
$z_k^4=-1$, sus residuos son

$$
\frac{e^{iz_k}}{4z_k^3} = -\frac{z_k\,e^{iz_k}}{4}
$$

Con $z_{1,2} = (\pm1+i)/\sqrt2$ y $b = 1/\sqrt2$, la suma es

$$
\begin{aligned} \operatorname*{Res}_{z_1}+\operatorname*{Res}_{z_2} &= -\frac{be^{-b}}{4}\left[(1+i)e^{ib}+(-1+i)e^{-ib}\right]\\ &= -\frac{ibe^{-b}}{2}(\cos b+\operatorname{sen} b) \end{aligned}
$$

Al multiplicar por $2\pi i$ y tomar la mitad:

$$
I = \frac{\pi}{2\sqrt2}\,e^{-1/\sqrt2}\left(\cos\frac{1}{\sqrt2}+\operatorname{sen}\frac{1}{\sqrt2}\right) \approx 0{,}772
$$

{{< /details >}}

## Problema 5

(4 puntos) Determinar la serie de Laurent de la función

$$
f(z) = \frac{z+4}{z^2(z^2+3z+2)}
$$

en los puntos a) $0<|z|<1$; b) $1<|z|<2$; c) $|z|>2$; d) $0<|z+1|<1$.

{{< details "Solución" >}}

Como $z^2+3z+2 = (z+1)(z+2)$, las fracciones parciales son

$$
f(z) = \frac{2}{z^2}-\frac{5}{2z}+\frac{3}{z+1}-\frac{1}{2(z+2)}
$$

Cada fracción se desarrolla con la serie geométrica que converge en la región.

a) Las dos últimas van en potencias de $z$:

$$
f(z) = \frac{2}{z^2}-\frac{5}{2z}+\sum_{n=0}^\infty(-1)^n\left(3-\frac{1}{2^{n+2}}\right)z^n
$$

b) Ahora $\dfrac{3}{z+1} = 3\displaystyle\sum_{n\ge0}\frac{(-1)^n}{z^{n+1}}$, y
sus dos primeros términos se juntan con los que ya había:

$$
f(z) = \frac{1}{2z}-\frac{1}{z^2}+3\sum_{n=2}^\infty\frac{(-1)^n}{z^{n+1}}-\frac14\sum_{n=0}^\infty\frac{(-1)^nz^n}{2^n}
$$

c) Las dos fracciones van en potencias de $1/z$. Los términos en $1/z$ y $1/z^2$
se cancelan:

$$
f(z) = \sum_{n=2}^\infty(-1)^n\,\frac{3-2^{n-1}}{z^{n+1}} = \frac{1}{z^3}+\frac{1}{z^4}-\frac{5}{z^5}+\cdots
$$

d) Con $w = z+1$ quedan $z = w-1$ y $z+2 = 1+w$:

$$
\begin{aligned} f &= \frac3w+\frac{2}{(1-w)^2}+\frac{5}{2(1-w)}-\frac{1}{2(1+w)}\\ &= \frac3w+\sum_{n=0}^\infty\left[2n+\frac{9-(-1)^n}{2}\right]w^n\\ &= \frac{3}{z+1}+4+7(z+1)+8(z+1)^2+\cdots \end{aligned}
$$

{{< /details >}}
