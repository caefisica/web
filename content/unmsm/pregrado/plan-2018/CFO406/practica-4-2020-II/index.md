---
title: "Física Matemática II: práctica calificada 4, 2020-II"
layout: "exam"
exam: "Práctica calificada 4"
semester: "2020-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1AWIFX3zNH0f-svHsJpeRUfyGilb0cbXJ/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(6-7 puntos) A través del método de separación de variables, determine la
solución $u(x,t)$ para el siguiente problema:

a) Ecuación de onda:

$$
\begin{aligned} &\frac{\partial^2u}{\partial t^2} = a^2\frac{\partial^2u}{\partial x^2}, & & 0<x<L,\ t>0\\ &u(0,t) = u(L,t) = 0, & & t>0\\ &u(x,0) = f(x), & & 0<x<L\\ &\frac{\partial u(x,0)}{\partial t} = 0, & & 0<x<L \end{aligned}
$$

b) Ecuación de Laplace:

$$
\begin{aligned} &\frac{\partial^2u}{\partial x^2} = -\frac{\partial^2u}{\partial y^2}, & & 0<x<1,\ 0<y<1\\ &u(0,y) = u(1,y) = u(x,0) = 0\\ &u(x,1) = u_1 = f(y), & & 0<x<L \end{aligned}
$$

**Nota:** en la última condición de b) la hoja dice $f(y)$ y $0<x<L$. En el
borde $y=1$ el dato solo puede depender de $x$, y el ancho del cuadrado es 1. Se
resuelve con $u(x,1) = f(x)$, $0<x<1$, y luego con $u_1$ constante.

{{< details "Solución" >}}

a) Con $u = X(x)T(t)$ se separa la ecuación:

$$
\frac{T''}{a^2T} = \frac{X''}{X} = -\lambda
$$

Los extremos fijos exigen $X(0)=X(L)=0$, que da $\lambda_n = (n\pi/L)^2$ y
$X_n = \operatorname{sen}(n\pi x/L)$. La velocidad inicial nula deja solo el
coseno en $T$. Entonces

$$
u(x,t) = \sum_{n=1}^\infty A_n\cos\frac{n\pi at}{L}\operatorname{sen}\frac{n\pi x}{L}, \qquad A_n = \frac2L\int_0^Lf(x)\operatorname{sen}\frac{n\pi x}{L}\,dx
$$

b) Con $u = X(x)Y(y)$:

$$
\frac{X''}{X} = -\frac{Y''}{Y} = -\lambda
$$

Los bordes $x=0$ y $x=1$ dan $X_n = \operatorname{sen}(n\pi x)$. El borde $y=0$
da $Y_n = \operatorname{senh}(n\pi y)$. La suma es

$$
u(x,y) = \sum_{n=1}^\infty B_n\operatorname{sen}(n\pi x)\operatorname{senh}(n\pi y)
$$

El borde $y=1$ fija los coeficientes:

$$
B_n = \frac{2}{\operatorname{senh}(n\pi)}\int_0^1f(x)\operatorname{sen}(n\pi x)\,dx
$$

Si $u_1$ es constante, la integral vale $2u_1/(n\pi)$ para $n$ impar y cero para
$n$ par:

$$
u(x,y) = \frac{4u_1}{\pi}\sum_{n\ \text{impar}}\frac{\operatorname{sen}(n\pi x)}{n}\,\frac{\operatorname{senh}(n\pi y)}{\operatorname{senh}(n\pi)}
$$

{{< /details >}}

## Problema 2

(7 puntos) Utilizando la serie compleja de Fourier, encuentre la solución de la
siguiente ecuación diferencial:

a) $Q''(t)+Q'(t)+4Q(t) = \operatorname{sen}(t)+\cos(2t)$

{{< details "Solución" >}}

El lado derecho tiene solo cuatro términos en su serie compleja:

$$
\operatorname{sen} t+\cos2t = \frac{e^{it}-e^{-it}}{2i}+\frac{e^{2it}+e^{-2it}}{2}
$$

Se propone $Q_p = \sum_nc_ne^{int}$. Cada término cumple $(4-n^2+in)c_n = f_n$,
donde $f_n$ es el coeficiente del lado derecho:

$$
c_1 = \frac{1}{2i(3+i)}, \qquad c_2 = \frac{1}{2(2i)}, \qquad c_{-n} = c_n^\ast
$$

Al sumar cada par de conjugados:

$$
Q_p(t) = \frac{3\operatorname{sen} t-\cos t}{10}+\frac12\operatorname{sen}2t
$$

A esta solución periódica se le suma la de la ecuación homogénea, con raíces
$-\frac12\pm i\frac{\sqrt{15}}{2}$:

$$
Q(t) = e^{-t/2}\left(A\cos\frac{\sqrt{15}\,t}{2}+B\operatorname{sen}\frac{\sqrt{15}\,t}{2}\right)+Q_p(t)
$$

El primer sumando decae con el tiempo y queda solo $Q_p$.

{{< /details >}}
