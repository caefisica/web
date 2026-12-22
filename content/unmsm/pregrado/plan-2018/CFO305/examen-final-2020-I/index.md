---
title: "Cálculo III: examen final 2020-I"
layout: "exam"
exam: "Examen final"
semester: "2020-I"
author: "marco-rubio"
original: "https://drive.google.com/file/d/13Xx9PejdkcVIR_kp7E13quHYILVFRz3q/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 16 de setiembre de 2020. Tiempo: 120 minutos. Resuelva solo cuatro
preguntas. Justifique todas sus afirmaciones.

## Problema 1

Considere la superficie $S=\{(x,y,z)\in\mathbb{R}^3;\,xyz=8\}$. Utilice el
cálculo de varias variables para:

- a) (4 puntos) Obtener los puntos de $S$ más cercanos al origen de coordenadas.
- b) (1 punto) La distancia mínima de $S$ al origen de coordenadas.

{{< details "Solución" >}}

**a)** Se minimiza el cuadrado de la distancia, $d^2=x^2+y^2+z^2$, con la
restricción $xyz=8$. El mínimo existe porque $S$ es un conjunto cerrado. Los
multiplicadores de Lagrange dan:

$$
2x=\lambda yz,\qquad2y=\lambda xz,\qquad2z=\lambda xy
$$

Se multiplica cada ecuación por $x$, $y$ y $z$. Los tres segundos miembros
quedan iguales a $\lambda xyz=8\lambda$:

$$
2x^2=2y^2=2z^2=8\lambda
$$

Entonces $|x|=|y|=|z|$. Como $xyz=8$, el valor común es 2 y el número de signos
negativos es par. Los puntos son:

$$
(2,2,2),\quad(2,-2,-2),\quad(-2,2,-2),\quad(-2,-2,2)
$$

**b)** En los cuatro puntos $d^2=12$. La distancia mínima es:

$$
d=\sqrt{12}=2\sqrt3\approx3{,}46
$$

{{< /details >}}

## Problema 2

Utilice el método de los multiplicadores de Lagrange para obtener los puntos
donde la función $f$ definida por $f(x,y)=xy$, sujeta a la restricción
$x^2+y^2=2$ alcanza su máximo y mínimo valor.

{{< details "Solución" >}}

La circunferencia es cerrada y acotada, y $f$ es continua, así que el máximo y
el mínimo existen. Las ecuaciones son:

$$
y=2\lambda x,\qquad x=2\lambda y,\qquad x^2+y^2=2
$$

Al reemplazar la primera en la segunda queda $x=4\lambda^2x$. Si $x=0$, entonces
$y=0$, que no cumple la restricción. Por tanto $\lambda=\pm\frac12$.

- Con $\lambda=\frac12$ resulta $y=x$. Los puntos son $(1,1)$ y $(-1,-1)$, con
  $f=1$.
- Con $\lambda=-\frac12$ resulta $y=-x$. Los puntos son $(1,-1)$ y $(-1,1)$, con
  $f=-1$.

El **máximo es 1**, en $(1,1)$ y $(-1,-1)$. El **mínimo es $-1$**, en $(1,-1)$ y
$(-1,1)$.

{{< /details >}}

## Problema 3

Utilice una integral doble para determinar el área de la región limitada por las
relaciones

$$
x^2+y^2=x+y,\qquad x\ge0,\qquad y\ge0
$$

{{< details "Solución" >}}

La curva es una circunferencia que pasa por el origen, con centro en
$\left(\frac12,\frac12\right)$ y radio $\frac{1}{\sqrt2}$. En coordenadas
polares su ecuación es $r=\cos\theta+\operatorname{sen}\theta$. El primer
cuadrante corresponde a $0\le\theta\le\frac{\pi}{2}$:

$$
A=\int_0^{\pi/2}\int_0^{\cos\theta+\operatorname{sen}\theta}r\,dr\,d\theta=\frac12\int_0^{\pi/2}(\cos\theta+\operatorname{sen}\theta)^2\,d\theta
$$

El cuadrado es $1+\operatorname{sen}2\theta$:

$$
A=\frac12\left[\theta-\frac{\cos2\theta}{2}\right]_0^{\pi/2}=\frac12\left(\frac{\pi}{2}+1\right)=\frac{\pi}{4}+\frac12\approx1{,}285
$$

{{< /details >}}

## Problema 4

Calcule la integral triple $\iiint_\Omega(xe^y+ye^z)\,dx\,dy\,dz$, donde
$\Omega$ es la región limitada por los planos

$$
x=0,\qquad y=0,\qquad z=0,\qquad y=1-x\quad\text{y}\quad z=1
$$

{{< details "Solución" >}}

$\Omega$ es un prisma de altura 1. Su base es el triángulo $D$ dado por $0\le
x\le1$, $0\le y\le1-x$. Se integra primero en $z$:

$$
I=\iint_Dxe^y\,dA+(e-1)\iint_Dy\,dA
$$

La primera integral es:

$$
\int_0^1x\left(e^{1-x}-1\right)dx=(e-2)-\frac12=e-\frac52
$$

La segunda es:

$$
\int_0^1\frac{(1-x)^2}{2}\,dx=\frac16
$$

Se suman las dos partes:

$$
I=e-\frac52+\frac{e-1}{6}=\frac{7e}{6}-\frac83\approx0{,}505
$$

{{< /details >}}

## Problema 5

La ley de atracción gravitacional entre dos masas $m_1$ y $m_2$ está dada por
$F(x,y,z)=-\frac{Gm_1m_2}{\|r\|^3}r$, donde $r=x\vec i+y\vec j+z\vec k$ y $G$ es
una constante. Pruebe que $F$ es conservativa, y determine una función potencial
de $F$.

{{< details "Solución" >}}

Basta hallar una función $f$ con $\nabla f=F$ en todo el dominio, que es
$\mathbb{R}^3$ sin el origen. Se propone:

$$
f(x,y,z)=\frac{Gm_1m_2}{\|r\|}=\frac{Gm_1m_2}{\sqrt{x^2+y^2+z^2}}
$$

Su derivada respecto de $x$ es:

$$
\frac{\partial f}{\partial x}=Gm_1m_2\left(-\frac12\right)\frac{2x}{(x^2+y^2+z^2)^{3/2}}=-\frac{Gm_1m_2\,x}{\|r\|^3}
$$

Las otras dos se obtienen igual, por simetría. Entonces:

$$
\nabla f=-\frac{Gm_1m_2}{\|r\|^3}(x,y,z)=F
$$

$F$ es un gradiente, así que es conservativa: su trabajo solo depende de los
extremos del camino. Toda función $f+C$ también es potencial. En física se usa
la energía potencial $U=-f$, con $F=-\nabla U$.

{{< /details >}}
