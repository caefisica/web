---
title: "Cálculo III: examen parcial 2021-I"
layout: "exam"
exam: "Examen parcial"
semester: "2021-I"
author: "luis-guillermo-huamanlazo-ricci"
original: "https://drive.google.com/file/d/1XDaHICnqHC3wGGn7v30zmQRIk_9rmDZ8/view"
date: 2026-12-22
draft: false
math: true
---

Examen parcial (aplicativo), semestre virtual.

## Problema 1

Sean $\vec r(t)\in\mathbb{R}^3$ una función vectorial dos veces diferenciable y
$\vec v\in\mathbb{R}^3$ un vector fijo con $\|\vec v\|=4$ y tal que $\vec
r(t)\times\vec v=4t\,i$ para todo $t$, donde $i=(1,0,0)$. Si el vector $\vec
r'(t)$ es perpendicular al vector $\vec v$, determine si los vectores $\vec
r'(t)$ y $\vec r''(t)$ son perpendiculares.

{{< details "Solución" >}}

**Sí son perpendiculares.** Se deriva la condición. Como $\vec v$ es constante:

$$
\vec r'(t)\times\vec v=4\,i
$$

Se toman normas. El ángulo entre $\vec r'(t)$ y $\vec v$ es recto:

$$
\|\vec r'(t)\|\,\|\vec v\|=4\Rightarrow\|\vec r'(t)\|=1
$$

La norma de $\vec r'$ es constante. Al derivar $\vec r'\cdot\vec r'=1$ queda:

$$
2\,\vec r'(t)\cdot\vec r''(t)=0
$$

El producto escalar es cero para todo $t$.

{{< /details >}}

## Problema 2

Una partícula se mueve a lo largo de una curva plana $C$ descrita por $\vec
r=t\,\vec i+t^2\,\vec j$.

- a) Encontrar la longitud de $C$ en el intervalo $0\le t\le2$.
- b) Encontrar la curvatura $k(t)$ de la curva plana en $t=0$ y $t=1$.

{{< details "Solución" >}}

**a)** La velocidad es $\vec r'=(1,2t)$ y su norma es $\sqrt{1+4t^2}$:

$$
L=\int_0^2\sqrt{1+4t^2}\,dt=\left[\frac t2\sqrt{1+4t^2}+\frac14\ln\left(2t+\sqrt{1+4t^2}\right)\right]_0^2
$$

$$
L=\sqrt{17}+\frac14\ln\left(4+\sqrt{17}\right)\approx4{,}65
$$

**b)** Con $\vec r''=(0,2)$, la curvatura de una curva plana es:

$$
k(t)=\frac{|x'y''-y'x''|}{\|\vec r'\|^3}=\frac{2}{(1+4t^2)^{3/2}}
$$

En los instantes pedidos:

$$
k(0)=2,\qquad k(1)=\frac{2}{5\sqrt5}\approx0{,}179
$$

{{< /details >}}

## Problema 3

Sea

$$
f(x,y)=\begin{cases}\dfrac{x^2y}{\sqrt{x^4+x^2y^2}},&\text{si }(x,y)\neq(0,0)\\[2ex]0,&\text{si }(x,y)=(0,0)\end{cases}
$$

¿La función $f$ es continua en $(0,0)$?

**Nota:** la fórmula no está definida en los puntos $(0,y)$ con $y\neq0$, porque
el denominador se anula. La solución toma como dominio los demás puntos del
plano.

{{< details "Solución" >}}

**Sí es continua.** Para $x\neq0$ el denominador es $|x|\sqrt{x^2+y^2}$. Al
simplificar:

$$
f(x,y)=\frac{|x|\,y}{\sqrt{x^2+y^2}}
$$

Como $|y|\le\sqrt{x^2+y^2}$, se puede acotar:

$$
|f(x,y)-f(0,0)|=|x|\,\frac{|y|}{\sqrt{x^2+y^2}}\le|x|
$$

Cuando $(x,y)\to(0,0)$ la cota tiende a cero. El límite es $0=f(0,0)$.

La misma cota permite completar la función con $f(0,y)=0$. Así queda continua en
todo el plano.

{{< /details >}}

## Problema 4

Dada la función:

$$
f(x,y)=\begin{cases}\dfrac{xy(x^2-y^2)}{x^2+y^2},&\text{si }(x,y)\neq(0,0)\\[2ex]0,&\text{si }(x,y)=(0,0)\end{cases}
$$

Estudiar la diferenciación y la continuidad.

{{< details "Solución" >}}

**Fuera del origen** $f$ es un cociente de polinomios con denominador no nulo.
Es continua y diferenciable.

**En el origen** las parciales se calculan por definición. Como $f(h,0)=0$ y
$f(0,k)=0$:

$$
\frac{\partial f}{\partial x}(0,0)=0,\qquad\frac{\partial f}{\partial y}(0,0)=0
$$

Falta estudiar el error de la aproximación lineal. Se usan $|x^2-y^2|\le
x^2+y^2$ y $|xy|\le\frac12(x^2+y^2)$:

$$
\frac{|f(x,y)|}{\sqrt{x^2+y^2}}\le\frac{|xy|}{\sqrt{x^2+y^2}}\le\frac12\sqrt{x^2+y^2}\to0
$$

Entonces $f$ **es diferenciable en el origen**, y por eso también es continua.
En resumen, es diferenciable y continua en todo $\mathbb{R}^2$.

**Las parciales también son continuas.** Para $(x,y)\neq(0,0)$:

$$
\frac{\partial f}{\partial x}=\frac{y(x^4+4x^2y^2-y^4)}{(x^2+y^2)^2},\qquad\frac{\partial f}{\partial y}=\frac{x(x^4-4x^2y^2-y^4)}{(x^2+y^2)^2}
$$

Sus valores absolutos no pasan de $2|y|$ y $2|x|$, así que tienden a cero en el
origen.

**Las segundas derivadas cruzadas no coinciden.** Con $f_x(0,y)=-y$ y
$f_y(x,0)=x$:

$$
\frac{\partial^2f}{\partial y\,\partial x}(0,0)=-1,\qquad\frac{\partial^2f}{\partial x\,\partial y}(0,0)=1
$$

Por el teorema de Schwarz, las segundas derivadas no pueden ser continuas en el
origen.

{{< /details >}}
