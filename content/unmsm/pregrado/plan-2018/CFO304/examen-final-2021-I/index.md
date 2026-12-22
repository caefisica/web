---
title: "Álgebra Lineal: examen final 2021-I"
layout: "exam"
exam: "Examen final"
semester: "2021-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/19jvxZmAb_akNZ9t_LV3AvmLZNDjbS1Kd/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 9 de setiembre de 2021. $\mathcal{L}(V)$ es el espacio de las
transformaciones lineales de $V$ en $V$.

## Problema 1

(6 puntos) Determine el valor de verdad de las siguientes afirmaciones:

- i) Sea $T\in\mathcal{L}(\mathbb{R}^2)$ definida por $T(x,y)=(ax+by,cx+dy)$. Si
  $(a-d)^2+4bc>0$ entonces $T$ es diagonalizable.
- ii) Dada $T\in\mathcal{L}(\mathbb{R}^3)$ definida por $T(x,y,z)=(x+z,y,y+z)$.
  $T$ tiene un único autovalor.
- iii) Dada $T\in\mathcal{L}(\mathbb{R}^4)$ tal que $T(x,y,z,w)=(0,-z,w,-x)$.
  $T$ es nilpotente de índice 3.

{{< details "Solución" >}}

**i) Verdadera.** El polinomio característico es
$\lambda^2-(a+d)\lambda+(ad-bc)$ y su discriminante es

$$
(a+d)^2-4(ad-bc)=(a-d)^2+4bc
$$

Si es positivo, hay dos autovalores reales distintos. Sus autovectores son
linealmente independientes y forman una base de $\mathbb{R}^2$.

**ii) Verdadera.** El polinomio característico es

$$
\det(\lambda I-A)=\begin{vmatrix}\lambda-1&0&-1\\0&\lambda-1&0\\0&-1&\lambda-1\end{vmatrix}=(\lambda-1)^3
$$

El único autovalor es $\lambda=1$.

**iii) Falsa.** Se calculan las potencias de $T$:

$$
\begin{aligned}T^2(x,y,z,w)&=T(0,-z,w,-x)=(0,-w,-x,0)\\T^3(x,y,z,w)&=T(0,-w,-x,0)=(0,x,0,0)\\T^4(x,y,z,w)&=T(0,x,0,0)=(0,0,0,0)\end{aligned}
$$

Como $T^3\neq0$ y $T^4=0$, $T$ es nilpotente de índice 4.

{{< /details >}}

## Problema 2

(2 puntos) Dados los vectores $v_1$ y $v_2$ en $\mathbb{R}^3$, donde

$$
v_1=\left(\frac{3}{\sqrt{11}},\frac{1}{\sqrt{11}},\frac{1}{\sqrt{11}}\right),\qquad v_2=\left(\frac{-1}{\sqrt6},\frac{2}{\sqrt6},\frac{1}{\sqrt6}\right)
$$

Encuentre el vector $v_3$ de modo que $B=\{v_1,v_2,v_3\}$ sea una base
ortonormal en $\mathbb{R}^3$.

- a)
  $v_3=\left(\frac{1}{\sqrt{66}},\frac{-4}{\sqrt{66}},\frac{7}{\sqrt{66}}\right)$
- b) $v_3=\left(\frac{1}{\sqrt6},\frac{-1}{\sqrt6},\frac{2}{\sqrt6}\right)$
- c)
  $v_3=\left(\frac{-1}{\sqrt{66}},\frac{-4}{\sqrt{66}},\frac{7}{\sqrt{66}}\right)$
- d)
  $v_3=\left(\frac{-1}{\sqrt{18}},\frac{4}{\sqrt{18}},\frac{-1}{\sqrt{18}}\right)$
- e) N.A.

{{< details "Solución" >}}

Los vectores $v_1$ y $v_2$ son unitarios y ortogonales, porque
$(3)(-1)+(1)(2)+(1)(1)=0$. El producto vectorial da el tercero, salvo el signo:

$$
v_3=v_1\times v_2=\frac{1}{\sqrt{66}}\begin{vmatrix}\mathbf{i}&\mathbf{j}&\mathbf{k}\\3&1&1\\-1&2&1\end{vmatrix}=\frac{1}{\sqrt{66}}(-1,-4,7)
$$

Su norma es 1, porque $1+16+49=66$. La respuesta es la opción **c)**.

{{< /details >}}

## Problema 3

(3 puntos) Sea $T\in\mathcal{L}(\mathbb{C}^2)$ definida por
$T(z,w)=(z+(1+i)w,\,w)$. Determine si $T$ es diagonalizable. Justifique.

{{< details "Solución" >}}

La matriz de $T$ en la base canónica es triangular:

$$
A=\begin{bmatrix}1&1+i\\0&1\end{bmatrix}
$$

Su único autovalor es $\lambda=1$, con multiplicidad algebraica 2. Los
autovectores cumplen $(1+i)w=0$, es decir, $w=0$. El autoespacio es
$E_1=L\{(1,0)\}$, de dimensión 1.

Como $1\lt2$, **$T$ no es diagonalizable**. Otra forma de verlo: una matriz
diagonalizable con el único autovalor 1 tendría que ser la identidad, y $A\neq
I$.

{{< /details >}}

## Problema 4

(4 puntos) Dada la transformación lineal $T\in\mathcal{L}(\mathbb{R}^4)$
definida por:

$$
T(x,y,z,w)=(x,\,-z,\,y+2z-3w,\,x+y-2z+w)
$$

Obtenga la representación matricial más simple asociada a $T$.

{{< details "Solución" >}}

La matriz de $T$ en la base canónica es:

$$
A=\begin{bmatrix}1&0&0&0\\0&0&-1&0\\0&1&2&-3\\1&1&-2&1\end{bmatrix}
$$

La primera fila permite separar el factor $\lambda-1$. El bloque de $3\times3$
restante aporta $\lambda^3-3\lambda^2-3\lambda-4$, y entonces:

$$
\det(\lambda I-A)=(\lambda-1)(\lambda-4)(\lambda^2+\lambda+1)
$$

Hay dos autovalores reales, $1$ y $4$, y un par complejo:

$$
\lambda=-\frac12\pm\frac{\sqrt3}{2}i
$$

En $\mathbb{R}^4$ no se puede diagonalizar. La forma más simple tiene los dos
autovalores reales en la diagonal y un bloque de $2\times2$ para el par
complejo:

$$
[T]_B=\begin{bmatrix}1&0&0&0\\0&4&0&0\\0&0&-\frac12&\frac{\sqrt3}{2}\\0&0&-\frac{\sqrt3}{2}&-\frac12\end{bmatrix}
$$

Una base que la consigue es $B=\{b_1,b_2,p,q\}$, con:

- $b_1=(3,-1,1,0)$, autovector de $\lambda=1$.
- $b_2=(0,1,-4,3)$, autovector de $\lambda=4$.
- $p=\left(0,1,\frac12,\frac12\right)$ y
  $q=\left(0,0,-\frac{\sqrt3}{2},-\frac{\sqrt3}{2}\right)$, partes real e
  imaginaria del autovector $p+iq$ de $\lambda=-\frac12+\frac{\sqrt3}{2}i$.

Si se admiten escalares complejos, $T$ es diagonalizable, porque los cuatro
autovalores son distintos.

{{< /details >}}

## Problema 5

(5 puntos) Dada la transformación lineal $T\in\mathcal{L}(\mathbb{R}^3)$
definida por:

$$
T(x,y,z)=(0,\,2z-2y+3x,\,x-2y+2z)
$$

Obtenga la representación matricial más simple asociada a $T$. Exhiba la base
que consigue dicha representación matricial.

{{< details "Solución" >}}

La matriz de $T$ en la base canónica es:

$$
A=\begin{bmatrix}0&0&0\\3&-2&2\\1&-2&2\end{bmatrix}
$$

Su polinomio característico es $\lambda^3$, así que $T$ es nilpotente. Para
hallar el índice se aplica $T$ varias veces a $v=(1,0,0)$:

$$
T(v)=(0,3,1),\qquad T^2(v)=(0,-4,-4),\qquad T^3(v)=(0,0,0)
$$

Como $T^2(v)\neq0$, el índice es 3 y la forma de Jordan tiene un solo bloque. En
la base $B=\{T^2(v),T(v),v\}=\{(0,-4,-4);(0,3,1);(1,0,0)\}$:

$$
[T]_B=\begin{bmatrix}0&1&0\\0&0&1\\0&0&0\end{bmatrix}
$$

{{< /details >}}
