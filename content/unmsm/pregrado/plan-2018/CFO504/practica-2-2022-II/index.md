---
title: "Física Matemática III: segunda práctica 2022-II"
layout: "exam"
exam: "Segunda práctica calificada"
semester: "2022-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1LRwvmOym4NNfkjy_gpQlGAx4rUrIea7U/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Problema de Sturm-Liouville.** Halle todos los valores propios y soluciones
propias del siguiente problema de contorno:

$$
y'' + \frac{2}{x}\,y' + \lambda y = 0
$$

con condiciones de contorno en el intervalo $(0, l)$: $y(x)$ acotada para $x \to
+0$; $y(l) = 0$.

{{< details "Solución" >}}

Con $y = v/x$ la ecuación se reduce a $v'' + \lambda v = 0$. Para que $y$ sea
acotada en $x = 0$ se necesita $v(0) = 0$, y la otra condición da $v(l) = 0$.

Si $\lambda \le 0$ solo existe la solución nula. Si $\lambda = k^2 > 0$,
entonces $v = \operatorname{sen}kx$ con $\operatorname{sen}kl = 0$. Por lo
tanto,

$$
\lambda_n = \left(\frac{n\pi}{l}\right)^2, \qquad
y_n(x) = \frac{1}{x}\operatorname{sen}\frac{n\pi x}{l}, \qquad n = 1, 2, 3, \ldots
$$

{{< /details >}}

## Problema 2

**Problema de Sturm-Liouville.** Halle todos los valores propios y soluciones
propias del siguiente problema de contorno:

$$
y'' + \frac{2}{x}\,y' + \lambda y = 0
$$

con condiciones de contorno:

a) $y(x)$ es acotada para $x \to +0$;

b) $y'(l) + Hy(l) = 0$ (donde $H > 0$, $Hl \neq 1$).

¿Es el sistema de funciones propias de este problema de contorno, ortogonal en
el intervalo $(0, l)$? Si la respuesta es afirmativa, ¿con qué peso?

{{< details "Solución" >}}

Otra vez $y = v/x$, con $v'' + \lambda v = 0$ y $v(0) = 0$. La condición en $x =
l$ se convierte en

$$
v'(l) = \left(\frac{1}{l} - H\right)v(l)
$$

Al multiplicar la ecuación original por $x^2y$ e integrar se obtiene

$$
\lambda\int_0^lx^2y^2\,dx = \int_0^lx^2y'^2\,dx + Hl^2y(l)^2
$$

Como $H > 0$, no hay valores propios negativos ni nulos. Con $\lambda = k^2$ y
$v = \operatorname{sen}kx$,

$$
\tan k_nl = \frac{k_nl}{1-Hl}, \qquad \lambda_n = k_n^2, \qquad
y_n(x) = \frac{\operatorname{sen}k_nx}{x}
$$

donde $k_n$ son las raíces positivas de la ecuación.

La ecuación en forma autoadjunta es $(x^2y')' + \lambda x^2y = 0$. Las funciones
propias son ortogonales en $(0, l)$ con peso $x^2$:

$$
\int_0^lx^2\,y_n\,y_m\,dx = 0, \qquad n \neq m
$$

{{< /details >}}

## Problema 3

**Funciones de Bessel.** Demuestre la siguiente propiedad de la función de
Bessel:

$$
\frac{d}{dx}\left(x^\nu J_\nu(x)\right) = x^\nu J_{\nu-1}(x)
$$

{{< details "Solución" >}}

La serie de $J_\nu$ multiplicada por $x^\nu$ es

$$
x^\nu J_\nu(x) = \sum_{m=0}^{\infty}\frac{(-1)^m\,x^{2m+2\nu}}{2^{2m+\nu}\,m!\,\Gamma(m+\nu+1)}
$$

Se deriva término a término y se usa $\Gamma(m+\nu+1) = (m+\nu)\,\Gamma(m+\nu)$:

$$
\frac{d}{dx}\left(x^\nu J_\nu\right)
= \sum_{m=0}^{\infty}\frac{(-1)^m\,2(m+\nu)\,x^{2m+2\nu-1}}{2^{2m+\nu}\,m!\,\Gamma(m+\nu+1)}
= x^\nu\sum_{m=0}^{\infty}\frac{(-1)^m}{m!\,\Gamma(m+\nu)}\left(\frac{x}{2}\right)^{2m+\nu-1}
$$

La última suma es $J_{\nu-1}(x)$.

{{< /details >}}

## Problema 4

**Funciones de Bessel.** Demuestre la siguiente propiedad de la función de
Bessel:

$$
J_{\nu+1}(x) = \frac{\nu}{x}\,J_\nu(x) - J'_\nu(x)
$$

{{< details "Solución" >}}

Se deriva la serie de $x^{-\nu}J_\nu$. El término $m = 0$ es constante y
desaparece:

$$
\frac{d}{dx}\left(x^{-\nu}J_\nu\right)
= \sum_{m=1}^{\infty}\frac{(-1)^m\,2m\,x^{2m-1}}{2^{2m+\nu}\,m!\,\Gamma(m+\nu+1)}
$$

Con $m = s+1$,

$$
\frac{d}{dx}\left(x^{-\nu}J_\nu\right)
= -x^{-\nu}\sum_{s=0}^{\infty}\frac{(-1)^s}{s!\,\Gamma(s+\nu+2)}\left(\frac{x}{2}\right)^{2s+\nu+1}
= -x^{-\nu}J_{\nu+1}
$$

La derivada del producto también es $x^{-\nu}J'_\nu - \nu x^{-\nu-1}J_\nu$. Al
igualar y multiplicar por $-x^\nu$ se obtiene la propiedad.

{{< /details >}}

## Problema 5

**Polinomios de Legendre.** Demuestre la identidad:

$$
(1-x)\left[P'_n(x) + P'_{n+1}(x)\right] = (n+1)\left[P_n(x) - P_{n+1}(x)\right]
$$

{{< details "Solución" >}}

Partimos de dos relaciones de recurrencia conocidas, que salen de la función
generatriz:

$$
P'_{n+1} - xP'_n = (n+1)P_n
$$

$$
xP'_{n+1} - P'_n = (n+1)P_{n+1}
$$

Al restar la segunda de la primera,

$$
(1-x)P'_{n+1} + (1-x)P'_n = (n+1)\left[P_n - P_{n+1}\right]
$$

que es la identidad pedida.

{{< /details >}}

## Problema 6

**Polinomios de Legendre.** Mostrar que la función $u =
\operatorname{sen}^{1/2}\vartheta\,P_n(\cos\vartheta)$ satisface la ecuación:

$$
\frac{d^2u}{d\vartheta^2} + \left[(n+1/2)^2 + \frac{1}{4\operatorname{sen}^2\vartheta}\right]u = 0
$$

{{< details "Solución" >}}

En la variable $\vartheta$, $P = P_n(\cos\vartheta)$ cumple la ecuación de
Legendre

$$
P'' + \cot\vartheta\,P' + n(n+1)P = 0
$$

Con $s = \operatorname{sen}^{1/2}\vartheta$ se tiene $s' =
\frac{1}{2}\cot\vartheta\,s$ y

$$
s'' = \left(\frac{1}{4}\cot^2\vartheta - \frac{1}{2\operatorname{sen}^2\vartheta}\right)s
= \left(-\frac{1}{4} - \frac{1}{4\operatorname{sen}^2\vartheta}\right)s
$$

Entonces

$$
u'' = sP'' + 2s'P' + s''P = s\left(P'' + \cot\vartheta\,P'\right) + s''P
= -\left[n(n+1) + \frac{1}{4} + \frac{1}{4\operatorname{sen}^2\vartheta}\right]u
$$

y $n(n+1)+\frac{1}{4} = (n+1/2)^2$, que da la ecuación pedida.

{{< /details >}}
