---
title: "Física Matemática II: examen sustitutorio 2021-II"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2021-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1nj16mhVCQQSzYBIkV-IYw7NgZzSt08v-/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(2 puntos cada ítem) Sea $C$ un cuadrado que tiene extremidades de una de las
diagonales en los puntos $-1-i$ y $1+i$, descrito en el sentido positivo.
Calcule una de las siguientes integrales:

a) $\displaystyle\oint_C\frac{dz}{z^2+4}$

b) $\displaystyle\oint_C\frac{e^{z^2}\,dz}{2z-i}$

c) $\displaystyle\oint_C\frac{\cosh(3z)\,dz}{z}$

d) $\displaystyle\oint_C\frac{e^{\operatorname{sen}(z)}\,dz}{z(z-5i)}$

e) $\displaystyle\oint_C\frac{\cosh(2\pi z)\,dz}{2z^2+7z-4}$

{{< details "Solución" >}}

El cuadrado es $|x|\le1$, $|y|\le1$. Se usa la fórmula integral de Cauchy con
los polos que están dentro.

a) Los polos $\pm2i$ están fuera. La integral vale 0.

b) El polo $z=i/2$ está dentro:

$$
\oint_C\frac{e^{z^2}}{2(z-i/2)}\,dz = \pi i\,e^{(i/2)^2} = \pi i\,e^{-1/4} \approx 2{,}447\,i
$$

c) El polo es $z=0$: $2\pi i\cosh0 = 2\pi i$.

d) Solo $z=0$ está dentro:

$$
2\pi i\,\frac{e^{\operatorname{sen}0}}{0-5i} = -\frac{2\pi}{5}
$$

e) El denominador es $(2z-1)(z+4)$, y solo $z=\frac12$ está dentro:

$$
2\pi i\,\frac{\cosh\pi}{2\left(\frac12+4\right)} = \frac{2\pi i\cosh\pi}{9} \approx 8{,}09\,i
$$

{{< /details >}}

## Problema 2

(4 puntos) Utilizando el método de Frobenius, resolver la siguiente ecuación
diferencial:

$$
x^2y''+xy'+(x^2-a^2)y = 0
$$

{{< details "Solución" >}}

Es la ecuación de Bessel de orden $a$. Está resuelta paso a paso en el
[problema 2 del sustitutorio 2020-II](../examen-sustitutorio-2020-ii/#problema-2),
con $\mu=a$. Si $a$ no es entero:

$$
y = AJ_a(x)+BJ_{-a}(x), \qquad J_a(x) = \sum_{k=0}^\infty\frac{(-1)^k}{k!\,\Gamma(k+a+1)}\left(\frac x2\right)^{2k+a}
$$

Si $a$ es entero, la segunda solución es $Y_a(x)$.

{{< /details >}}

## Problema 3

(1,5 puntos cada ítem) Siendo $C$ una circunferencia de centro en el origen y
radio $3/2$ orientada positivamente, calcule las siguientes integrales usando el
teorema de los residuos:

a) $\displaystyle\oint_C\frac{(1+e^z)\,dz}{z^3-6z^2+5z}$

b) $\displaystyle\oint_C\frac{(z+4)^3\,dz}{z^4+5z^3+6z^2}$

c) $\displaystyle\oint_C\frac{dz}{1-\cos(z)}$

d) $\displaystyle\oint_C\frac{e^z\,dz}{\operatorname{sen}(z)}$

{{< details "Solución" >}}

a) El denominador es $z(z-1)(z-5)$. Dentro están $z=0$, con residuo $2/5$, y
$z=1$, con residuo $-(1+e)/4$:

$$
2\pi i\left(\frac25-\frac{1+e}{4}\right) = \frac{\pi i}{10}(3-5e) \approx -3{,}33\,i
$$

b) El denominador es $z^2(z+2)(z+3)$. Solo $z=0$, doble, está dentro:

$$
\operatorname*{Res}_{z=0} = \frac{d}{dz}\frac{(z+4)^3}{z^2+5z+6}\bigg|_0 = \frac{48\cdot6-64\cdot5}{36} = -\frac89
$$

La integral vale $-\dfrac{16\pi i}{9}$.

c) El único polo dentro es $z=0$, doble. La función es par, así que su serie de
Laurent no tiene término $1/z$: el residuo es 0 y la integral vale 0.

d) Los polos son $z=n\pi$ y solo $z=0$ está dentro. El residuo es $e^0/\cos0 =
1$ y la integral vale $2\pi i$.

{{< /details >}}
