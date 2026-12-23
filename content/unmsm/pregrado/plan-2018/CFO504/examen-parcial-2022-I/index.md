---
title: "Física Matemática III: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1ejAwOth_i7P9M4R1cesobwDSF-g-R6zT/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 13 de julio de 2022. Duración: 2 horas y 30 minutos. Cada problema
vale 5 puntos.

## Problema 1

**Función de Green del espacio libre.** Si $\vec{\varrho}$ es la diferencia
$\vec{r} - \vec{r}\,'$ y $\theta$ es el ángulo entre $\vec{k}$ y
$\vec{\varrho}$, evalúe la función de Green

$$
G(\vec{r},\vec{r}\,';z) = \frac{1}{4\pi^2}\int_0^\infty\frac{k^2\,dk}{z-k^2}\int_0^\pi d\theta\operatorname{sen}\theta\,e^{ik\varrho\cos\theta}
$$

{{< details "Solución" >}}

La integral angular es directa:

$$
\int_0^\pi d\theta\operatorname{sen}\theta\,e^{ik\varrho\cos\theta} = \frac{2\operatorname{sen}k\varrho}{k\varrho}
$$

Queda una integral en $k$ con integrando par. Como $k\cos k\varrho/(k^2-z)$ es
impar, el seno se cambia por una exponencial:

$$
G = -\frac{1}{2\pi^2\varrho}\int_0^\infty\frac{k\operatorname{sen}k\varrho}{k^2-z}\,dk = -\frac{1}{4\pi^2\varrho\,i}\int_{-\infty}^{\infty}\frac{k\,e^{ik\varrho}}{k^2-z}\,dk
$$

Se toma la raíz $\sqrt{z}$ con parte imaginaria positiva. Como $\varrho > 0$, el
contorno se cierra por el semiplano superior y encierra solo el polo $k =
\sqrt{z}$, cuyo residuo es $e^{i\sqrt{z}\varrho}/2$. La integral vale $i\pi
e^{i\sqrt{z}\varrho}$ y

$$
G(\vec{r},\vec{r}\,';z) = -\frac{e^{i\sqrt{z}\,|\vec{r}-\vec{r}\,'|}}{4\pi|\vec{r}-\vec{r}\,'|}
$$

{{< /details >}}

## Problema 2

**Problema con valores en la frontera.** Resolver la ecuación diferencial

$$
y'' - 2y' + 2y = e^x, \qquad y(0) = 0, \qquad y(1) = 0
$$

mediante la función de Green.

{{< details "Solución" >}}

Al multiplicar por $e^{-2x}$ la ecuación toma la forma autoadjunta

$$
\left(e^{-2x}y'\right)' + 2e^{-2x}y = e^{-x}
$$

Las soluciones homogéneas que se anulan en $x = 0$ y en $x = 1$ son
$e^x\operatorname{sen}x$ y $e^x\operatorname{sen}(x-1)$. El producto de
$e^{-2x}$ por su wronskiano vale $\operatorname{sen}1$, así que

$$
G(x,\xi) = \frac{e^{x+\xi}\operatorname{sen}x_<\operatorname{sen}(x_>-1)}{\operatorname{sen}1}
$$

La solución es $y(x) = \int_0^1G(x,\xi)e^{-\xi}d\xi$:

$$
y(x) = \frac{e^x}{\operatorname{sen}1}\left[\operatorname{sen}(x-1)\int_0^x\operatorname{sen}\xi\,d\xi + \operatorname{sen}x\int_x^1\operatorname{sen}(\xi-1)\,d\xi\right]
$$

Las integrales valen $1-\cos x$ y $\cos(x-1)-1$. Al simplificar,

$$
y(x) = e^x\left[1 - \cos x - \frac{1-\cos1}{\operatorname{sen}1}\operatorname{sen}x\right]
$$

{{< /details >}}

## Problema 3

**Superficie mínima.** Encuentre la curva tal que al rotar se genere una
superficie mínima de revolución.

{{< details "Solución" >}}

Si la curva $y(x)$ gira alrededor del eje $x$, el área es

$$
S = 2\pi\int_{x_1}^{x_2}y\sqrt{1+y'^2}\,dx
$$

El integrando $f = y\sqrt{1+y'^2}$ no depende de $x$, así que se conserva

$$
f - y'\frac{\partial f}{\partial y'} = \frac{y}{\sqrt{1+y'^2}} = c
$$

De aquí $y' = \pm\sqrt{y^2/c^2-1}$. Al integrar,

$$
y(x) = c\cosh\frac{x-b}{c}
$$

La curva es una catenaria y la superficie se llama catenoide. Las constantes $b$
y $c$ salen de los puntos extremos.

{{< /details >}}

## Problema 4

**Caja conectada a tierra.** Resolver

$$
\nabla^2G(\vec{r},\vec{r}\,') = -\frac{1}{\varepsilon_0}\delta(\vec{r}-\vec{r}\,')
$$

en una caja de lados $a$, $b$ y $c$ con las paredes conectadas a tierra. El
plano $z = z'$ separa las regiones $R_1$ y $R_2$:

$$
R_1:\quad G_1 = \sum_{n,l}A_{nl}\operatorname{sen}\frac{n\pi x}{a}\operatorname{sen}\frac{l\pi y}{b}\operatorname{senh}\gamma_{nl}z, \qquad z < z'
$$

$$
R_2:\quad G_2 = \sum_{m,n}B_{mn}\operatorname{sen}\frac{m\pi x}{a}\operatorname{sen}\frac{n\pi y}{b}\operatorname{senh}\gamma_{mn}(c-z), \qquad z > z'
$$

Determine $A_{nl}$.

{{< svg src="caja.typ" alt="Caja de lados a, b y c en los ejes x, y, z. El plano z' la divide en la región R₁, abajo, y la región R₂, arriba." >}}

{{< details "Solución" >}}

Cada término cumple la ecuación de Laplace si

$$
\gamma_{nl}^2 = \left(\frac{n\pi}{a}\right)^2 + \left(\frac{l\pi}{b}\right)^2
$$

Se usan los mismos índices $n, l$ en las dos regiones. La continuidad de $G$ en
$z = z'$ da

$$
A_{nl}\operatorname{senh}\gamma_{nl}z' = B_{nl}\operatorname{senh}\gamma_{nl}(c-z')
$$

Al integrar la ecuación en $z$ a través de $z'$,

$$
\left.\frac{\partial G_2}{\partial z}\right|_{z'} - \left.\frac{\partial G_1}{\partial z}\right|_{z'} = -\frac{1}{\varepsilon_0}\delta(x-x')\delta(y-y')
$$

Se multiplica por los senos y se integra en $x$ e $y$, donde cada seno al
cuadrado aporta $a/2$ y $b/2$:

$$
\gamma_{nl}\left[B_{nl}\cosh\gamma_{nl}(c-z') + A_{nl}\cosh\gamma_{nl}z'\right] = \frac{4}{\varepsilon_0ab}\operatorname{sen}\frac{n\pi x'}{a}\operatorname{sen}\frac{l\pi y'}{b}
$$

Con las dos condiciones y $\operatorname{senh}(\alpha+\beta) =
\operatorname{senh}\alpha\cosh\beta + \cosh\alpha\operatorname{senh}\beta$,

$$
A_{nl} = \frac{4\operatorname{sen}(n\pi x'/a)\operatorname{sen}(l\pi y'/b)\operatorname{senh}\gamma_{nl}(c-z')}{\varepsilon_0ab\,\gamma_{nl}\operatorname{senh}\gamma_{nl}c}
$$

El coeficiente $B_{nl}$ es igual, con $\operatorname{senh}\gamma_{nl}z'$ en
lugar de $\operatorname{senh}\gamma_{nl}(c-z')$.

{{< /details >}}
