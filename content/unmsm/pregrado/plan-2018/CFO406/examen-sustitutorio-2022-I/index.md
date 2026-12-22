---
title: "Física Matemática II: examen sustitutorio 2022-I"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2022-I"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1n90HwPViwx73nhm8YmEeiASFQLi8K2hG/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada parte van entre paréntesis.

## Problema 1

Halle el flujo del campo vectorial $\mathbf A = x^2\,\mathbf i+y^2\,\mathbf
j+z^2\,\mathbf k$, a través de la superficie total de una pirámide, delimitada
por las superficies: $x=0$, $y=0$, $z=0$ y $x+y+z=a$. Realizar el cálculo: a)
directamente (2 ptos) y b) utilizando el teorema de Gauss-Ostrogradsky (2 pto).

{{< details "Solución" >}}

a) En las caras $x=0$, $y=0$ y $z=0$ la componente normal del campo es cero.
Solo aporta la cara inclinada. Su flujo es la suma de los flujos de cada
componente sobre la proyección correspondiente, y las tres son iguales por
simetría. Para la componente $z$, con $z=a-x-y$:

$$
\int_0^a\!\!\int_0^{a-x}(a-x-y)^2\,dy\,dx = \int_0^a\frac{(a-x)^3}{3}\,dx = \frac{a^4}{12}
$$

El flujo total es $3\cdot\dfrac{a^4}{12} = \dfrac{a^4}{4}$.

b) La divergencia es $2(x+y+z)$. En el plano $x+y+z=s$ la pirámide tiene volumen
$s^3/6$, así que $dV = \frac{s^2}{2}ds$:

$$
\Phi = \int_0^a2s\,\frac{s^2}{2}\,ds = \frac{a^4}{4}
$$

{{< /details >}}

## Problema 2

Calcule la circulación del campo vectorial

$$
\mathbf A = (x^2+y^2)\,\mathbf i+(x^2-y^2)\,\mathbf j+2z^2\,\mathbf k
$$

a lo largo de la curva cerrada $l$, compuesta por dos arcos de semicírculos que
se muestran en la figura (la dirección de la curva está indicada por la flecha
en la figura). Realizar el cálculo de dos formas: a) directamente (2 ptos) y b)
utilizando el teorema de Stokes (2 pto).

{{< img src="arcos.png" alt="Curva cerrada l formada por dos semicírculos de radio a. El primero va de (a, 0, 0) a (−a, 0, 0) por (0, a, 0) en el plano xy. El segundo vuelve de (−a, 0, 0) a (a, 0, 0) por (0, 0, a) en el plano xz" >}}

{{< details "Solución" >}}

a) **Arco en el plano $xy$.** Con $x=a\cos t$, $y=a\operatorname{sen} t$ y $t$
de $0$ a $\pi$:

$$
\int_0^\pi\left[a^2(-a\operatorname{sen} t)+a^2\cos2t\,(a\cos t)\right]dt = -2a^3+0
$$

**Arco en el plano $xz$.** Aquí $y=0$, $x$ va de $-a$ a $a$, y $z$ empieza y
termina en 0:

$$
\int_{-a}^ax^2\,dx+\int2z^2\,dz = \frac{2a^3}{3}+0
$$

La circulación es

$$
\oint_l\mathbf A\cdot d\mathbf l = -2a^3+\frac{2a^3}{3} = -\frac{4a^3}{3}
$$

b) El rotacional es $\operatorname{rot}\mathbf A = (2x-2y)\,\mathbf k$. Como
superficie se toman los dos semidiscos. El del plano $xz$ tiene normal paralela
a $\mathbf j$ y no aporta. El del plano $xy$ tiene normal $\mathbf k$ según el
sentido de la curva:

$$
\iint(2x-2y)\,dA = 0-2\int_0^\pi\!\!\int_0^ar\operatorname{sen}\theta\,r\,dr\,d\theta = -\frac{4a^3}{3}
$$

{{< /details >}}

## Problema 3

Calcular las siguientes integrales utilizando la teoría de los residuos:

a) (4 ptos.) $\displaystyle I = \int_0^\infty\frac{x^{\alpha-1}}{1+x}\,dx$
(integral de Euler)

b) (4 ptos.) $\displaystyle I = \int_{-\infty}^\infty\frac{dx}{x^4+10x^2+9}$

{{< details "Solución" >}}

a) La integral converge para $0<\alpha<1$. Se usa el corte $x\ge0$, con $0<\arg
z<2\pi$, y un camino que va por encima del corte, da la vuelta por un círculo
grande, regresa por debajo y rodea el origen con un círculo pequeño. Los dos
círculos aportan cero. Por debajo del corte $z^{\alpha-1}$ lleva el factor
$e^{2\pi i\alpha}$:

$$
\left(1-e^{2\pi i\alpha}\right)I = 2\pi i\operatorname*{Res}_{z=-1}\frac{z^{\alpha-1}}{1+z} = 2\pi i\,e^{i\pi(\alpha-1)} = -2\pi i\,e^{i\pi\alpha}
$$

Al dividir entre $e^{i\pi\alpha}$ queda $-2i\operatorname{sen}(\pi\alpha)\,I =
-2\pi i$:

$$
I = \frac{\pi}{\operatorname{sen}(\pi\alpha)}
$$

b) El denominador es $(x^2+1)(x^2+9)$. En el semiplano superior están $z=i$ y
$z=3i$:

$$
\operatorname*{Res}_{z=i} = \frac{1}{2i\,(8)} = \frac{1}{16i}, \qquad \operatorname*{Res}_{z=3i} = \frac{1}{6i\,(-8)} = -\frac{1}{48i}
$$

El arco grande no aporta:

$$
I = 2\pi i\left(\frac{1}{16i}-\frac{1}{48i}\right) = \frac{\pi}{12}
$$

{{< /details >}}

## Problema 4

(4 ptos.) En la superficie del cilindro $x^2+y^2=a^2$ encuentre la curva de
menor longitud que conecta los puntos $(a,0,0)$ y $(0,a,h)$ y la distancia entre
estos puntos, medida a lo largo de la superficie del cilindro.

Sugerencia: exprese la curva de manera paramétrica: $x=x(t)$, $y=y(t)$,
$z=z(t)$.

{{< details "Solución" >}}

Se usa el ángulo como parámetro: $x=a\cos\theta$, $y=a\operatorname{sen}\theta$,
$z=z(\theta)$, con $\theta$ de $0$ a $\pi/2$. La longitud es

$$
\ell = \int_0^{\pi/2}\sqrt{a^2+z'^2}\,d\theta
$$

El integrando no depende de $z$, así que la ecuación de Euler-Lagrange dice que

$$
\frac{z'}{\sqrt{a^2+z'^2}} = \text{constante}
$$

Entonces $z'$ es constante. Con $z(0)=0$ y $z(\pi/2)=h$, la curva es una hélice:

$$
x=a\cos\theta, \qquad y=a\operatorname{sen}\theta, \qquad z=\frac{2h}{\pi}\theta
$$

Su longitud es

$$
\ell = \frac\pi2\sqrt{a^2+\frac{4h^2}{\pi^2}} = \sqrt{\frac{\pi^2a^2}{4}+h^2}
$$

Es la diagonal del rectángulo que se obtiene al desenrollar un cuarto del
cilindro.

{{< /details >}}
