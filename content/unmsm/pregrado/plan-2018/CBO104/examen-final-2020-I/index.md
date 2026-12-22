---
title: "Cálculo I: examen final 2020-I"
layout: "exam"
exam: "Examen final"
semester: "2020-I"
original: "https://drive.google.com/file/d/1oBV2tY3izMECe-dBrMhDTIR9XvdYHwJZ/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Determine si las siguientes proposiciones son verdaderas (V) o falsas (F), según
corresponda, justificando sus respuestas:

**a)** (2 puntos) La función $f(x) = 3 - \dfrac4x$, con $x \in [1; 4]$, cumple
el teorema del valor medio para $c = 3$.

**b)** (2 puntos) La pendiente de la gráfica de $x\sqrt{y + 1} = y\sqrt{x + 1}$
en el punto $(9b; 3)$ es igual a 1, donde

$$
b = \lim_{x \to 0}\left[\frac{1}{\operatorname{sen}^2(x)} - \frac{1}{x^2}\right]
$$

{{< details "Solución" >}}

**a)** Es **falsa**. La función es continua en $[1; 4]$ y derivable en $\langle
1; 4\rangle$, así que el teorema se aplica. El valor $c$ debe cumplir

$$
f'(c) = \frac{f(4) - f(1)}{4 - 1} = \frac{2 - (-1)}{3} = 1
$$

Como $f'(x) = \dfrac{4}{x^2}$, queda $c^2 = 4$. En el intervalo solo está $c =
2$, no $c = 3$.

**b)** Es **verdadera**. El límite se separa en dos factores:

$$
b = \lim_{x \to 0} \frac{x + \operatorname{sen} x}{x} \cdot \lim_{x \to 0} \frac{x - \operatorname{sen} x}{x\operatorname{sen}^2 x} = 2 \cdot \frac16 = \frac13
$$

El punto es $(3; 3)$, que cumple la ecuación. Se deriva de forma implícita:

$$
\sqrt{y + 1} + \frac{x\,y'}{2\sqrt{y + 1}} = y'\sqrt{x + 1} + \frac{y}{2\sqrt{x + 1}}
$$

En $(3; 3)$ las dos raíces valen 2 y queda $2 + \dfrac34 y' = 2y' + \dfrac34$.
Entonces $y' = 1$.

{{< /details >}}

## Problema 2

Resuelva:

**a)** Si la función $f: \mathbb{R} \to \mathbb{R}$ definida por

$$
f(x) = \begin{cases} \dfrac{\sqrt{-x} - 1}{x + 1}, & \text{si } x \lt -1 \\[2ex] x + a, & \text{si } x \ge -1 \end{cases}
$$

es una función continua, calcule el valor de $a$.

**b)** Si

$$
f(x) = \begin{cases} x^2, & x \ge 0 \\[1ex] x^3, & x \lt 0 \end{cases}
$$

use la definición de derivada para encontrar $f'(0)$.

{{< details "Solución" >}}

**a)** El límite por la izquierda en $x = -1$ se calcula con el conjugado:

$$
\lim_{x \to -1^-} \frac{\sqrt{-x} - 1}{x + 1} = \lim_{x \to -1^-} \frac{-(x + 1)}{(x + 1)(\sqrt{-x} + 1)} = -\frac12
$$

Por la derecha, $f(-1) = a - 1$. La continuidad pide $a - 1 = -\dfrac12$, de
donde $a = \dfrac12$.

**b)** Se calculan las derivadas laterales, con $f(0) = 0$:

$$
f'_+(0) = \lim_{h \to 0^+} \frac{h^2 - 0}{h} = 0, \qquad f'_-(0) = \lim_{h \to 0^-} \frac{h^3 - 0}{h} = 0
$$

Son iguales, así que $f'(0) = 0$.

{{< /details >}}

## Problema 3

(4 puntos) Esboce la gráfica aproximada de una función $f$ que tenga las
siguientes características:

- La primera derivada de $f$ es positiva en $\langle -\infty; 0\rangle \cup
  \langle 1; 3\rangle$.
- La primera derivada de $f$ es negativa en $\langle 0; 1\rangle \cup \langle 3;
  5\rangle \cup \langle 5; +\infty\rangle$.
- La segunda derivada de $f$ es positiva en $\left\langle \frac12;
  2\right\rangle$.
- La segunda derivada de $f$ es negativa en $\left\langle -\infty;
  \frac12\right\rangle \cup \langle 2; 5\rangle \cup \langle 5; +\infty\rangle$.
- La gráfica de la función pasa por los puntos $(0; 3)$, $(1; 0)$ y $(3; 5)$.
- La función tiene una asíntota vertical de ecuación $x = 5$.
- La función tiene una asíntota oblicua izquierda de ecuación $y = x + 4$.

{{< details "Solución" >}}

Se cruza la información de las dos derivadas:

| Intervalo                              | $f$     | Concavidad   |
| -------------------------------------- | ------- | ------------ |
| $\langle -\infty; 0\rangle$            | crece   | hacia abajo  |
| $\left\langle 0; \frac12\right\rangle$ | decrece | hacia abajo  |
| $\left\langle \frac12; 1\right\rangle$ | decrece | hacia arriba |
| $\langle 1; 2\rangle$                  | crece   | hacia arriba |
| $\langle 2; 3\rangle$                  | crece   | hacia abajo  |
| $\langle 3; 5\rangle$                  | decrece | hacia abajo  |
| $\langle 5; +\infty\rangle$            | decrece | hacia abajo  |

Hay máximos locales en $(0; 3)$ y $(3; 5)$, un mínimo local en $(1; 0)$, y
puntos de inflexión en $x = \dfrac12$ y $x = 2$.

Por la izquierda de $x = 5$ la función baja y se curva hacia abajo, así que
tiende a $-\infty$. Por la derecha no puede tender a infinito: una función que
decrece y es cóncava hacia abajo parte de un valor finito. La asíntota vertical
se debe solo a la rama izquierda.

{{< img src="esbozo.png" alt="Esbozo de f: se acerca a la recta y igual a x más 4 por la izquierda, máximo en (0, 3), mínimo en (1, 0), máximo en (3, 5), cae a menos infinito en x igual a 5 y sigue con una rama que baja" >}}

{{< /details >}}

## Problema 4

Resuelva:

**a)** (2 puntos) Dada la función $y = f(x) = \sqrt{1 - \sqrt{1 - x^2}}$, con
$-1 \lt x \lt 1$, encuentre $y'$ e indique su dominio.

**b)** (2 puntos) Sea $g(x) = \sqrt{x} - \dfrac12\ln(x) + 1$, con $x \gt 1$, una
función creciente. Halle la derivada de $g^{-1}$ en $x = e$.

{{< details "Solución" >}}

**a)** Con la regla de la cadena,

$$
y' = \frac{x}{2\sqrt{1 - x^2}\,\sqrt{1 - \sqrt{1 - x^2}}}
$$

El denominador se anula en $x = 0$. Cerca de ese punto $y \approx
\dfrac{|x|}{\sqrt2}$, que tiene un vértice, así que $f$ no es derivable allí. El
dominio de $y'$ es $\langle -1; 0\rangle \cup \langle 0; 1\rangle$.

**b)** Hay que hallar el $x$ con $g(x) = e$. Se prueba $x = e^2$:

$$
g(e^2) = e - \frac12(2) + 1 = e
$$

Entonces $g^{-1}(e) = e^2$. La derivada de $g$ es

$$
g'(x) = \frac{1}{2\sqrt{x}} - \frac{1}{2x}, \qquad g'(e^2) = \frac{1}{2e} - \frac{1}{2e^2} = \frac{e - 1}{2e^2}
$$

La derivada de la inversa es el recíproco:

$$
(g^{-1})'(e) = \frac{1}{g'(e^2)} = \frac{2e^2}{e - 1} \approx 8{,}60
$$

{{< /details >}}

## Problema 5

Un grupo de ingenieros de la empresa REPSOL desea diseñar un tanque para
almacenar gas propano que consta de un cilindro circular recto con extremos
semiesféricos iguales, donde $L$ es el largo del cilindro y $R$ es el radio de
los extremos semiesféricos. El costo por metro cuadrado de los extremos
semiesféricos es el doble del de la parte cilíndrica.

{{< img src="tanque.png" alt="Tanque formado por un cilindro horizontal de largo L con una semiesfera de radio R en cada extremo" >}}

**a)** (2 puntos) Modele la expresión que nos permita determinar el costo del
tanque en función de la longitud de su radio $R$, si la capacidad deseada es
$20\pi\ \text{m}^3$.

**b)** (2 puntos) Determine las dimensiones del tanque que minimizan el costo.

{{< details "Solución" >}}

**a)** Las dos semiesferas forman una esfera de área $4\pi R^2$, y el cilindro
tiene área lateral $2\pi RL$. Si el metro cuadrado de cilindro cuesta 1 unidad,
el costo es

$$
C = 2(4\pi R^2) + 2\pi RL
$$

El volumen total permite despejar $L$:

$$
\frac43\pi R^3 + \pi R^2L = 20\pi \quad\Longrightarrow\quad L = \frac{60 - 4R^3}{3R^2}
$$

Al reemplazar,

$$
C(R) = 8\pi R^2 + \frac{40\pi}{R} - \frac{8\pi R^2}{3} = \frac{16\pi R^2}{3} + \frac{40\pi}{R}
$$

**b)** Se iguala a cero la derivada:

$$
C'(R) = \frac{32\pi R}{3} - \frac{40\pi}{R^2} = 0 \quad\Longrightarrow\quad R^3 = \frac{15}{4}
$$

Como $C''(R) = \dfrac{32\pi}{3} + \dfrac{80\pi}{R^3} \gt 0$, es un mínimo. Las
dimensiones son

$$
R = \frac{\sqrt[3]{30}}{2} \approx 1{,}55\ \text{m}, \qquad L = \frac{15}{R^2} = \frac{60}{\sqrt[3]{900}} \approx 6{,}21\ \text{m}
$$

{{< /details >}}
