---
title: "Cálculo II: práctica calificada 2, 2021-0 (Sotelo)"
layout: "exam"
exam: "Práctica calificada 2 (Sotelo)"
semester: "2021-0"
author: "alfredo-sotelo-pejerrey"
original: "https://drive.google.com/file/d/1CwxxP4zI7NK2Cqtl7y2Z1QLhlXljkqu_/view"
date: 2026-12-22
draft: false
math: true
---

Cada pregunta vale 4 puntos.

## Problema 1

Si

$$
\int_c^x t f(t)\,dt = \operatorname{sen} x - x\cos x - \frac{x^2}{2}
$$

calcule $f(x)$ y un valor de la constante $c$.

{{< details "Solución" >}}

Se derivan los dos lados. Por el teorema fundamental del cálculo,

$$
x f(x) = \cos x - \cos x + x\operatorname{sen} x - x = x\operatorname{sen} x - x
$$

$$
f(x) = \operatorname{sen} x - 1
$$

Para hallar $c$ se evalúa en $x = c$, donde la integral es cero:

$$
\operatorname{sen} c - c\cos c - \frac{c^2}{2} = 0
$$

Un valor que la cumple es $c = 0$.

{{< /details >}}

## Problema 2

**a)** Esboce la región limitada por las curvas $y = x^3+3x^2+2$, $y =
x^3+6x^2-25$.

**b)** Calcule el área de la región limitada por las curvas de la parte a).

{{< details "Solución" >}}

**a)** Las curvas se cortan donde $x^3+3x^2+2 = x^3+6x^2-25$, es decir, $3x^2 =
27$. Los puntos son $(-3, 2)$ y $(3, 56)$. Entre ellos la primera curva está
arriba: en $x = 0$ vale 2 y la otra vale $-25$.

{{< svg src="region.typ" alt="Las dos curvas cúbicas y la región sombreada entre x = -3 y x = 3. Las curvas se cortan en (-3, 2) y (3, 56)." >}}

**b)** El área es la integral de la diferencia:

$$
A = \int_{-3}^{3}(27 - 3x^2)\,dx = \left[27x - x^3\right]_{-3}^{3} = 54 + 54 = 108
$$

{{< /details >}}

## Problema 3

Calcule las áreas de las figuras curvilíneas formadas por la intersección de la
elipse $\dfrac{x^2}{4}+y^2 = 1$ y la hipérbola $\dfrac{x^2}{2}-y^2 = 1$.

{{< details "Solución" >}}

Al sumar las ecuaciones queda $\frac{3x^2}{4} = 2$. Entonces $x^2 = \frac{8}{3}$
e $y^2 = \frac{1}{3}$. La hipérbola divide la elipse en tres figuras: una
central y dos laterales iguales.

{{< svg src="elipse.typ" alt="Elipse cortada por las dos ramas de la hipérbola. Quedan una figura central y dos figuras laterales iguales, a la derecha y a la izquierda." >}}

**Figura lateral.** Se integra en $y$, desde la hipérbola $x =
\sqrt{2}\sqrt{1+y^2}$ hasta la elipse $x = 2\sqrt{1-y^2}$. Con $h =
\frac{1}{\sqrt{3}}$ y la simetría respecto del eje $X$:

$$
A_1 = 2\int_0^{h}\left[2\sqrt{1-y^2} - \sqrt{2}\sqrt{1+y^2}\right]dy
$$

Las dos integrales son

$$
2\int_0^h\sqrt{1-y^2}\,dy = \arcsin h + h\sqrt{1-h^2} = \arcsin\frac{1}{\sqrt{3}} + \frac{\sqrt{2}}{3}
$$

$$
\sqrt{2}\int_0^h\sqrt{1+y^2}\,dy = \frac{\sqrt{2}}{2}\left[h\sqrt{1+h^2} + \ln\left(h+\sqrt{1+h^2}\right)\right] = \frac{\sqrt{2}}{3} + \frac{\sqrt{2}}{4}\ln 3
$$

Los términos $\frac{\sqrt{2}}{3}$ se cancelan:

$$
A_1 = 2\arcsin\frac{1}{\sqrt{3}} - \frac{\sqrt{2}}{2}\ln 3 \approx 0{,}454
$$

**Figura central.** El área de la elipse es $\pi\cdot 2\cdot 1 = 2\pi$:

$$
A_2 = 2\pi - 2A_1 = 2\pi - 4\arcsin\frac{1}{\sqrt{3}} + \sqrt{2}\ln 3 \approx 5{,}375
$$

{{< /details >}}

## Problema 4

Halle el volumen engendrado por el área menor comprendida entre las curvas
$x^2+y^2 = 25$ y $3x^2 = 16y$ al girar alrededor del eje $X$.

{{< details "Solución" >}}

Al reemplazar $x^2 = \frac{16y}{3}$ en la circunferencia queda $3y^2+16y-75 =
0$, cuya raíz positiva es $y = 3$. Las curvas se cortan en $(\pm 4, 3)$.

La región menor está encima de la parábola y debajo de la circunferencia. Por el
método de los anillos y la simetría,

$$
V = 2\pi\int_0^4\left[(25-x^2) - \left(\frac{3x^2}{16}\right)^2\right]dx = 2\pi\left[25x - \frac{x^3}{3} - \frac{9x^5}{1280}\right]_0^4
$$

$$
V = 2\pi\left(100 - \frac{64}{3} - \frac{36}{5}\right) = \frac{2144\pi}{15} \approx 449
$$

{{< /details >}}

## Problema 5

Halle el área de la superficie del tronco engendrado por la rotación del círculo
$x^2+(y-b)^2 = a^2$ alrededor del eje $X$ ($b > a$).

{{< details "Solución" >}}

La superficie es un toro. La circunferencia se parametriza con

$$
x = a\cos t, \qquad y = b + a\operatorname{sen} t, \qquad 0 \le t \le 2\pi
$$

El elemento de arco es $ds = a\,dt$. El área de la superficie de revolución es

$$
S = \int 2\pi y\,ds = 2\pi a\int_0^{2\pi}(b + a\operatorname{sen} t)\,dt = 2\pi a\cdot 2\pi b = 4\pi^2ab
$$

{{< /details >}}
