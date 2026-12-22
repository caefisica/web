---
title: "Física Matemática I: examen parcial 2021-I (Arbañil)"
layout: "exam"
exam: "Examen parcial (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1p7xBcQjqbxLHhTzFus7lIDdFl-iBKafH/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(3 puntos) Resuelva la ecuación $y''-5y'+6=2x^2-1$.

**Nota:** el examen imprime «$+6$». Es probable que el término fuera $+6y$. Se
resuelven los dos casos.

{{< details "Solución" >}}

**Con $6y$.** Las raíces de $r^2-5r+6$ son 2 y 3. Se prueba $y_p=Ax^2+Bx+E$:

$$
6A=2,\qquad6B-10A=0,\qquad6E-5B+2A=-1
$$

De ahí $A=\frac13$, $B=\frac59$ y $E=\frac5{27}$:

$$
y=C_1e^{2x}+C_2e^{3x}+\frac{x^2}3+\frac{5x}9+\frac5{27}
$$

**Como está impresa.** La ecuación es $y''-5y'=2x^2-7$, con raíces 0 y 5. Se
prueba un polinomio de grado 3 sin término constante:

$$
y=C_1+C_2e^{5x}-\frac{2x^3}{15}-\frac{2x^2}{25}+\frac{171x}{125}
$$

{{< /details >}}

## Problema 2

(3 puntos) Resuelva $y''-4y'+4y=8e^{2x}$, con $y(0)=1$ e $y'(0)=5$.

{{< details "Solución" >}}

La raíz 2 es doble, así que se prueba $y_p=Ax^2e^{2x}$. Resulta $2A=8$ y $A=4$:

$$
y=(C_1+C_2x+4x^2)e^{2x}
$$

De $y(0)=1$ sale $C_1=1$. De $y'(0)=2C_1+C_2=5$ sale $C_2=3$:

$$
y=(1+3x+4x^2)e^{2x}
$$

{{< /details >}}

## Problema 3

(2 puntos) La función $y=x$ es una solución de $x^2y''-xy+y=0$. Encuentre la
solución general.

**Nota:** $y=x$ no cumple la ecuación impresa. Sí cumple $x^2y''-xy'+y=0$, que
es la que se resuelve.

{{< details "Solución" >}}

Se busca $y=xv$. Entonces $y'=v+xv'$ y $y''=2v'+xv''$:

$$
x^2(2v'+xv'')-x(v+xv')+xv=x^3v''+x^2v'=0
$$

Con $w=v'$ queda $xw'+w=0$, así que $w=\dfrac{C_2}x$ y $v=C_1+C_2\ln|x|$:

$$
y=x\left(C_1+C_2\ln|x|\right)
$$

{{< /details >}}

## Problema 4

(2 puntos) Encuentre la solución general de $y''+a^2y=0$, con $a$ constante.

{{< details "Solución" >}}

La ecuación característica $r^2+a^2=0$ tiene raíces $\pm ai$. Para $a\neq0$:

$$
y=C_1\cos ax+C_2\operatorname{sen} ax
$$

Si $a=0$, la solución es $y=C_1+C_2x$.

{{< /details >}}

## Problema 5

(6 puntos) Sean las funciones $y_1=e^{2x}$ e $y_2=e^{-x}$.

- a) Demuestre que satisfacen la ecuación $y''-y'-2y=0$.
- b) Calcule el wronskiano $W(y_1,y_2)$.
- c) ¿Pueden ser utilizadas para construir una solución general de la EDO dada?
  Justifique.

{{< details "Solución" >}}

**a)** Se reemplaza cada función:

$$
4e^{2x}-2e^{2x}-2e^{2x}=0,\qquad e^{-x}+e^{-x}-2e^{-x}=0
$$

**b)** Se calcula el determinante:

$$
W=\begin{vmatrix}e^{2x}&e^{-x}\\2e^{2x}&-e^{-x}\end{vmatrix}=-e^x-2e^x=-3e^x
$$

**c)** Sí. El wronskiano no se anula en ningún punto, así que las dos soluciones
son linealmente independientes. La ecuación es lineal, homogénea y de segundo
orden, y dos soluciones independientes bastan:

$$
y=C_1e^{2x}+C_2e^{-x}
$$

{{< /details >}}

## Problema 6

(4 puntos) La corriente de un circuito satisface la ecuación

$$
{-20I}-4\frac{dI}{dt}+100=0
$$

- a) Encuentre la corriente $I(t)$.
- b) Haga un gráfico de $I(t)$ para $t>0$.

{{< details "Solución" >}}

**a)** La ecuación equivale a $\dfrac{dI}{dt}=-5(I-5)$. Es separable, y con
$I_0=I(0)$:

$$
I(t)=5+(I_0-5)e^{-5t}
$$

El enunciado no da la corriente inicial. Si el circuito se cierra en $t=0$,
entonces $I_0=0$:

$$
I(t)=5\left(1-e^{-5t}\right)
$$

**b)** La corriente parte de cero y se acerca a 5 con constante de tiempo
$\tau=\dfrac15$.

{{< img src="corriente.png" alt="Gráfica de la corriente contra el tiempo: sube desde 0 y se acerca a la recta horizontal I = 5." >}}

{{< /details >}}
