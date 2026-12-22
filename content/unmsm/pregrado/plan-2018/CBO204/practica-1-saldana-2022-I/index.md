---
title: "Cálculo II: práctica calificada 1, 2022-I (Saldaña)"
layout: "exam"
exam: "Práctica calificada 1 (Saldaña)"
semester: "2022-I"
author: "jose-saldana-tovar"
original: "https://drive.google.com/file/d/1jeAYCuFxORGVB4sXf6r99-nL1hSNo3Rv/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Integrales inmediatas y cambio de variable. Resuelva:

**a)** (2 puntos) Calcule, con $p \ge 0$ y $a \ne b$:

$$
\int (x-a)^{p-1}(x-b)^{-p-1}\,dx
$$

**b)** (3 puntos) Sea $f$ un polinomio y $p \in \mathbb{R}$. Halle

$$
\int \frac{f(x)}{x^p}\,dx
$$

{{< details "Solución" >}}

**a)** Sea $u = \frac{x-a}{x-b}$. Su derivada es $\frac{a-b}{(x-b)^2}$, así que

$$
\int (x-a)^{p-1}(x-b)^{-p-1}\,dx = \int \left(\frac{x-a}{x-b}\right)^{p-1}\frac{dx}{(x-b)^2} = \frac{1}{a-b}\int u^{p-1}\,du
$$

Si $p > 0$, el resultado es

$$
\frac{1}{p(a-b)}\left(\frac{x-a}{x-b}\right)^p + C
$$

Si $p = 0$, el resultado es

$$
\frac{1}{a-b}\ln\left|\frac{x-a}{x-b}\right| + C
$$

**b)** Sea $f(x) = c_0+c_1x+\dots+c_nx^n$. Entonces $\frac{f(x)}{x^p} = \sum
c_kx^{k-p}$ y se integra término a término.

Si $p$ no es ninguno de los números $1, 2, \dots, n+1$, ningún exponente $k-p$
vale $-1$:

$$
\int \frac{f(x)}{x^p}\,dx = \sum_{k=0}^n\frac{c_k\,x^{k-p+1}}{k-p+1} + C
$$

Si $p$ es uno de esos números, el término con $k = p-1$ es $\frac{c_{p-1}}{x}$ y
su integral es $c_{p-1}\ln|x|$. Los demás términos no cambian.

{{< /details >}}

## Problema 2

Integración por sustitución trigonométrica. Calcule:

**a)** (3 puntos) $\displaystyle \int
\frac{d\theta}{a\cos\theta+b\operatorname{sen}\theta}$

**b)** (2 puntos) $\displaystyle \int \frac{\operatorname{sen}
x}{1+\operatorname{sen} x+\cos x}\,dx$

{{< details "Solución" >}}

**a)** Con $u = \tan\frac{\theta}{2}$, $\cos\theta = \frac{1-u^2}{1+u^2}$,
$\operatorname{sen}\theta = \frac{2u}{1+u^2}$ y $d\theta = \frac{2\,du}{1+u^2}$:

$$
\int \frac{2\,du}{a-au^2+2bu}
$$

Sea $R = \sqrt{a^2+b^2}$. Para $a \ne 0$, el denominador es
$\frac{R^2-(au-b)^2}{a}$. Se obtiene

$$
\int \frac{d\theta}{a\cos\theta+b\operatorname{sen}\theta} = \frac{1}{R}\ln\left|\frac{a\tan\frac{\theta}{2}-b+R}{a\tan\frac{\theta}{2}-b-R}\right| + C
$$

**b)** Se multiplica arriba y abajo por $1+\operatorname{sen} x-\cos x$. El
denominador queda

$$
(1+\operatorname{sen} x)^2-\cos^2 x = 2\operatorname{sen} x\,(1+\operatorname{sen} x)
$$

Al simplificar $\operatorname{sen} x$,

$$
\int \frac{\operatorname{sen} x}{1+\operatorname{sen} x+\cos x}\,dx = \frac{1}{2}\int\left[1-\frac{\cos x}{1+\operatorname{sen} x}\right]dx = \frac{1}{2}\left(x-\ln|1+\operatorname{sen} x|\right) + C
$$

{{< /details >}}

## Problema 3

Integración por partes. Resuelva:

**a)** (2 puntos) Halle $\displaystyle \int e^{\operatorname{sen}
x}\,\frac{x\cos^3 x-\operatorname{sen} x}{\cos^2 x}\,dx$.

**b)** (2 puntos) Si $f''(x) = -af(x)$ y $g''(x) = bg(x)$, donde $a$ y $b$ son
constantes, pruebe que

$$
\int f(x)\,g''(x)\,dx = \frac{b}{a+b}\left(f(x)\,g'(x)-f'(x)\,g'(x)\right)+k
$$

**Nota:** en la fórmula de la parte b) el segundo término debe ser
$f'(x)\,g(x)$, sin derivada en $g$.

{{< details "Solución" >}}

**a)** El integrando es $x\cos x\,e^{\operatorname{sen}
x}-\frac{\operatorname{sen} x}{\cos^2 x}e^{\operatorname{sen} x}$. Se integra
cada término por partes.

Primero, con $u = x$ y $dv = \cos x\,e^{\operatorname{sen} x}\,dx$:

$$
\int x\cos x\,e^{\operatorname{sen} x}\,dx = xe^{\operatorname{sen} x}-\int e^{\operatorname{sen} x}\,dx
$$

Luego, con $u = e^{\operatorname{sen} x}$ y $dv = \frac{\operatorname{sen}
x}{\cos^2 x}\,dx$, es decir, $v = \sec x$:

$$
\int \frac{\operatorname{sen} x}{\cos^2 x}e^{\operatorname{sen} x}\,dx = \sec x\,e^{\operatorname{sen} x}-\int e^{\operatorname{sen} x}\,dx
$$

Al restar, las integrales que quedan se cancelan:

$$
\int e^{\operatorname{sen} x}\,\frac{x\cos^3 x-\operatorname{sen} x}{\cos^2 x}\,dx = e^{\operatorname{sen} x}(x-\sec x) + C
$$

**b)** Sea $I = \int fg''\,dx$, con $b \ne 0$ y $a+b \ne 0$. Por partes dos
veces,

$$
I = fg'-\int f'g'\,dx = fg'-f'g+\int f''g\,dx
$$

Como $f'' = -af$ y $g = \frac{g''}{b}$, la última integral es $-\frac{a}{b}I$.
Entonces

$$
I\left(1+\frac{a}{b}\right) = fg'-f'g \quad\Rightarrow\quad I = \frac{b}{a+b}\left(fg'-f'g\right)+k
$$

{{< /details >}}

## Problema 4

(3 puntos) Integración de funciones irracionales. Halle

$$
\int \frac{\cos x\,\operatorname{sen}^7 x}{(\operatorname{sen}^2 x+\cos^2 x+\operatorname{sen}^4 x)^{3/2}}\,dx
$$

{{< details "Solución" >}}

El paréntesis es $1+\operatorname{sen}^4 x$. Con $u = 1+\operatorname{sen}^4 x$
se tiene $du = 4\operatorname{sen}^3 x\cos x\,dx$ y $\operatorname{sen}^4 x =
u-1$:

$$
\frac{1}{4}\int \frac{u-1}{u^{3/2}}\,du = \frac{1}{4}\left(2\sqrt{u}+\frac{2}{\sqrt{u}}\right) + C = \frac{u+1}{2\sqrt{u}} + C
$$

$$
\int \frac{\cos x\,\operatorname{sen}^7 x}{(1+\operatorname{sen}^4 x)^{3/2}}\,dx = \frac{2+\operatorname{sen}^4 x}{2\sqrt{1+\operatorname{sen}^4 x}} + C
$$

{{< /details >}}

## Problema 5

(3 puntos) Calcule

$$
\int \sum_{k=1}^n\operatorname{sen}(x)\operatorname{sen}(kx)\,dx
$$

{{< details "Solución" >}}

Cada producto se escribe como diferencia de cosenos:

$$
\operatorname{sen} x\,\operatorname{sen} kx = \frac{1}{2}\left[\cos(k-1)x-\cos(k+1)x\right]
$$

Al sumar desde $k = 1$ hasta $n$ casi todos los términos se cancelan. Quedan los
dos primeros y los dos últimos:

$$
\sum_{k=1}^n\operatorname{sen} x\,\operatorname{sen} kx = \frac{1}{2}\left[1+\cos x-\cos nx-\cos(n+1)x\right]
$$

La integral es

$$
\frac{1}{2}\left[x+\operatorname{sen} x-\frac{\operatorname{sen} nx}{n}-\frac{\operatorname{sen}(n+1)x}{n+1}\right] + C
$$

{{< /details >}}
