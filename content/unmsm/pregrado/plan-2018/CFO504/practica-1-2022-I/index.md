---
title: "Física Matemática III: primera práctica 2022-I"
layout: "exam"
exam: "Primera práctica calificada"
semester: "2022-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1w_sD4LjEgQG2gX0KXc18Q8spul0oiNe8/view"
date: 2026-12-22
draft: false
math: true
---

Práctica del 29 de junio de 2022. Duración: 2 horas. Cada problema vale 5
puntos.

## Problema 1

**Función de Green con extremos fijos.** Resolver la ecuación diferencial

$$
y^2 - k^2y = f(x)
$$

donde $0 < x \leq L$, y las condiciones de contorno $y(0) = y(L) = 0$. Encuentre
la función de Green.

**Nota:** el original imprime $y^2$; la ecuación diferencial lleva $y''$, y así
se resuelve.

{{< details "Solución" >}}

La función de Green cumple $G'' - k^2G = \delta(x - x')$ con $G = 0$ en los dos
extremos. Fuera de $x = x'$ la ecuación es homogénea. La solución que se anula
en $x = 0$ es $\operatorname{senh}kx$ y la que se anula en $x = L$ es
$\operatorname{senh}k(L-x)$.

Se escribe $x_<$ para el menor de $x, x'$ y $x_>$ para el mayor. La continuidad
en $x = x'$ da

$$
G = C\operatorname{senh}kx_<\operatorname{senh}k(L-x_>)
$$

La derivada salta en una unidad:

$$
-Ck\left[\operatorname{senh}kx'\cosh k(L-x') + \cosh kx'\operatorname{senh}k(L-x')\right] = -Ck\operatorname{senh}kL = 1
$$

Entonces

$$
G(x,x') = -\frac{\operatorname{senh}kx_<\operatorname{senh}k(L-x_>)}{k\operatorname{senh}kL}
$$

La solución de la ecuación es

$$
y(x) = \int_0^L G(x,x')f(x')\,dx'
$$

{{< /details >}}

## Problema 2

**Potencial de una densidad de carga.** Conociendo la función de Green
$G(\vec{r},\vec{r}\,')$ y la densidad de carga $\rho(\vec{r})$ se llegará a
determinar el potencial $V(\vec{r})$. La ecuación de Poisson

$$
\nabla\cdot[\varepsilon\nabla V(\vec{r})] = -\rho(\vec{r})
$$

Construyendo

$$
\nabla'\cdot[\varepsilon\nabla'G(\vec{r},\vec{r}\,')] = -\delta(\vec{r}-\vec{r}\,')
$$

y el vector

$$
\vec{A} = G(\vec{r},\vec{r}\,')\,\varepsilon\nabla'V(\vec{r}\,') - V(\vec{r}\,')\,\varepsilon\nabla'G(\vec{r},\vec{r}\,')
$$

Determine el mencionado potencial.

{{< details "Solución" >}}

Al tomar la divergencia de $\vec{A}$, los términos
$\varepsilon\nabla'G\cdot\nabla'V$ se cancelan:

$$
\nabla'\cdot\vec{A} = G\,\nabla'\cdot(\varepsilon\nabla'V) - V\,\nabla'\cdot(\varepsilon\nabla'G) = -G\rho(\vec{r}\,') + V(\vec{r}\,')\,\delta(\vec{r}-\vec{r}\,')
$$

Se integra en el volumen $\mathcal{V}$, con $\vec{r}$ en su interior, y se
aplica el teorema de la divergencia:

$$
V(\vec{r}) = \int_{\mathcal{V}}G(\vec{r},\vec{r}\,')\rho(\vec{r}\,')\,d^3r' + \oint_S\varepsilon\left[G\,\nabla'V - V\,\nabla'G\right]\cdot d\vec{S}'
$$

Si se conoce $V$ en la superficie, se elige $G = 0$ sobre $S$ y queda

$$
V(\vec{r}) = \int_{\mathcal{V}}G\rho\,d^3r' - \oint_S\varepsilon V\,\nabla'G\cdot d\vec{S}'
$$

Si la superficie se aleja al infinito y $V$ se anula allí, solo queda la
integral de volumen.

{{< /details >}}

## Problema 3

**Oscilador forzado.** Resolver la ecuación diferencial

$$
\ddot{x}(t) + w_0^2x(t) = a_0\cos w_1(t)
$$

donde $G(0,t') = G(1,t') = 0$. Encuentre la función de Green.

{{< details "Solución" >}}

La fuerza se lee como $a_0\cos w_1t$. Las soluciones homogéneas que se anulan en
$t = 0$ y en $t = 1$ son $\operatorname{sen}w_0t$ y
$\operatorname{sen}w_0(t-1)$. Su wronskiano vale $w_0\operatorname{sen}w_0$. Si
$\operatorname{sen}w_0 \neq 0$,

$$
G(t,t') = \frac{\operatorname{sen}w_0t_<\operatorname{sen}w_0(t_>-1)}{w_0\operatorname{sen}w_0}
$$

La solución es

$$
x(t) = a_0\int_0^1G(t,t')\cos w_1t'\,dt'
$$

Para $w_1 \neq w_0$ la integral da

$$
x(t) = \frac{a_0}{w_0^2-w_1^2}\left[\cos w_1t - \cos w_0t - \frac{\cos w_1-\cos w_0}{\operatorname{sen}w_0}\operatorname{sen}w_0t\right]
$$

Se comprueba que $x(0) = x(1) = 0$.

{{< /details >}}

## Problema 4

**Condiciones de contorno mixtas.** Utilizando la función de Green resuelva:

$$
u'' - u = e^x, \qquad u(0) = 0, \qquad u'(1) = 0
$$

en $0 < x < 1$.

{{< details "Solución" >}}

La solución homogénea que se anula en $x = 0$ es $\operatorname{senh}x$. La que
tiene derivada nula en $x = 1$ es $\cosh(1-x)$. Con el salto unitario de la
derivada,

$$
G(x,x') = -\frac{\operatorname{senh}x_<\cosh(1-x_>)}{\cosh1}
$$

La solución es $u(x) = \int_0^1G(x,x')e^{x'}dx'$:

$$
u(x) = -\frac{1}{\cosh1}\left[\cosh(1-x)\int_0^x\operatorname{senh}x'\,e^{x'}dx' + \operatorname{senh}x\int_x^1\cosh(1-x')\,e^{x'}dx'\right]
$$

Al integrar y simplificar,

$$
u(x) = \frac{x\,e^x}{2} - \frac{e\operatorname{senh}x}{\cosh1}
$$

Comprobación: $u(0) = 0$ y $u'(1) = \dfrac{e}{2} + \dfrac{e}{2} - e = 0$.

{{< /details >}}
