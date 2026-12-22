---
title: "Física Matemática II: examen final 2018-II"
layout: "exam"
exam: "Examen final"
semester: "2018-II"
original: "https://drive.google.com/file/d/1AJJ4NvX6vMyTQmOh4Y6i34VYDy4hoGeq/view"
date: 2026-12-22
draft: false
math: true
---

La hoja lleva el título "Segundo examen parcial".

## Problema 1

Haciendo uso de la función de Green, ¿cuál es la solución de

$$
\frac{d^2y}{dx^2}+\frac2x\frac{dy}{dx}-\frac{l(l+1)}{x^2}y = \delta(x-a), \qquad (a>0)
$$

en el intervalo $0<x<\infty$, con las condiciones de contorno
$y(0)=y(\infty)=0$? $l$ es un entero positivo.

{{< details "Solución" >}}

Fuera de $x=a$ las soluciones son $x^l$ y $x^{-l-1}$. La primera se anula en 0 y
la segunda en el infinito. La continuidad en $x=a$ se cumple con

$$
y = K\,\frac{x_<^l}{x_>^{l+1}}
$$

donde $x_<$ y $x_>$ son el menor y el mayor entre $x$ y $a$. Al integrar la
ecuación alrededor de $a$, la derivada debe saltar en 1:

$$
y'(a^+)-y'(a^-) = -\frac{K(l+1)}{a^2}-\frac{Kl}{a^2} = 1 \quad\Rightarrow\quad K = -\frac{a^2}{2l+1}
$$

La solución es

$$
y(x) = -\frac{a^2}{2l+1}\begin{cases}\dfrac{x^l}{a^{l+1}}, & x<a\\[2ex] \dfrac{a^l}{x^{l+1}}, & x>a\end{cases}
$$

{{< /details >}}

## Problema 2

Supongamos que tenemos el espacio angular $0<\theta<\alpha$ entre dos planos
infinitos conductores conectados a tierra. Calcule la función de Green para
cualquier $\alpha$.

Considere la función de Green

$$
G(\vec x,\vec x') = \sum_{m=1}^\infty g_l(r,r')\operatorname{sen}(m\theta)\operatorname{sen}(m\theta')
$$

Como esta se anula en la superficie, tenemos que $G(\vec x,\vec x')=0$ implica
que

$$
m = \frac{l\pi}{\alpha}
$$

Además, la función de Green cumple

$$
\nabla^2G(\vec x,\vec x') = -4\pi\delta(\vec x-\vec x') = -4\pi\frac{\delta(r-r')\delta(\theta-\theta')}{r}
$$

Luego use la expansión

$$
\delta(\theta-\theta') = \sum_{n=1}^\infty\frac2\alpha\operatorname{sen}\left(\frac{n\pi}{\alpha}\theta\right)\operatorname{sen}\left(\frac{n\pi}{\alpha}\theta'\right)
$$

{{< details "Solución" >}}

Al reemplazar las dos series, cada término da una ecuación radial con
$m=l\pi/\alpha$:

$$
\frac1r\frac{d}{dr}\left(r\frac{dg_l}{dr}\right)-\frac{m^2}{r^2}g_l = -\frac{8\pi}{\alpha}\frac{\delta(r-r')}{r}
$$

La solución finita en $r=0$ y en el infinito es $g_l = K(r_</r_>)^m$, con $r_<$
y $r_>$ el menor y el mayor entre $r$ y $r'$. El salto de $r\,dg_l/dr$ en $r=r'$
da $-2mK = -8\pi/\alpha$, de donde $K=4/l$:

$$
G = 4\sum_{l=1}^\infty\frac1l\left(\frac{r_<}{r_>}\right)^{l\pi/\alpha}\operatorname{sen}\frac{l\pi\theta}{\alpha}\operatorname{sen}\frac{l\pi\theta'}{\alpha}
$$

La serie se puede sumar. Con $q=(r_</r_>)^{\pi/\alpha}$, el producto de senos
escrito como diferencia de cosenos y $\sum_lq^l\cos(l\psi)/l =
-\frac12\ln(1-2q\cos\psi+q^2)$:

$$
G = \ln\frac{1-2q\cos[\pi(\theta+\theta')/\alpha]+q^2}{1-2q\cos[\pi(\theta-\theta')/\alpha]+q^2}
$$

En $\theta=0$ y en $\theta=\alpha$ el numerador y el denominador son iguales, y
$G=0$.

{{< /details >}}

## Problema 3

Hallar la función de Green de la ecuación de Helmholtz en el cubo $0\le x,y,z\le
L$ resolviendo la ecuación

$$
\nabla^2u+k^2u = \delta(x-x') \qquad (u=0 \text{ en la superficie del cubo})
$$

{{< details "Solución" >}}

Las funciones propias del laplaciano que se anulan en las caras son

$$
\psi_{nmp} = \left(\frac2L\right)^{3/2}\operatorname{sen}\frac{n\pi x}{L}\operatorname{sen}\frac{m\pi y}{L}\operatorname{sen}\frac{p\pi z}{L}, \qquad n,m,p\ge1
$$

Cumplen $\nabla^2\psi_{nmp} = -\dfrac{\pi^2}{L^2}(n^2+m^2+p^2)\,\psi_{nmp}$ y
son ortonormales. Se desarrolla $u$ en ellas y se usa $\delta(\vec x-\vec x') =
\sum\psi_{nmp}(\vec x)\psi_{nmp}(\vec x')$. Cada coeficiente se despeja por
separado:

$$
u(\vec x,\vec x') = \sum_{n,m,p=1}^\infty\frac{\psi_{nmp}(\vec x)\,\psi_{nmp}(\vec x')}{k^2-\pi^2(n^2+m^2+p^2)/L^2}
$$

La función existe si $k^2$ no coincide con ninguno de los valores
$\pi^2(n^2+m^2+p^2)/L^2$, que son las resonancias del cubo.

{{< /details >}}

## Problema 4

Haciendo uso de la función de Green calcule $y(x)$ para la ecuación

$$
xy''+y'-\frac4xy = f(x), \qquad x\ge1
$$

$$
y(1)=0, \qquad \lim_{x\to\infty}y(x) = \text{finito}
$$

si $f(x) = \dfrac{e^x}{x}$.

**Nota:** con $f(x)=e^x/x$, como está impreso, ninguna solución es finita en el
infinito. Es probable que la hoja quisiera decir $f(x)=e^{-x}/x$. La solución da
la función de Green, que sirve para cualquier $f$, y la aplica a ese caso.

{{< details "Solución" >}}

La ecuación se escribe $(xy')'-\frac4xy=f$. Las soluciones homogéneas son $x^2$
y $x^{-2}$. La que se anula en $x=1$ es $u_1=x^2-x^{-2}$ y la que es finita en
el infinito es $u_2=x^{-2}$. Como $x(u_1u_2'-u_1'u_2)=-4$, la función de Green
es

$$
G(x,t) = -\frac14\left(x_<^2-\frac{1}{x_<^2}\right)\frac{1}{x_>^2}
$$

con $x_<$ y $x_>$ el menor y el mayor entre $x$ y $t$. La solución es
$y(x)=\int_1^\infty G(x,t)f(t)\,dt$.

**Con $f=e^x/x$.** La integral contiene $\int_x^\infty t^{-3}e^t\,dt$, que
diverge. Para $x$ grande las soluciones crecen como $e^x/x^2$, y los términos
$x^2$ y $x^{-2}$ no pueden cancelar ese crecimiento. El problema no tiene
solución.

**Con $f=e^{-x}/x$.** Las integrales convergen:

$$
y(x) = -\frac14\left[\frac{1}{x^2}\int_1^x\left(t-\frac{1}{t^3}\right)e^{-t}\,dt+\left(x^2-\frac{1}{x^2}\right)\int_x^\infty\frac{e^{-t}}{t^3}\,dt\right]
$$

En $x=1$ los dos términos se anulan, y para $x\to\infty$ la solución tiende a
cero.

{{< /details >}}
