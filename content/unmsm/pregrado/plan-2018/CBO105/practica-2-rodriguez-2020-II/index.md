---
title: "Matemática Básica: práctica calificada 2, 2020-II (Rodríguez)"
layout: "exam"
exam: "Práctica calificada 2 (Rodríguez)"
semester: "2020-II"
author: "renzo-emerson-rodriguez-calderon"
original: "https://drive.google.com/file/d/1h9fE550Gi7gMQh-VGFaqDFsmbpH6BX6l/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 120 minutos. Las respuestas sin la debida justificación se califican
con puntuación nula.

## Problema 1

(3 puntos) Calcule el polinomio de cuarto grado con coeficientes racionales que
tiene como una de sus raíces a $i\sqrt3 + \sqrt5$.

{{< details "Solución" >}}

Sea $x = \sqrt5 + i\sqrt3$. Se eleva al cuadrado:

$$
x^2 = 5 - 3 + 2i\sqrt{15} = 2 + 2i\sqrt{15}
$$

Se aísla la raíz y se eleva otra vez:

$$
(x^2 - 2)^2 = -60
$$

El polinomio es

$$
p(x) = x^4 - 4x^2 + 64
$$

Sus raíces son $\pm\sqrt5 \pm i\sqrt3$. Cualquier múltiplo racional no nulo de
$p$ también cumple.

{{< /details >}}

## Problema 2

(3 puntos) Dada la ecuación $x^3 - 7x + k = 0$, calcule el valor o los valores
de $k$ para que una solución sea el doble de otra, e indique además las
soluciones de la ecuación.

{{< details "Solución" >}}

Sean $r$ y $2r$ esas dos soluciones. La ecuación no tiene término en $x^2$, así
que la suma de las raíces es 0 y la tercera es $-3r$.

La suma de los productos de dos en dos es $-7$:

$$
2r^2 - 3r^2 - 6r^2 = -7r^2 = -7 \quad\Longrightarrow\quad r = \pm 1
$$

El producto de las raíces es $-k$, de donde $k = 6r^3$.

- Si $r = 1$, $k = 6$ y las soluciones son 1, 2 y $-3$.
- Si $r = -1$, $k = -6$ y las soluciones son $-1$, $-2$ y 3.

{{< /details >}}

## Problema 3

(4 puntos) Sabiendo que la siguiente matriz no es singular, calcule su matriz
inversa con el método de operaciones elementales e indique cada operación con su
respectiva notación.

$$
A = \begin{pmatrix} 2 & 1 & -1 \\ 1 & 2 & 3 \\ -1 & 1 & 2 \end{pmatrix}
$$

{{< details "Solución" >}}

Se parte de la matriz ampliada $(A \mid I)$: las tres primeras columnas son $A$
y las otras tres son $I$. Se llama $F_i$ a la fila $i$. Primero, $F_1
\leftrightarrow F_2$:

$$
\left(\begin{array}{ccc|ccc} 1 & 2 & 3 & 0 & 1 & 0 \\ 2 & 1 & -1 & 1 & 0 & 0 \\ -1 & 1 & 2 & 0 & 0 & 1 \end{array}\right)
$$

Luego, $F_2 - 2F_1$ y $F_3 + F_1$:

$$
\left(\begin{array}{ccc|ccc} 1 & 2 & 3 & 0 & 1 & 0 \\ 0 & -3 & -7 & 1 & -2 & 0 \\ 0 & 3 & 5 & 0 & 1 & 1 \end{array}\right)
$$

Con $F_3 + F_2$ y después $-\frac12 F_3$:

$$
\left(\begin{array}{ccc|ccc} 1 & 2 & 3 & 0 & 1 & 0 \\ 0 & -3 & -7 & 1 & -2 & 0 \\ 0 & 0 & 1 & -1/2 & 1/2 & -1/2 \end{array}\right)
$$

Con $F_2 + 7F_3$ y $F_1 - 3F_3$, y después $-\frac13 F_2$:

$$
\left(\begin{array}{ccc|ccc} 1 & 2 & 0 & 3/2 & -1/2 & 3/2 \\ 0 & 1 & 0 & 5/6 & -1/2 & 7/6 \\ 0 & 0 & 1 & -1/2 & 1/2 & -1/2 \end{array}\right)
$$

Por último, $F_1 - 2F_2$ deja la identidad a la izquierda. La inversa es

$$
A^{-1} = \frac16\begin{pmatrix} -1 & 3 & -5 \\ 5 & -3 & 7 \\ -3 & 3 & -3 \end{pmatrix}
$$

{{< /details >}}

## Problema 4

(4 puntos) Calcule $i^i$.

{{< details "Solución" >}}

La potencia compleja se define con el logaritmo: $i^i = e^{i \ln i}$. Como
$|i| = 1$ y su argumento es $\pi/2 + 2k\pi$,

$$
\ln i = i\left(\frac{\pi}{2} + 2k\pi\right), \qquad k \in \mathbb{Z}
$$

Entonces

$$
i^i = e^{-\left(\frac{\pi}{2} + 2k\pi\right)}, \qquad k \in \mathbb{Z}
$$

Todos los valores son reales. El valor principal, con $k = 0$, es $e^{-\pi/2}
\approx 0{,}2079$.

{{< /details >}}

## Problema 5

(6 puntos) Sea $A \in K^{n \times n}$ y supongamos que existe $p \in
\mathbb{Z}^+$ tal que $A^{p+1} = 0$. Pruebe que $I_n - A$ es inversible y
calcule explícitamente su inversa, siendo $I_n$ la matriz identidad de orden
$n$.

{{< details "Solución" >}}

Se propone la matriz $B = I_n + A + A^2 + \cdots + A^p$. Al multiplicar, los
términos intermedios se cancelan:

$$
(I_n - A)B = (I_n + A + \cdots + A^p) - (A + A^2 + \cdots + A^{p+1}) = I_n - A^{p+1} = I_n
$$

Las potencias de $A$ conmutan entre sí, así que también $B(I_n - A) = I_n$. Por
lo tanto, $I_n - A$ es inversible y

$$
(I_n - A)^{-1} = I_n + A + A^2 + \cdots + A^p
$$

{{< /details >}}
