---
title: "Física Matemática II: examen parcial 2020-II"
layout: "exam"
exam: "Examen parcial"
semester: "2020-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1vLwxVUhT1Df__NsVQCgAUpkrYT_yFuvg/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(1-1-2 puntos) Sea $\vec r(t) = (t, 2t^2, 4t^2)$ el vector posición de una
partícula (en centímetros) en un tiempo $t$ (en segundos), donde $t\in[0,10]$.
Encontrar:

a) La velocidad y la aceleración después de los dos primeros segundos.

b) Para el intervalo de tiempo establecido, graficar la velocidad y aceleración
en función del tiempo.

c) Interpretar las dos gráficas realizadas.

{{< details "Solución" >}}

a) Se deriva dos veces:

$$
\vec v = (1, 4t, 8t), \qquad \vec a = (0, 4, 8)
$$

En $t=2$ s:

$$
\begin{aligned} \vec v(2) &= (1, 8, 16)\ \text{cm/s}, & |\vec v| &= \sqrt{321} = 17{,}92\ \text{cm/s}\\ \vec a(2) &= (0, 4, 8)\ \text{cm/s}^2, & |\vec a| &= 4\sqrt5 = 8{,}94\ \text{cm/s}^2 \end{aligned}
$$

b) El módulo de la velocidad es $|\vec v| = \sqrt{1+80t^2}$:

{{< svg src="graficas.typ" alt="Dos gráficas de 0 a 10 s. En la primera, la componente x de la velocidad es constante y vale 1, y las componentes y y z crecen en línea recta hasta 40 y 80 cm/s. En la segunda, las componentes de la aceleración son constantes: 0, 4 y 8 cm/s²" >}}

c) La aceleración es constante, así que sus gráficas son rectas horizontales y
las de la velocidad son rectas cuya pendiente es la componente de $\vec a$. En
$x$ el movimiento es uniforme. En $y$ y en $z$ es uniformemente acelerado. El
módulo $|\vec v|$ empieza en 1 cm/s y se acerca pronto a la recta
$\sqrt{80}\,t$. La trayectoria es una parábola en el plano $z=2y$.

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

a) Por el teorema de Green, el integrando de área es $6-3 = 3$. El triángulo
tiene base 3 y altura 5:

$$
\int_C3y\,dx+6x\,dy = 3\cdot\frac{3\cdot5}{2} = 22{,}5
$$

b) Se cierra la superficie con el disco $x^2+y^2\le4$ en $z=0$. En ese disco
$\vec F\cdot(-\vec k) = -z = 0$, así que no aporta flujo. Como
$\vec\nabla\cdot\vec F = 3$,

$$
\iint_S\vec F\cdot\vec n\,dS = 3\int_0^{2\pi}\!\!\int_0^2(4-r^2)\,r\,dr\,d\theta = 3(8\pi) = 24\pi
$$

La normal $\vec n$ apunta hacia afuera del sólido.

{{< /details >}}

## Problema 3

(1-1-1-1 punto) Identifique las funciones que son analíticas:

a) $f(z) = z^3+3i$

b) $f(z) = (z+2i)^2-1$

c) $f(z) = \dfrac{z+1}{z+4}$

d) $f(z) = \dfrac{z+i}{z-i}$

{{< details "Solución" >}}

a) y b) son polinomios en $z$. Son analíticas en todo el plano.

c) Es un cociente de polinomios. Es analítica salvo donde se anula el
denominador, $z=-4$, que es un polo simple.

d) Es analítica salvo en $z=i$, otro polo simple.

{{< /details >}}

## Problema 4

(4 puntos) Calcular el valor de la integral:

$$
\int_C(z-z_0)^n\,dz
$$

donde $n$ es un número entero y $C$ es el círculo con centro en $z_0$ y radio
$r$ descrito en dirección antihoraria.

{{< details "Solución" >}}

Se parametriza $z = z_0+re^{i\theta}$, $dz = ire^{i\theta}d\theta$:

$$
\int_C(z-z_0)^n\,dz = ir^{n+1}\int_0^{2\pi}e^{i(n+1)\theta}\,d\theta
$$

Si $n\ne-1$, la exponencial recorre vueltas completas y la integral es cero. Si
$n=-1$, el integrando es 1:

$$
\int_C(z-z_0)^n\,dz = \begin{cases}2\pi i, & n=-1\\ 0, & n\ne-1\end{cases}
$$

El resultado no depende del radio.

{{< /details >}}

## Problema 5

(4 puntos) Evaluar:

$$
\int_C\frac{z^2-2z}{(z+1)^2(z^2+4)}\,dz
$$

donde $C$ es el círculo $|z|=10$.

{{< details "Solución" >}}

Los polos son $z=-1$ (doble) y $z=\pm2i$ (simples). Todos están dentro del
círculo.

$$
\begin{aligned} \operatorname*{Res}_{z=-1} &= \frac{d}{dz}\frac{z^2-2z}{z^2+4}\bigg|_{-1} = \frac{(-4)(5)-(3)(-2)}{25} = -\frac{14}{25}\\ \operatorname*{Res}_{z=2i} &= \frac{-4-4i}{(1+2i)^2\,4i} = \frac{1+i}{4+3i} = \frac{7+i}{25}\\ \operatorname*{Res}_{z=-2i} &= \frac{7-i}{25} \end{aligned}
$$

La suma es $(-14+7+7)/25 = 0$, y la integral vale 0.

Se puede comprobar sin residuos: en $|z|=R$ el integrando decrece como $1/R^2$ y
la longitud crece como $R$. La integral no cambia al agrandar el círculo, así
que debe ser cero.

{{< /details >}}
