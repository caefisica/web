---
title: "Cálculo I: práctica calificada 1, 2020-I (forma B)"
layout: "exam"
exam: "Práctica calificada 1, forma B"
semester: "2020-I"
original: "https://drive.google.com/file/d/1uZAqg3oggFzIogSgb_ORnf9HBxt5PTSe/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Dada la función

$$
f(x) = \begin{cases} ax^2 + bx + 1, & x \le 1 \\[1ex] 2ax - b, & 1 \lt x \le 2 \\[1ex] x + 1, & x \gt 2 \end{cases}
$$

**a)** (3 puntos) Modele el sistema de ecuaciones que permite calcular el valor
de las constantes $a$ y $b$ para que la función sea continua en $\mathbb{R}$.

**b)** (2 puntos) Determine el valor de las constantes $a$ y $b$, y grafique la
función dada.

{{< details "Solución" >}}

**a)** Cada tramo es un polinomio, así que solo hay que igualar los límites
laterales en $x = 1$ y en $x = 2$:

- En $x = 1$: $a + b + 1 = 2a - b$, es decir, $a - 2b = 1$.
- En $x = 2$: $4a - b = 3$.

$$
\begin{cases} a - 2b = 1 \\[1ex] 4a - b = 3 \end{cases}
$$

**b)** De la segunda ecuación, $b = 4a - 3$. En la primera, $a - 8a + 6 = 1$.
Entonces

$$
a = \frac57, \qquad b = -\frac17
$$

Comprobación: en $x = 1$ los dos lados valen $\dfrac{11}{7}$, y en $x = 2$ los
dos valen 3.

{{< svg src="continua.typ" alt="Gráfica continua de f: parábola hasta (1, 11/7), segmento hasta (2, 3) y recta de pendiente 1 desde ese punto" >}}

{{< /details >}}

## Problema 2

Dada la curva definida implícitamente por

$$
x^3 - 2x^2y^2 + 5x + y - 5 = 0
$$

que pasa por el punto $(3a; b)$, donde

$$
a = \lim_{x \to 0}\left[\frac{1}{\operatorname{sen}^2(x)} - \frac{1}{x^2}\right]
$$

**a)** (3 puntos) Determine las ecuaciones de las rectas tangente y normal a la
curva, según la información dada.

**b)** (2 puntos) Determine el gráfico de las rectas tangente y normal a la
curva dada implícitamente.

{{< details "Solución" >}}

**a)** Primero se calcula $a$. Se separa el límite en dos factores:

$$
\frac{1}{\operatorname{sen}^2 x} - \frac{1}{x^2} = \frac{x + \operatorname{sen} x}{x} \cdot \frac{x - \operatorname{sen} x}{x\operatorname{sen}^2 x}
$$

El primer factor tiende a 2. En el segundo, $x - \operatorname{sen} x \approx
\dfrac{x^3}{6}$ y $x\operatorname{sen}^2 x \approx x^3$, así que tiende a
$\dfrac16$. Entonces $a = \dfrac13$ y el punto tiene $x = 3a = 1$.

Al reemplazar $x = 1$ en la curva queda $2b^2 - b - 1 = 0$, que tiene dos
soluciones: $b = 1$ y $b = -\dfrac12$. La curva pasa por los puntos $(1; 1)$ y
$\left(1; -\dfrac12\right)$.

Se deriva la ecuación de forma implícita:

$$
3x^2 - 4xy^2 - 4x^2y\,y' + 5 + y' = 0 \quad\Longrightarrow\quad y' = \frac{4xy^2 - 3x^2 - 5}{1 - 4x^2y}
$$

**En $(1; 1)$** la pendiente es $y' = \dfrac{-4}{-3} = \dfrac43$:

- Tangente: $y - 1 = \frac43(x - 1)$, es decir, $4x - 3y - 1 = 0$.
- Normal: $y - 1 = -\frac34(x - 1)$, es decir, $3x + 4y - 7 = 0$.

**En $\left(1; -\frac12\right)$** la pendiente es $y' = \dfrac{-7}{3}$:

- Tangente: $y + \frac12 = -\frac73(x - 1)$, es decir, $14x + 6y - 11 = 0$.
- Normal: $y + \frac12 = \frac37(x - 1)$, es decir, $6x - 14y - 13 = 0$.

**b)** La curva y las rectas en los dos puntos:

{{< svg src="implicita.typ" alt="Curva implícita con dos ramas y, en los puntos (1, 1) y (1, -0,5), su recta tangente y su recta normal" >}}

{{< /details >}}

## Problema 3

Un envase cilíndrico debe tener una capacidad (volumen) de $24\pi$ pulgadas
cúbicas. El costo del material utilizado en las partes superior e inferior del
envase es 6 soles por pulgada cuadrada, y el costo del material utilizado en la
parte lateral es 4 soles por pulgada cuadrada.

**a)** (2 puntos) Exprese el costo de fabricación del envase como una función de
su radio.

**b)** (3 puntos) Determine las dimensiones para que el costo sea mínimo y el
costo mínimo. Justifique su resultado con la segunda derivada.

{{< details "Solución" >}}

**a)** Del volumen, $\pi r^2 h = 24\pi$ y $h = \dfrac{24}{r^2}$. El costo suma
las dos tapas y la parte lateral:

$$
C = 6(2\pi r^2) + 4(2\pi r h)
$$

$$
C(r) = 12\pi r^2 + \frac{192\pi}{r}, \qquad r \gt 0
$$

**b)** Se iguala a cero la derivada:

$$
C'(r) = 24\pi r - \frac{192\pi}{r^2} = 0 \quad\Longrightarrow\quad r^3 = 8 \quad\Longrightarrow\quad r = 2
$$

La segunda derivada es

$$
C''(r) = 24\pi + \frac{384\pi}{r^3}
$$

Es positiva para todo $r \gt 0$, así que en $r = 2$ hay un mínimo, y es el
único.

Las dimensiones son $r = 2$ pulgadas y $h = 6$ pulgadas. El costo mínimo es

$$
C(2) = 48\pi + 96\pi = 144\pi \approx 452{,}39\ \text{soles}
$$

{{< /details >}}

## Problema 4

Derive las siguientes funciones:

**a)** (2,5 puntos) La función implícita

$$
y^2 = \frac{y^3 + x^3y}{xy^2 - 2x^2}
$$

**b)** (2,5 puntos) La función

$$
y = \frac{\sqrt[5]{x^3 + 4x^2}\,(2x^2 + 5)^6}{\sqrt[3]{x^2 + 2x}}
$$

{{< details "Solución" >}}

**a)** Para $y \ne 0$ se divide entre $y$ y se quita el denominador:

$$
xy^3 - 2x^2y = y^2 + x^3
$$

Se derivan los dos lados respecto de $x$:

$$
y^3 + 3xy^2y' - 4xy - 2x^2y' = 2yy' + 3x^2
$$

$$
y' = \frac{3x^2 + 4xy - y^3}{3xy^2 - 2x^2 - 2y}
$$

**b)** Conviene la derivación logarítmica:

$$
\ln y = \frac15\ln(x^3 + 4x^2) + 6\ln(2x^2 + 5) - \frac13\ln(x^2 + 2x)
$$

Se deriva y se multiplica por $y$:

$$
y' = y\left[\frac{3x + 8}{5x(x + 4)} + \frac{24x}{2x^2 + 5} - \frac{2(x + 1)}{3x(x + 2)}\right]
$$

donde $y$ es la función dada.

{{< /details >}}
