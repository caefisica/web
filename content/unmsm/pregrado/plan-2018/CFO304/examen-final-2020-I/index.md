---
title: "Álgebra Lineal: examen final 2020-I"
layout: "exam"
exam: "Examen final"
semester: "2020-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/1Rfukks-i8G-xdZYQN1Ynv_ltNwGZc9TD/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 17 de setiembre de 2020. $\mathcal{L}(V)$ es el espacio de las
transformaciones lineales de $V$ en $V$.

## Problema 1

(4 puntos) Determine el valor de verdad de las siguientes afirmaciones:

- i) Sea $T\in\mathcal{L}(\mathbb{R}^2)$ definida por $T(x,y)=(ax+by,cx+dy)$. Si
  $(a-d)^2+4bc>0$ entonces $T$ es diagonalizable.
- ii) Sea $(V,+,K,\cdot)$ un espacio vectorial de dimensión $n$ y
  $T\in\mathcal{L}(V)$ nilpotente, entonces su polinomio característico es
  $P_T(\lambda)=\lambda^n$.

{{< details "Solución" >}}

**i) Verdadera.** El discriminante del polinomio característico es
$(a+d)^2-4(ad-bc)=(a-d)^2+4bc$. Si es positivo, hay dos autovalores reales
distintos y sus autovectores forman una base de $\mathbb{R}^2$.

**ii) Verdadera.** Sea $m$ el índice de nilpotencia y $\lambda$ una raíz de
$P_T$ en la clausura algebraica de $K$. Si $v\neq0$ es un autovector de la
matriz de $T$ para esa raíz, entonces

$$
0=T^m(v)=\lambda^mv\ \Rightarrow\ \lambda=0
$$

La única raíz de $P_T$ es cero. Como $P_T$ es mónico de grado $n$, resulta
$P_T(\lambda)=\lambda^n$. Si se define $P_T(\lambda)=\det(T-\lambda I)$, aparece
además el factor $(-1)^n$.

{{< /details >}}

## Problema 2

(3 puntos) Sea $T\in\mathcal{L}(\mathbb{C}^2)$ definida por
$T(z,w)=(z+(1+i)w,\,w)$. Determine si $T$ es diagonalizable. Justifique.

{{< details "Solución" >}}

**No es diagonalizable.** Su único autovalor es 1, con multiplicidad algebraica
2, y el autoespacio $L\{(1,0)\}$ tiene dimensión 1. El desarrollo está en el
[problema 3 del examen final 2021-I](../examen-final-2021-i/#problema-3), que
repite este enunciado.

{{< /details >}}

## Problema 3

(5 puntos) Dada la transformación lineal $T\in\mathcal{L}(\mathbb{R}^2)$
definida por:

$$
T(x,y)=(-7x+5y,\,-x-3y)
$$

Obtenga la representación matricial más simple asociada a $T$. Exhiba la base
que consigue dicha representación matricial.

{{< details "Solución" >}}

Los autovalores son complejos, $\lambda=-5\pm i$, así que la forma más simple en
$\mathbb{R}^2$ es la canónica real. En la base $B=\{(1,0);(-2,-1)\}$:

$$
[T]_B=\begin{bmatrix}-5&-1\\1&-5\end{bmatrix}
$$

El desarrollo está en el
[problema 2 de la práctica calificada 5 de 2021-I](../practica-5-2021-i/#problema-2),
que repite este enunciado.

{{< /details >}}

## Problema 4

(4 puntos) Dada la transformación lineal $T\in\mathcal{L}(\mathbb{R}^3)$
definida por:

$$
T(x,y,z)=(0,\,2z-2y+3x,\,x-2y+2z)
$$

Obtenga la representación matricial más simple asociada a $T$. Exhiba la base
que consigue dicha representación matricial.

{{< details "Solución" >}}

$T$ es nilpotente de índice 3. En la base $B=\{(0,-4,-4);(0,3,1);(1,0,0)\}$ su
matriz es un bloque de Jordan:

$$
[T]_B=\begin{bmatrix}0&1&0\\0&0&1\\0&0&0\end{bmatrix}
$$

El desarrollo está en el
[problema 5 del examen final 2021-I](../examen-final-2021-i/#problema-5), que
repite este enunciado.

{{< /details >}}

## Problema 5

(4 puntos) Dada la transformación lineal $T\in\mathcal{L}(\mathbb{R}^4)$
definida por:

$$
T(x,y,z,w)=(x,\,y-w,\,z-w,\,-7y+7z+w)
$$

Muestre que es posible escribir la transformación lineal
$T=\lambda_1\mathrm{Id}+N$, donde $\lambda_1$ es el único autovalor de $T$ y $N$
es una transformación lineal nilpotente. Determine el índice de nilpotencia de
la transformación lineal $N$.

{{< details "Solución" >}}

Se propone $\lambda_1=1$ y se define $N=T-\mathrm{Id}$:

$$
N(x,y,z,w)=(0,\,-w,\,-w,\,-7y+7z)
$$

Se calculan sus potencias:

$$
\begin{aligned}N^2(x,y,z,w)&=N(0,-w,-w,-7y+7z)=(0,\,7y-7z,\,7y-7z,\,0)\\N^3(x,y,z,w)&=N(0,7y-7z,7y-7z,0)=(0,0,0,0)\end{aligned}
$$

$N$ es nilpotente. Como $N^2\neq0$ y $N^3=0$, su **índice es 3**.

Falta ver que 1 es el único autovalor de $T$. Si $T(v)=\lambda v$ con $v\neq0$,
entonces $N(v)=(\lambda-1)v$ y $0=N^3(v)=(\lambda-1)^3v$. Por tanto,
$\lambda=1$. Este valor sí es autovalor, porque $T(1,0,0,0)=(1,0,0,0)$.

{{< /details >}}
