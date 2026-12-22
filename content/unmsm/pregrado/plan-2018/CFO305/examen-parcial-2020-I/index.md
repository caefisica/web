---
title: "Cálculo III: examen parcial 2020-I"
layout: "exam"
exam: "Examen parcial"
semester: "2020-I"
author: "marco-rubio"
original: "https://drive.google.com/file/d/15I4KVOjMj4-GF5Kyc3fid6u5-7rrHEET/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 5 de agosto de 2020. Tiempo: 100 minutos. Justifique todas sus
afirmaciones.

## Problema 1

(4 puntos) Dadas las constantes $a>0$, $b\neq0$ y $w>0$ considere la curva
(hélice) descrita por la ecuación vectorial $r(t)=(a\cos
wt,\,a\operatorname{sen} wt,\,bwt)$. Pruebe que la recta tangente forma un
ángulo constante con el eje $Z$ y que el coseno de ese ángulo es
$\frac{b}{\sqrt{a^2+b^2}}$.

{{< details "Solución" >}}

La dirección de la recta tangente es la del vector velocidad:

$$
r'(t)=(-aw\operatorname{sen} wt,\;aw\cos wt,\;bw)
$$

Su norma es constante, porque $w>0$:

$$
\|r'(t)\|=\sqrt{a^2w^2+b^2w^2}=w\sqrt{a^2+b^2}
$$

Sea $\phi$ el ángulo con el eje $Z$, de dirección $\mathbf{k}=(0,0,1)$:

$$
\cos\phi=\frac{r'(t)\cdot\mathbf{k}}{\|r'(t)\|}=\frac{bw}{w\sqrt{a^2+b^2}}=\frac{b}{\sqrt{a^2+b^2}}
$$

El resultado no depende de $t$, así que el ángulo es constante.

{{< /details >}}

## Problema 2

Sea $\mu$ un vector unitario fijo. Una partícula se mueve en el espacio de modo
que su vector posición $r(t)$ satisface la ecuación $r(t)\cdot\mu=e^{2t}$ para
todo $t$, y su vector velocidad $v(t)$ forma un ángulo constante $\theta$ con
$\mu$ $\left(0\lt\theta\lt\frac12\pi\right)$.

- a) (2 puntos) Pruebe que la velocidad en el instante $t$ es
  $2e^{2t}\sec\theta$.
- b) (3 puntos) Calcule el producto escalar $a(t)\cdot v(t)$ en función de $t$ y
  $\theta$.

{{< details "Solución" >}}

**a)** La velocidad pedida es la rapidez $\|v(t)\|$. Se deriva la ecuación dada.
Como $\mu$ es constante:

$$
v(t)\cdot\mu=2e^{2t}
$$

Como $\|\mu\|=1$, el mismo producto vale $\|v(t)\|\cos\theta$. Entonces:

$$
\|v(t)\|=\frac{2e^{2t}}{\cos\theta}=2e^{2t}\sec\theta
$$

**b)** Se deriva $v\cdot v=\|v\|^2$, y resulta $2\,a\cdot
v=\frac{d}{dt}\|v\|^2$. Entonces:

$$
a(t)\cdot v(t)=\frac12\,\frac{d}{dt}\left(4e^{4t}\sec^2\theta\right)=8e^{4t}\sec^2\theta
$$

{{< /details >}}

## Problema 3

(4 puntos) Sea $f:U\subset\mathbb{R}^2\to\mathbb{R}$ definida por

$$
f(x,y)=\begin{cases}\dfrac{y}{\sqrt{1-x^2-y^2}},&(x,y)\neq(-1,0)\\[2ex]0,&(x,y)=(-1,0)\end{cases}
$$

Determine si $f$ es continua en el punto $(-1,0)$.

{{< details "Solución" >}}

**No es continua.** El dominio $U$ es el disco abierto $x^2+y^2\lt1$ junto con
el punto $(-1,0)$. Basta hallar un camino dentro del disco por el que $f$ no
tienda a $f(-1,0)=0$.

Se toma $x=-\sqrt{1-2y^2}$ con $0\lt y\lt\frac{1}{\sqrt2}$. Ese camino está en
el disco y tiende a $(-1,0)$ cuando $y\to0^+$:

$$
1-x^2-y^2=1-(1-2y^2)-y^2=y^2
$$

Sobre él la función es constante:

$$
f(x,y)=\frac{y}{\sqrt{y^2}}=1
$$

El límite por este camino es 1. Por el eje $X$, donde $y=0$, el límite es 0. El
límite no existe y $f$ no es continua en $(-1,0)$.

{{< /details >}}

## Problema 4

Sea $f:\mathbb{R}^2\to\mathbb{R}$ definida por

$$
f(x,y)=\begin{cases}(x-y)^2\operatorname{sen}\left(\dfrac{1}{x-y}\right),&x\neq y\\[2ex]0,&x=y\end{cases}
$$

Dado el punto $(t,t)\in\mathbb{R}^2$, determine

- a) (2 puntos) la derivada parcial $\frac{\partial f}{\partial x}(t,t)$, en
  caso exista.
- b) (2 puntos) la derivada parcial $\frac{\partial f}{\partial y}(t,t)$, en
  caso exista.
- c) (3 puntos) si $f$ es diferenciable en el punto $(t,t)$.

{{< details "Solución" >}}

**a)** Por definición, con $f(t,t)=0$:

$$
\frac{\partial f}{\partial x}(t,t)=\lim_{h\to0}\frac{f(t+h,t)}{h}=\lim_{h\to0}h\operatorname{sen}\frac1h=0
$$

El límite es cero porque $\left|h\operatorname{sen}\frac1h\right|\le|h|$.

**b)** Ahora $x-y=-h$:

$$
\frac{\partial f}{\partial y}(t,t)=\lim_{h\to0}\frac{f(t,t+h)}{h}=\lim_{h\to0}h\operatorname{sen}\left(-\frac1h\right)=0
$$

**c)** **Sí es diferenciable.** Las dos parciales son cero, así que hay que
probar que el siguiente cociente tiende a cero:

$$
E(h,k)=\frac{|f(t+h,t+k)|}{\sqrt{h^2+k^2}}
$$

Si $h=k$, el cociente es cero. Si $h\neq k$, el seno está acotado por 1 y
$(h-k)^2\le2(h^2+k^2)$:

$$
E(h,k)\le\frac{(h-k)^2}{\sqrt{h^2+k^2}}\le2\sqrt{h^2+k^2}\to0
$$

La diferencial en $(t,t)$ es la transformación nula.

{{< /details >}}
