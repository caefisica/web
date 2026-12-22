---
title: "Física Matemática I: práctica calificada 4, 2020-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 4 (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/14GxPSeyBcivQSBFD1koZF_YX5q0USzu9/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Serie de potencias (4 puntos cada una).** Encuentre la solución de las
siguientes ecuaciones en la forma $y=\sum_{n=0}^\infty a_nx^n$:

- a) $y'-2xy=0$
- b) $4y''+y=0$

Puede usar las relaciones:

$$
\sum_{n=0}^\infty\frac{z^n}{n!}=e^z,\qquad\sum_{n=0}^\infty\frac{(-1)^nz^{2n}}{(2n)!}=\cos z
$$

$$
\sum_{n=0}^\infty\frac{(-1)^nz^{2n+1}}{(2n+1)!}=\operatorname{sen} z
$$

{{< details "Solución" >}}

**a)** Se reemplaza la serie y se iguala a cero el coeficiente de $x^n$:

$$
a_1=0,\qquad(n+1)a_{n+1}=2a_{n-1}\quad(n\ge1)
$$

Los coeficientes impares son nulos. Para los pares,
$a_{2k}=\dfrac{a_{2k-2}}{k}$, es decir, $a_{2k}=\dfrac{a_0}{k!}$:

$$
y=a_0\sum_{k=0}^\infty\frac{(x^2)^k}{k!}=a_0e^{x^2}
$$

**b)** El coeficiente de $x^n$ da:

$$
a_{n+2}=-\frac{a_n}{4(n+2)(n+1)}
$$

Entonces $a_{2k}=\dfrac{(-1)^ka_0}{4^k(2k)!}$ y
$a_{2k+1}=\dfrac{(-1)^ka_1}{4^k(2k+1)!}$. Como $4^k=2^{2k}$:

$$
y=a_0\sum_{k=0}^\infty\frac{(-1)^k}{(2k)!}\left(\frac x2\right)^{2k}+2a_1\sum_{k=0}^\infty\frac{(-1)^k}{(2k+1)!}\left(\frac x2\right)^{2k+1}
$$

$$
y=a_0\cos\frac x2+2a_1\operatorname{sen}\frac x2
$$

{{< /details >}}

## Problema 2

**Transformada de Laplace (4 puntos cada una).** Resuelva:

- a) $y'-3y=e^{2t}$, con $y(0)=1$
- b) $y''-6y'+9y=t^2e^{3t}$, con $y(0)=2$, $y'(0)=6$

{{< details "Solución" >}}

**a)** Se transforma y se despeja:

$$
Y=\frac1{s-3}+\frac1{(s-2)(s-3)}=\frac2{s-3}-\frac1{s-2}
$$

$$
y(t)=2e^{3t}-e^{2t}
$$

**b)** El lado izquierdo da $(s-3)^2Y-2s-6+12$, y el derecho
$\dfrac{2}{(s-3)^3}$:

$$
Y=\frac{2(s-3)}{(s-3)^2}+\frac{2}{(s-3)^5}=\frac2{s-3}+\frac2{(s-3)^5}
$$

Como $\mathcal L[t^4e^{3t}]=\dfrac{24}{(s-3)^5}$:

$$
y(t)=2e^{3t}+\frac{t^4}{12}e^{3t}
$$

{{< /details >}}

## Problema 3

**Ecuación de Legendre (4 puntos).** Resuelva

$$
(1-x^2)y''-2xy'+l(l+1)y=0
$$

con una solución de la forma $y=\sum_{n=0}^\infty a_nx^n$.

{{< details "Solución" >}}

El punto $x=0$ es ordinario. Se reemplaza la serie, y el coeficiente de $x^n$
da:

$$
(n+2)(n+1)a_{n+2}-\left[n(n-1)+2n-l(l+1)\right]a_n=0
$$

El corchete es $n(n+1)-l(l+1)=(n-l)(n+l+1)$:

$$
a_{n+2}=-\frac{(l-n)(l+n+1)}{(n+2)(n+1)}\,a_n
$$

Los coeficientes pares dependen de $a_0$ y los impares de $a_1$. La solución
general es $y=a_0y_1+a_1y_2$, con:

$$
y_1=1-\frac{l(l+1)}{2!}x^2+\frac{(l-2)\,l\,(l+1)(l+3)}{4!}x^4-\cdots
$$

$$
y_2=x-\frac{(l-1)(l+2)}{3!}x^3+\frac{(l-3)(l-1)(l+2)(l+4)}{5!}x^5-\cdots
$$

Las dos series convergen para $|x|\lt1$. Si $l$ es un entero no negativo, el
factor $(l-n)$ se anula en $n=l$ y una de las series termina. Ese polinomio, con
la normalización $P_l(1)=1$, es el polinomio de Legendre $P_l(x)$.

{{< /details >}}
