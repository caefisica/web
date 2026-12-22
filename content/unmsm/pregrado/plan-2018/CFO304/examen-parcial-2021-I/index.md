---
title: "Álgebra Lineal: examen parcial 2021-I"
layout: "exam"
exam: "Examen parcial"
semester: "2021-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/1-TyfoL7mg_DcZVIbRN57jnDiWKrwcCFl/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 22 de julio de 2021.

## Problema 1

(3 puntos) La aplicación $T_A:\mathbb{R}^{2\times1}\to\mathbb{R}^{2\times1}$,
donde $A=\begin{bmatrix}1&2\\3&4\end{bmatrix}\in\mathbb{R}^{2\times2}$, es
definida por:

$$
T_A\left(\begin{bmatrix}x\\y\end{bmatrix}\right)=\begin{bmatrix}1&2\\3&4\end{bmatrix}\begin{bmatrix}x\\y\end{bmatrix}
$$

Determine si $T_A$ es transformación lineal. Justifique.

{{< details "Solución" >}}

**Sí lo es.** Se toman dos columnas $X,Y\in\mathbb{R}^{2\times1}$ y un escalar
$k\in\mathbb{R}$. El producto de matrices es distributivo y permite sacar
escalares:

$$
T_A(kX+Y)=A(kX+Y)=kAX+AY=k\,T_A(X)+T_A(Y)
$$

Se cumplen a la vez la aditividad y la homogeneidad. El argumento sirve para
cualquier matriz $A$.

{{< /details >}}

## Problema 2

(2 puntos) Determine si
$U=\left\{\begin{bmatrix}a&b\\c&d\end{bmatrix}\in\mathbb{R}^{2\times2}\;\middle|\;b=c\right\}$
es subespacio de $(\mathbb{R}^{2\times2},+,\mathbb{R},\cdot)$.

{{< details "Solución" >}}

**Sí lo es.** $U$ es el conjunto de las matrices simétricas de orden 2, es
decir, las que cumplen $M^t=M$.

- La matriz nula cumple $b=c=0$, así que está en $U$.
- Si $M,N\in U$ y $k\in\mathbb{R}$, entonces $(kM+N)^t=kM^t+N^t=kM+N$, así que
  $kM+N\in U$.

{{< /details >}}

## Problema 3

(4 puntos) Dados los subespacios:

$$
\begin{aligned}W&=\{(x,y,z)\in\mathbb{R}^3 \mid 2y-3z=4x\}\\U&=\{(x,y,z)\in\mathbb{R}^3 \mid 2x+2z=y\}\end{aligned}
$$

Halle la dimensión de $W\cap U$. Exhiba una base para $W\cap U$.

{{< details "Solución" >}}

Un vector de la intersección cumple las dos ecuaciones. De $U$ se tiene
$y=2x+2z$. Al reemplazar en $W$:

$$
2(2x+2z)-3z=4x\ \Rightarrow\ z=0,\qquad y=2x
$$

Entonces $W\cap U=\{(x,2x,0) \mid x\in\mathbb{R}\}$. Una base es $\{(1,2,0)\}$ y
$\dim(W\cap U)=1$.

{{< /details >}}

## Problema 4

(5 puntos) Dada la transformación lineal $T:\mathbb{R}^4\to\mathbb{R}^2$,

$$
T(x,y,z,w)=(x+y-z,\,x-z+w)
$$

Determine si $T$ es epimorfismo. Justifique.

{{< details "Solución" >}}

**Sí es epimorfismo.** Hay que mostrar que todo $(p,q)\in\mathbb{R}^2$ es imagen
de algún vector. Con $x=z=0$ se obtiene

$$
T(0,p,0,q)=(p,q)
$$

Entonces $\operatorname{Im}(T)=\mathbb{R}^2$ y $T$ es sobreyectiva. Por el
teorema de la dimensión, su núcleo tiene dimensión $4-2=2$, así que no es
monomorfismo.

{{< /details >}}

## Problema 5

(4 puntos) Se sabe que $A_T=\begin{bmatrix}-1&2\\-2&3\end{bmatrix}$ es matriz
asociada a una transformación lineal $T:\mathbb{R}^2\to\mathbb{R}^2$ respecto a
la base $B=\{(-1,0);(0,2)\}$ de $(\mathbb{R}^2,+,\mathbb{R},\cdot)$. Halle
$T(-1,2)$.

{{< details "Solución" >}}

Primero se hallan las coordenadas del vector en la base $B$. Como
$(-1,2)=1(-1,0)+1(0,2)$, son $(1,1)$. Luego se multiplica por $A_T$:

$$
[T(-1,2)]_B=\begin{bmatrix}-1&2\\-2&3\end{bmatrix}\begin{bmatrix}1\\1\end{bmatrix}=\begin{bmatrix}1\\1\end{bmatrix}
$$

Al volver a la base canónica, $T(-1,2)=1(-1,0)+1(0,2)=(-1,2)$. El vector queda
fijo: es un autovector de $T$ con autovalor 1.

{{< /details >}}

## Problema 6

(2 puntos) Determine el valor de verdad de la siguiente proposición: la
transformación lineal identidad ($I:V\to V$) es monomorfismo.

{{< details "Solución" >}}

Es **verdadera**. Si $I(v)=0$, entonces $v=0$. El núcleo es $\{0\}$ y eso
equivale a que la transformación lineal sea inyectiva.

{{< /details >}}
