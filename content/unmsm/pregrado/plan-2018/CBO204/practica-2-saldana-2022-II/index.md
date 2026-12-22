---
title: "Cálculo II: práctica calificada 2, 2022-II (Saldaña)"
layout: "exam"
exam: "Práctica calificada 2 (Saldaña)"
semester: "2022-II"
author: "jose-saldana-tovar"
original: "https://drive.google.com/file/d/1b6SUR4JhJOajloJl1yVGNL5-tf8Y-EN8/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Integral indefinida. Calcule:

**a)** (3 puntos) $\displaystyle \int \frac{dx}{(x^2\cos^2 a+x\operatorname{sen}
2a+1)^{3/2}}$

**b)** (3 puntos) $\displaystyle \int
\frac{x+\sqrt{1-x^2}}{1-x\sqrt{1-x^2}}\,dx$

{{< details "Solución" >}}

**a)** Se completa el cuadrado, con $\operatorname{sen} 2a = 2\operatorname{sen}
a\cos a$ y $\cos a \ne 0$:

$$
x^2\cos^2 a+x\operatorname{sen} 2a+1 = (x\cos a+\operatorname{sen} a)^2+\cos^2 a
$$

Sea $u = x\cos a+\operatorname{sen} a$, con $dx = \frac{du}{\cos a}$. Se usa

$$
\int \frac{du}{(u^2+m^2)^{3/2}} = \frac{u}{m^2\sqrt{u^2+m^2}}
$$

con $m^2 = \cos^2 a$:

$$
\int \frac{dx}{(x^2\cos^2 a+x\operatorname{sen} 2a+1)^{3/2}} = \frac{x\cos a+\operatorname{sen} a}{\cos^3 a\,\sqrt{x^2\cos^2 a+x\operatorname{sen} 2a+1}} + C
$$

**b)** Sea $x = \operatorname{sen}\theta$ y luego $t = \tan\theta =
\frac{x}{\sqrt{1-x^2}}$. Al dividir arriba y abajo entre $\cos^2\theta$ queda

$$
\int \frac{(\operatorname{sen}\theta+\cos\theta)\cos\theta}{1-\operatorname{sen}\theta\cos\theta}\,d\theta = \int \frac{t+1}{(t^2-t+1)(t^2+1)}\,dt
$$

Las fracciones parciales son

$$
\frac{t+1}{(t^2-t+1)(t^2+1)} = \frac{t-1}{t^2+1}+\frac{2-t}{t^2-t+1}
$$

Se integra cada una:

$$
\frac{1}{2}\ln\frac{t^2+1}{t^2-t+1}-\arctan t+\sqrt{3}\arctan\frac{2t-1}{\sqrt{3}}
$$

Como $\frac{t^2-t+1}{t^2+1} = 1-\operatorname{sen}\theta\cos\theta$, al volver a
$x$ se obtiene

$$
\sqrt{3}\arctan\frac{2x-\sqrt{1-x^2}}{\sqrt{3}\sqrt{1-x^2}}-\frac{1}{2}\ln\left(1-x\sqrt{1-x^2}\right)-\arcsin x + C
$$

{{< /details >}}

## Problema 2

Aplicaciones de la integral indefinida. Resuelva:

**a)** (3 puntos) **Dinámica de epidemias.** Un modelo simple de propagación de
epidemias se obtiene cuando se supone que la rapidez de contagio entre la
población es directamente proporcional al número de individuos contagiados
multiplicado por el número de individuos no contagiados. Halle la solución
general de esta ecuación.

**b)** (2 puntos) **Crecimiento poblacional.** La población $P$ de una comunidad
crece con una tasa que es proporcional a la población en cualquier tiempo $t$.
Si su población inicial es 5000 y aumenta 35 % en 10 años, ¿cuál será la
población al cabo de 30 años?

**c)** (3 puntos) **Mezclas.** Un gran tanque está parcialmente lleno con 100
galones de fluido en los que se disolvieron 10 libras de sal. La salmuera tiene
$\frac{1}{2}$ de sal por galón, que entra al tanque a razón de 6 gal/min. La
solución bien mezclada sale del tanque a razón de 4 gal/min. Determine la
cantidad de libras de sal que hay en el tanque después de 30 minutos.

**Nota:** en la parte c) falta la unidad. Se entiende $\frac{1}{2}$ libra de sal
por galón.

{{< details "Solución" >}}

**a)** Sea $N$ la población total, constante, y $x(t)$ el número de contagiados.
El modelo es

$$
\frac{dx}{dt} = kx(N-x)
$$

Se separan las variables y se usan fracciones parciales:

$$
\frac{1}{N}\int\left[\frac{1}{x}+\frac{1}{N-x}\right]dx = \int k\,dt \quad\Rightarrow\quad \ln\frac{x}{N-x} = kNt+C_1
$$

Al despejar $x$, con $C = e^{-C_1}$,

$$
x(t) = \frac{N}{1+Ce^{-kNt}}
$$

Las soluciones constantes $x = 0$ y $x = N$ también cumplen la ecuación.

**b)** La solución de $\frac{dP}{dt} = kP$ es $P = 5000\,e^{kt}$. En 10 años el
factor es $e^{10k} = 1{,}35$. En 30 años el factor es $(1{,}35)^3$:

$$
P(30) = 5000\,(1{,}35)^3 \approx 12\,302
$$

**c)** Entran 6 galones y salen 4 cada minuto, así que el volumen es $100+2t$.
Sea $A$ la cantidad de sal en libras:

$$
\frac{dA}{dt} = 6\cdot\frac{1}{2}-\frac{4A}{100+2t} = 3-\frac{2A}{50+t}
$$

Al multiplicar por $(50+t)^2$ el lado izquierdo se vuelve una derivada:

$$
\frac{d}{dt}\left[(50+t)^2A\right] = 3(50+t)^2 \quad\Rightarrow\quad A = 50+t+\frac{C}{(50+t)^2}
$$

Con $A(0) = 10$ se obtiene $C = -100\,000$. A los 30 minutos,

$$
A(30) = 80-\frac{100\,000}{6400} \approx 64{,}4\ \text{libras}
$$

{{< /details >}}

## Problema 3

(3 puntos) Considere el intervalo $[1, 3]$ y la función $f: [1, 3] \to
\mathbb{R}$, $f(x) = \dfrac{x^2}{3}$. Calcule, usando sumas de Riemann, el valor
de $\displaystyle\int_1^3f(x)\,dx$.

{{< details "Solución" >}}

Se divide $[1, 3]$ en $n$ partes iguales, con $\Delta x = \frac{2}{n}$ y $x_i =
1+\frac{2i}{n}$:

$$
S_n = \sum_{i=1}^n\frac{1}{3}\left(1+\frac{2i}{n}\right)^2\frac{2}{n} = \frac{2}{3n}\sum_{i=1}^n\left(1+\frac{4i}{n}+\frac{4i^2}{n^2}\right)
$$

Con las fórmulas de $\sum i$ y $\sum i^2$,

$$
S_n = \frac{2}{3}\left[1+\frac{2(n+1)}{n}+\frac{2(n+1)(2n+1)}{3n^2}\right]
$$

$$
\int_1^3\frac{x^2}{3}\,dx = \lim_{n\to\infty}S_n = \frac{2}{3}\left(1+2+\frac{4}{3}\right) = \frac{26}{9}
$$

{{< /details >}}

## Problema 4

(3 puntos) Demuestre que si $f: [a, b] \to \mathbb{R}$ es una función acotada y
$P_2$ es una partición más fina que $P_1$, entonces $L(f, P_1) \le L(f, P_2)$.

{{< details "Solución" >}}

$P_2$ se obtiene de $P_1$ al agregar un número finito de puntos. Basta probar la
desigualdad cuando se agrega uno solo; luego se repite el paso.

Sea $c$ el punto nuevo, con $x_{k-1} \lt c \lt x_k$. Se definen los ínfimos

$$
m_k = \inf_{[x_{k-1},x_k]}f, \qquad m' = \inf_{[x_{k-1},c]}f, \qquad m'' = \inf_{[c,x_k]}f
$$

Existen porque $f$ es acotada. El ínfimo en una parte del intervalo no puede ser
menor que el del intervalo completo: $m' \ge m_k$ y $m'' \ge m_k$.

Las dos sumas inferiores solo difieren en ese intervalo:

$$
L(f, P_1\cup\{c\})-L(f, P_1) = m'(c-x_{k-1})+m''(x_k-c)-m_k(x_k-x_{k-1})
$$

Como $x_k-x_{k-1} = (c-x_{k-1})+(x_k-c)$, la diferencia es

$$
(m'-m_k)(c-x_{k-1})+(m''-m_k)(x_k-c) \ge 0
$$

Entonces la suma inferior no disminuye con cada punto agregado, y $L(f, P_1) \le
L(f, P_2)$.

{{< /details >}}
