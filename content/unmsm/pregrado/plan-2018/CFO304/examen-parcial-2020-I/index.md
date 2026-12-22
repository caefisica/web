---
title: "Álgebra Lineal: examen parcial 2020-I"
layout: "exam"
exam: "Examen parcial"
semester: "2020-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/1e_CF0W6l4QhClHhaWqRfA2U769hOSfOW/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 6 de agosto de 2020. $\mathcal{L}(V)$ es el espacio de las
transformaciones lineales de $V$ en $V$.

## Problema 1

Dada la matriz

$$
A=\begin{bmatrix}1+y&x&y\\z&1&z\\-y&-x&1-y\end{bmatrix}\in\mathbb{R}^{3\times3}
$$

Halle la inversa de $A$, en caso exista. Justifique.

{{< details "Solución" >}}

Al sumar la primera fila a la tercera, esta queda como $(1,0,1)$ y el
determinante no cambia:

$$
\det A=\begin{vmatrix}1+y&x&y\\z&1&z\\1&0&1\end{vmatrix}=(1+y)(1)-x(z-z)+y(-1)=1
$$

La inversa **existe para todo** $x,y,z$. Como $\det A=1$, es igual a la matriz
adjunta:

$$
A^{-1}=\begin{bmatrix}1-y+xz&-x&xz-y\\-z&1&-z\\y-xz&x&1+y-xz\end{bmatrix}
$$

Como comprobación, la primera fila de $A$ por la primera columna de $A^{-1}$ da

$$
(1+y)(1-y+xz)-xz+y(y-xz)=1
$$

{{< /details >}}

## Problema 2

Dados los siguientes conjuntos:

$$
\begin{aligned}P_1&=\{(x,y,z)\in\mathbb{R}^3 \mid x+y-z=0\}\\P_2&=\{(x,y,z)\in\mathbb{R}^3 \mid 2x-3y+4z=0\}\end{aligned}
$$

Determine si $P_1\cap P_2$ es subespacio vectorial de $\mathbb{R}^3$.
Justifique.

{{< details "Solución" >}}

**Sí lo es.** De $P_1$ se tiene $z=x+y$. Al reemplazar en $P_2$:

$$
2x-3y+4(x+y)=0\ \Rightarrow\ y=-6x,\qquad z=-5x
$$

Entonces $P_1\cap P_2=\{x(1,-6,-5) \mid x\in\mathbb{R}\}=L\{(1,-6,-5)\}$. Todo
conjunto generado por vectores es un subespacio. En este caso es la recta donde
se cortan los dos planos, que pasan por el origen.

{{< /details >}}

## Problema 3

Dada la transformación lineal $T:\mathbb{R}^2\to\mathbb{R}^3$ definida por:

$$
T(x,y)=(x+y,\,y-x,\,-x)
$$

Halle una base para $\operatorname{Im}(T)$.

{{< details "Solución" >}}

Las imágenes de los vectores canónicos generan $\operatorname{Im}(T)$:

$$
T(1,0)=(1,-1,-1),\qquad T(0,1)=(1,1,0)
$$

Son linealmente independientes, porque ninguno es múltiplo del otro. Una base es
$\{(1,-1,-1);(1,1,0)\}$ y $\dim\operatorname{Im}(T)=2$.

{{< /details >}}

## Problema 4

Obtenga la transformación lineal $T:\mathbb{R}^2\to\mathbb{R}^3$ tal que

$$
T(5,-1)=(5,6,2),\qquad T(2,-3)=(1,0,5)
$$

{{< details "Solución" >}}

Los vectores $(5,-1)$ y $(2,-3)$ forman una base de $\mathbb{R}^2$, así que $T$
es única. Se escribe $(x,y)=\alpha(5,-1)+\beta(2,-3)$:

$$
5\alpha+2\beta=x,\qquad-\alpha-3\beta=y\ \Rightarrow\ \alpha=\frac{3x+2y}{13},\qquad\beta=\frac{-x-5y}{13}
$$

Entonces $T(x,y)=\alpha(5,6,2)+\beta(1,0,5)$, es decir:

$$
T(x,y)=\frac{1}{13}\left(14x+5y,\ 18x+12y,\ x-21y\right)
$$

Como comprobación, $T(5,-1)=\frac{1}{13}(65,78,26)=(5,6,2)$ y
$T(2,-3)=\frac{1}{13}(13,0,65)=(1,0,5)$.

{{< /details >}}

## Problema 5

Si $M_B(T)$ es la matriz asociada a $T\in\mathcal{L}(\mathbb{R}^2)$ en la base
$B=\{(1,2);(2,1)\}$ de $\mathbb{R}^2$ tal que:

$$
M_B(T)=\begin{bmatrix}1&2\\-3&4\end{bmatrix}
$$

halle $T(3,3)$.

Observación: $B$ será la única base que usará para
$(\mathbb{R}^2,+,\mathbb{R},\cdot)$.

{{< details "Solución" >}}

Como $(3,3)=1(1,2)+1(2,1)$, sus coordenadas en $B$ son $(1,1)$. Entonces:

$$
[T(3,3)]_B=\begin{bmatrix}1&2\\-3&4\end{bmatrix}\begin{bmatrix}1\\1\end{bmatrix}=\begin{bmatrix}3\\1\end{bmatrix}
$$

El vector imagen es:

$$
T(3,3)=3(1,2)+1(2,1)=(5,7)
$$

{{< /details >}}
