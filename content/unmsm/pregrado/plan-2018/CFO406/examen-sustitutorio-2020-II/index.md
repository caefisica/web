---
title: "Física Matemática II: examen sustitutorio 2020-II"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2020-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1dvADxuUf-pSTQbOI3YrRZDQC7h2vqvXG/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis. La hoja numera los problemas
1, 2 y 4: no hay un problema 3.

## Problema 1

(3-3 puntos)

a) Mostrar que los vectores $\vec A = (3,-2,1)$, $\vec B = (1,-3,5)$ y $\vec C =
(2,1,-4)$ forman un triángulo rectángulo.

b) Sea $C$ el límite del triángulo con vértices en $(0,0)$, $(1,0)$, $(0,1)$,
orientados en sentido antihorario. Encontrar:

$$
\int_Cx^4\,dx+xy\,dy
$$

{{< details "Solución" >}}

a) Los vectores forman un triángulo porque uno es la suma de los otros dos:
$\vec B+\vec C = (3,-2,1) = \vec A$. El triángulo es rectángulo porque dos de
sus lados son perpendiculares:

$$
\vec A\cdot\vec C = 6-2-4 = 0
$$

La hipotenusa es $\vec B$, y se cumple Pitágoras: $A^2+C^2 = 14+21 = 35 = B^2$.

b) Por el teorema de Green, el integrando de área es $\partial(xy)/\partial
x-\partial(x^4)/\partial y = y$:

$$
\int_Cx^4\,dx+xy\,dy = \int_0^1\!\!\int_0^{1-x}y\,dy\,dx = \int_0^1\frac{(1-x)^2}{2}\,dx = \frac16
$$

{{< /details >}}

## Problema 2

(5 puntos) Utilizando el método de Frobenius, resolver la siguiente ecuación
diferencial:

$$
x^2y''+xy'+(x^2-\mu^2)y = 0
$$

{{< details "Solución" >}}

Es la ecuación de Bessel. Se propone $y = \sum_{n\ge0}a_nx^{n+r}$ con $a_0\ne0$
y se agrupan las potencias:

- Potencia $x^r$: $r^2-\mu^2 = 0$, de donde $r=\pm\mu$.
- Potencia $x^{r+1}$: $[(r+1)^2-\mu^2]a_1 = 0$. Se toma $a_1=0$, y todos los
  coeficientes impares se anulan.
- Potencia $x^{r+n}$: $[(n+r)^2-\mu^2]a_n = -a_{n-2}$.

Con $r=\mu$ y $n=2k$ la recurrencia es

$$
a_{2k} = -\frac{a_{2k-2}}{4k(k+\mu)} \quad\Rightarrow\quad a_{2k} = \frac{(-1)^k\,\Gamma(\mu+1)}{2^{2k}\,k!\,\Gamma(k+\mu+1)}\,a_0
$$

Con $a_0 = 1/[2^\mu\Gamma(\mu+1)]$ se obtiene la función de Bessel de primera
especie:

$$
J_\mu(x) = \sum_{k=0}^\infty\frac{(-1)^k}{k!\,\Gamma(k+\mu+1)}\left(\frac x2\right)^{2k+\mu}
$$

Si $\mu$ no es entero, $J_\mu$ y $J_{-\mu}$ son independientes y

$$
y = AJ_\mu(x)+BJ_{-\mu}(x)
$$

Si $\mu=n$ es entero, $J_{-n} = (-1)^nJ_n$ y falta una solución. La segunda
contiene un logaritmo, $\ln x\,J_n(x)$ más una serie de potencias, y se elige
como $Y_n(x)$: $y = AJ_n(x)+BY_n(x)$.

{{< /details >}}

## Problema 3

(3-3-3 puntos)

a) Evalúe la integral compleja:

$$
\int_C\frac{dz}{(z^2+1)^2}
$$

donde $C$ es el camino cerrado por $[-R,R]$ y la parte superior de la
circunferencia de centro 0 y radio $R>1$, recorrido en el sentido positivo
(contrario a las agujas del reloj).

b) Evaluación de la integral

$$
\int_C\frac{\operatorname{sen}(\pi z)\,dz}{z^2+1}
$$

donde $C$ es cualquier camino cerrado alrededor de $i$ y $-i$.

c) Calcular

$$
\int_{-\infty}^{+\infty}\frac{dx}{(x^2+1)^n}
$$

donde $n\in\mathbb N$.

{{< details "Solución" >}}

a) Solo el polo doble $z=i$ está dentro del camino:

$$
\operatorname*{Res}_{z=i} = \frac{d}{dz}\frac{1}{(z+i)^2}\bigg|_{i} = -\frac{2}{(2i)^3} = \frac{1}{4i}
$$

La integral es $2\pi i\cdot\dfrac{1}{4i} = \dfrac\pi2$.

b) Los dos polos son simples. Como $\operatorname{sen}(\pm i\pi) = \pm
i\operatorname{senh}\pi$, cada residuo vale

$$
\frac{\operatorname{sen}(\pi z)}{2z}\bigg|_{z=\pm i} = \frac{\operatorname{senh}\pi}{2}
$$

Con el camino recorrido una vez en sentido positivo:

$$
\int_C\frac{\operatorname{sen}(\pi z)}{z^2+1}\,dz = 2\pi i\operatorname{senh}\pi \approx 72{,}56\,i
$$

c) Se usa el camino de a) con $R\to\infty$. El arco aporta cero porque el
integrando decrece como $1/R^{2n}$. El polo $z=i$ es de orden $n$:

$$
\operatorname*{Res}_{z=i} = \frac{1}{(n-1)!}\frac{d^{n-1}}{dz^{n-1}}\frac{1}{(z+i)^n}\bigg|_{i} = \frac{(-1)^{n-1}(2n-2)!}{[(n-1)!]^2(2i)^{2n-1}}
$$

Al multiplicar por $2\pi i$ los signos se cancelan:

$$
\int_{-\infty}^{\infty}\frac{dx}{(x^2+1)^n} = \frac{\pi\,(2n-2)!}{2^{2n-2}[(n-1)!]^2}
$$

Para $n=1$ da $\pi$, y para $n=2$ da $\pi/2$, como en a).

{{< /details >}}
