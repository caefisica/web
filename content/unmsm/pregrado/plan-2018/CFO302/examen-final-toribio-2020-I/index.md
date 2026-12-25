---
title: "Física Matemática I: examen final 2020-I (Toribio)"
layout: "exam"
exam: "Examen final (Toribio)"
semester: "2020-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1iiWRInQirGMzQrv6c_rfHy-sXoVH_UOe/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 22 de setiembre de 2020. Duración: 2 horas y 50 minutos. Resuelva
detalladamente los siguientes problemas.

## Problema 1

Encuentre la solución en serie de $y''+(\operatorname{sen} x)y=0$ alrededor del
punto ordinario $x=0$.

{{< details "Solución" >}}

Se reemplazan $y=\sum a_nx^n$ y $\operatorname{sen} x=x-\frac{x^3}6+\cdots$, y
se iguala cada coeficiente a cero:

- $x^0$: $2a_2=0$, y $a_2=0$.
- $x^1$: $6a_3+a_0=0$, y $a_3=-\frac{a_0}6$.
- $x^2$: $12a_4+a_1=0$, y $a_4=-\frac{a_1}{12}$.
- $x^3$: $20a_5+a_2-\frac{a_0}6=0$, y $a_5=\frac{a_0}{120}$.
- $x^4$: $30a_6+a_3-\frac{a_1}6=0$, y $a_6=\frac{a_0+a_1}{180}$.

La solución general es $y=a_0y_1+a_1y_2$, con:

$$
y_1=1-\frac{x^3}6+\frac{x^5}{120}+\frac{x^6}{180}+\cdots
$$

$$
y_2=x-\frac{x^4}{12}+\frac{x^6}{180}+\cdots
$$

Las series convergen para todo $x$.

{{< /details >}}

## Problema 2

Resuelva $y''+\dfrac2ty'+\lambda y=0$ en torno al punto singular $t=0$.

{{< details "Solución" >}}

El punto $t=0$ es singular regular. Se usa el método de Frobenius, con $y=\sum
a_nt^{n+r}$. El término de menor grado da la ecuación indicial:

$$
r(r-1)+2r=r(r+1)=0\quad\Rightarrow\quad r=0,\;-1
$$

Para la menor raíz, $r=-1$, la recurrencia es:

$$
n(n-1)a_n=-\lambda a_{n-2}\quad(n\ge2)
$$

Para $n=1$ la condición es $0\cdot a_1=0$, así que $a_0$ y $a_1$ quedan libres.
Esa raíz da las dos soluciones:

$$
y=\frac{a_0}t\left(1-\frac{\lambda t^2}{2!}+\frac{\lambda^2t^4}{4!}-\cdots\right)+\frac{a_1}t\left(t-\frac{\lambda t^3}{3!}+\cdots\right)
$$

Para $\lambda>0$ son las series del coseno y del seno:

$$
y=\frac{C_1\cos\left(\sqrt\lambda\,t\right)+C_2\operatorname{sen}\left(\sqrt\lambda\,t\right)}t
$$

Si $\lambda\lt0$, se reemplazan por $\cosh$ y $\operatorname{senh}$ de
$\sqrt{-\lambda}\,t$. Si $\lambda=0$, $y=\dfrac{C_1}t+C_2$.

{{< /details >}}

## Problema 3

Encuentre una matriz fundamental real del sistema

$$
x'=\begin{pmatrix}2&-1\\1&2\end{pmatrix}x
$$

{{< details "Solución" >}}

El polinomio característico es $(2-\lambda)^2+1=0$, con $\lambda=2\pm i$. Para
$\lambda=2+i$ el vector propio cumple $-iv_1-v_2=0$, y se toma $v=(1,\,-i)^T$:

$$
e^{(2+i)t}\begin{pmatrix}1\\-i\end{pmatrix}=e^{2t}\begin{pmatrix}\cos t\\\operatorname{sen} t\end{pmatrix}+i\,e^{2t}\begin{pmatrix}\operatorname{sen} t\\-\cos t\end{pmatrix}
$$

Las partes real e imaginaria son dos soluciones reales independientes:

$$
\Phi(t)=e^{2t}\begin{pmatrix}\cos t&\operatorname{sen} t\\\operatorname{sen} t&-\cos t\end{pmatrix}
$$

Su determinante es $-e^{4t}$, distinto de cero.

{{< /details >}}

## Problema 4

Resuelva el sistema

$$
X'=\begin{pmatrix}-1&2&2\\2&-1&2\\2&2&-1\end{pmatrix}X+\begin{pmatrix}1\\0\\e^t\end{pmatrix}
$$

{{< details "Solución" >}}

**Homogénea.** La matriz es $2J-3I$, donde $J$ tiene todos sus elementos iguales
a 1. Los valores propios de $J$ son 3, 0 y 0, así que los de la matriz son 3, −3
y −3:

$$
X_h=C_1e^{3t}\begin{pmatrix}1\\1\\1\end{pmatrix}+C_2e^{-3t}\begin{pmatrix}1\\-1\\0\end{pmatrix}+C_3e^{-3t}\begin{pmatrix}1\\0\\-1\end{pmatrix}
$$

**Particular.** Se prueba $X_p=u+we^t$, con $u$ y $w$ constantes:

$$
Au=-\begin{pmatrix}1\\0\\0\end{pmatrix},\qquad(I-A)w=\begin{pmatrix}0\\0\\1\end{pmatrix}
$$

La solución de los dos sistemas es:

$$
u=\frac19\begin{pmatrix}1\\-2\\-2\end{pmatrix},\qquad w=-\frac14\begin{pmatrix}1\\1\\0\end{pmatrix}
$$

La solución general es:

$$
X=X_h+\frac19\begin{pmatrix}1\\-2\\-2\end{pmatrix}-\frac{e^t}4\begin{pmatrix}1\\1\\0\end{pmatrix}
$$

{{< /details >}}

## Problema 5

Resuelva el sistema por reducción a una ecuación de segundo orden:

$$
x'=\begin{pmatrix}4&3\\5&2\end{pmatrix}x+\begin{pmatrix}e^{2t}\\3e^{2t}\end{pmatrix}
$$

{{< details "Solución" >}}

De la primera ecuación, $x_2=\frac13\left(x_1'-4x_1-e^{2t}\right)$. Se deriva la
primera ecuación y se reemplazan $x_2'$ y $x_2$:

$$
x_1''-6x_1'-7x_1=9e^{2t}
$$

Las raíces son 7 y −1. Con $x_{1p}=Ae^{2t}$ resulta $-15A=9$:

$$
x_1=C_1e^{7t}+3C_2e^{-t}-\frac35e^{2t}
$$

Se reemplaza en la expresión de $x_2$:

$$
x_2=C_1e^{7t}-5C_2e^{-t}+\frac1{15}e^{2t}
$$

En forma vectorial:

$$
x=C_1e^{7t}\begin{pmatrix}1\\1\end{pmatrix}+C_2e^{-t}\begin{pmatrix}3\\-5\end{pmatrix}+\frac{e^{2t}}{15}\begin{pmatrix}-9\\1\end{pmatrix}
$$

{{< /details >}}
