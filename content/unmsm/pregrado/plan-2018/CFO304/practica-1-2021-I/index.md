---
title: "Álgebra Lineal: práctica calificada 1, 2021-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2021-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/1alLpRODwov1mbVDIqf09uO-9ypYZkgnI/view"
date: 2026-12-22
draft: false
math: true
---

Control N.° 1, 10 de junio de 2021.

## Problema 1

(3 puntos) Dada $A$ una matriz cuadrada. Determine el valor de verdad de las
siguientes proposiciones:

- i) $A+A^t$ es simétrica.
- ii) $A-A^t$ es antisimétrica.
- iii) $A\cdot A^t$ es simétrica.

{{< details "Solución" >}}

Se usan $(X+Y)^t=X^t+Y^t$, $(XY)^t=Y^tX^t$ y $(A^t)^t=A$.

- i) **Verdadera.** $(A+A^t)^t=A^t+A=A+A^t$.
- ii) **Verdadera.** $(A-A^t)^t=A^t-A=-(A-A^t)$.
- iii) **Verdadera.** $(AA^t)^t=(A^t)^tA^t=AA^t$.

{{< /details >}}

## Problema 2

(3 puntos) Si las matrices $A,B\in\mathbb{R}^{3\times3}$ son iguales, calcule
$xyz$.

$$
A=\begin{bmatrix}1&-1&2\\3&1&0\\2&1&-1\end{bmatrix},\qquad B=\begin{bmatrix}1&z&2\\x+2&y-1&0\\y&1&z\end{bmatrix}
$$

{{< details "Solución" >}}

Se igualan las entradas que ocupan el mismo lugar:

- $z=-1$, que aparece en las posiciones $(1,2)$ y $(3,3)$.
- $x+2=3$, de donde $x=1$.
- $y-1=1$, de donde $y=2$. La posición $(3,1)$ da el mismo valor.

Por tanto:

$$
xyz=(1)(2)(-1)=-2
$$

{{< /details >}}

## Problema 3

(3 puntos) Determine el valor de verdad de la siguiente proposición: si $A\cdot
B=A\cdot C$ entonces $B=C$, donde $A$, $B$ y $C$ son matrices. Justifique su
respuesta.

{{< details "Solución" >}}

Es **falsa**. Basta un contraejemplo:

$$
A=\begin{bmatrix}1&0\\0&0\end{bmatrix},\qquad B=\begin{bmatrix}0&0\\1&0\end{bmatrix},\qquad C=\begin{bmatrix}0&0\\0&1\end{bmatrix}
$$

Aquí $AB=AC=0$, pero $B\neq C$.

La proposición sí se cumple cuando $A$ es inversible, porque se puede
multiplicar por $A^{-1}$ a la izquierda.

{{< /details >}}

## Problema 4

(3 puntos) Dadas las siguientes matrices $A$ y $B\in\mathbb{R}^{2\times2}$,
calcule la traza de $A\cdot B$.

$$
A=\begin{bmatrix}-8&13\\-7&3\end{bmatrix},\qquad B=\begin{bmatrix}10&-11\\7&5\end{bmatrix}
$$

{{< details "Solución" >}}

Solo hacen falta las entradas de la diagonal del producto:

$$
\begin{aligned}(AB)_{11}&=(-8)(10)+(13)(7)=11\\(AB)_{22}&=(-7)(-11)+(3)(5)=92\end{aligned}
$$

La traza es $11+92=103$.

{{< /details >}}

## Problema 5

(4 puntos) Dada la matriz

$$
A=\begin{bmatrix}1&x&z\\0&-1&y\\0&0&1\end{bmatrix}\in\mathbb{R}^{3\times3}
$$

Calcule la inversa de $A$, en caso exista. Justifique.

{{< details "Solución" >}}

$A$ es triangular superior, así que su determinante es el producto de la
diagonal: $\det A=(1)(-1)(1)=-1\neq0$. La inversa existe para todo $x,y,z$.

Se aplican operaciones elementales a $[A\mid I]$:

1. $F_2\to-F_2$ deja la segunda fila como $(0,1,-y\mid0,-1,0)$.
2. $F_2\to F_2+yF_3$ la convierte en $(0,1,0\mid0,-1,y)$.
3. $F_1\to F_1-xF_2-zF_3$ da $(1,0,0\mid1,x,-xy-z)$.

El resultado es:

$$
A^{-1}=\begin{bmatrix}1&x&-xy-z\\0&-1&y\\0&0&1\end{bmatrix}
$$

{{< /details >}}

## Problema 6

(4 puntos) Obtenga el determinante de la matriz $A\in\mathbb{R}^{2\times2}$ que
satisface la siguiente ecuación matricial

$$
2A+I=\begin{bmatrix}3&4\\-1&2\end{bmatrix}
$$

{{< details "Solución" >}}

Se despeja $A$:

$$
A=\frac12\left(\begin{bmatrix}3&4\\-1&2\end{bmatrix}-\begin{bmatrix}1&0\\0&1\end{bmatrix}\right)=\frac12\begin{bmatrix}2&4\\-1&1\end{bmatrix}
$$

Como $A$ es de orden 2, el factor $1/2$ sale al cuadrado:

$$
\det A=\frac14\left[(2)(1)-(4)(-1)\right]=\frac64=\frac32
$$

{{< /details >}}
