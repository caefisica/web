---
title: "Mecánica Clásica I: examen parcial 2020-I"
layout: "exam"
exam: "Examen parcial"
semester: "2020-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1a1YtuFMgB9uxHAJx1grnPlmbEzbTtsNL/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 2 horas.

## Problema 1

Una partícula de masa $m$ está unida al techo por una varilla sin masa de
longitud $l$. La posición de esta masa puntual está determinada por dos ángulos,
$\phi$ y $\theta$.

{{< svg src="../../CFO503/examen-parcial-2020-I/pendulo.typ" alt="Varilla de longitud l que cuelga del techo con una masa en su extremo. El ángulo theta se mide desde la vertical y el ángulo phi gira alrededor de ella." >}}

a) Escriba las expresiones para las energías cinética y potencial en términos de
$m,g,l,\phi,\theta,\dot\phi$ y $\dot\theta$. (1 punto)

b) Usando el método lagrangiano, deduzca las ecuaciones de movimiento para
$\phi$ y $\theta$. (2 puntos)

c) Encuentre una expresión para el momento angular $L_z$ en términos de
$m,g,l,\phi,\theta,\dot\phi$ y $\dot\theta$. (1 punto)

d) Reescriba la ecuación de movimiento para $\theta$ de tal manera que dependa
de $L_z$ y no de $\dot\phi$. (1 punto)

{{< details "Solución" >}}
**a)** Medimos $\theta$ desde la vertical y la energía potencial desde el techo:

$$T = \frac{1}{2}ml^2\left(\dot\theta^2 + \sin^2\theta\,\dot\phi^2\right), \qquad U = -mgl\cos\theta.$$

**b)** Con $L = T-U$:

$$\frac{d}{dt}\left(ml^2\sin^2\theta\,\dot\phi\right) = 0, \qquad \ddot\theta - \sin\theta\cos\theta\,\dot\phi^2 + \frac{g}{l}\sin\theta = 0.$$

**c)** La coordenada $\phi$ no aparece en $L$, así que su momento se conserva:

$$L_z = \frac{\partial L}{\partial\dot\phi} = ml^2\sin^2\theta\,\dot\phi.$$

**d)** Reemplazamos $\dot\phi = \dfrac{L_z}{ml^2\sin^2\theta}$:

$$\ddot\theta - \frac{L_z^2}{m^2l^4}\frac{\cos\theta}{\sin^3\theta} + \frac{g}{l}\sin\theta = 0.$$
{{< /details >}}

## Problema 2

Una partícula de masa $m$ se mueve sin fricción sobre una trayectoria dada por

$$x = R(\varphi - \sin\varphi), \qquad y = R(1+\cos\varphi),$$

donde $0\leq\varphi\leq 2\pi$ y $R$ es una constante.

a) Determine la lagrangiana del sistema. (1 punto)

b) Halle la ecuación de movimiento. (2 puntos)

c) Resuelva la ecuación de movimiento. (2 puntos)

{{< details "Solución" >}}
**a)** De $\dot x = R(1-\cos\varphi)\dot\varphi$ y $\dot y =
-R\sin\varphi\,\dot\varphi$ sale $\dot x^2+\dot y^2 =
2R^2(1-\cos\varphi)\dot\varphi^2$. Con el eje $y$ hacia arriba,

$$L = mR^2(1-\cos\varphi)\dot\varphi^2 - mgR(1+\cos\varphi).$$

**b)** La ecuación de Lagrange para $\varphi$, dividida entre $2mR^2$, es

$$(1-\cos\varphi)\ddot\varphi + \frac{1}{2}\sin\varphi\,\dot\varphi^2 - \frac{g}{2R}\sin\varphi = 0.$$

**c)** Usamos la variable $u = \cos(\varphi/2)$. Como $1-\cos\varphi =
2\sin^2(\varphi/2)$ y $1+\cos\varphi = 2u^2$,

$$L = 8mR^2\dot u^2 - 2mgRu^2 \quad\Rightarrow\quad \ddot u + \frac{g}{4R}u = 0.$$

Es un oscilador armónico, con solución

$$\cos\frac{\varphi}{2} = A\cos\left(\sqrt{\frac{g}{4R}}\,t + \delta\right).$$

Las constantes $A$ y $\delta$ salen de las condiciones iniciales. El período
$4\pi\sqrt{R/g}$ no depende de la amplitud.
{{< /details >}}

## Problema 3

Una partícula se mueve a lo largo de una trayectoria parabólica bajo la acción
del campo gravitatorio. La partícula parte del reposo del punto $P(y_0/a, y_0)$,
como se indica en la figura. Usando el método de multiplicadores de Lagrange
determine:

{{< svg src="../../CFO503/examen-parcial-2020-I/parabola.typ" alt="Arco de parábola que sale del origen casi vertical y se curva hacia la derecha. El punto P está sobre la curva, en x0, y0." >}}

a) Las ecuaciones de movimiento. (2 puntos)

b) El significado físico del multiplicador de Lagrange y la condición para que
la partícula se despegue de la trayectoria parabólica. (1 punto)

c) La ecuación que permite calcular la altura a la que la partícula se despega
de la trayectoria parabólica. (2 puntos)

{{< details "Solución" >}}

En la figura la curva sale del origen con tangente vertical, así que es $y^2 =
ax$ y el punto de partida es $P(y_0^2/a,\, y_0)$. La hoja escribe $y_0/a$ en la
primera coordenada.

**a)** El vínculo es $y^2 - ax = 0$. Con el multiplicador $\lambda$,

$$
L = \tfrac12 m\left(\dot x^2 + \dot y^2\right) - mgy +
\lambda\left(y^2 - ax\right),
$$

$$m\ddot x = -a\lambda,\qquad m\ddot y = -mg + 2y\lambda,\qquad y^2 = ax.$$

**b)** La fuerza de vínculo es $\lambda\,(-a,\, 2y)$: el multiplicador es
proporcional a la normal, con $N = \lambda\sqrt{a^2 + 4y^2}$. La superficie solo
puede empujar. La partícula se despega cuando $N = 0$, es decir, cuando
$\lambda = 0$.

**c)** Si $\lambda = 0$, entonces $\ddot x = 0$ y $\ddot y = -g$. Al derivar dos
veces el vínculo, $2\dot y^2 + 2y\ddot y = a\ddot x$, de donde $\dot y^2 = gy$.
Con $\dot x = 2y\dot y/a$, la conservación de la energía da

$$\dot y^2\left(1 + \frac{4y^2}{a^2}\right) = 2g(y_0 - y).$$

Reemplazamos $\dot y^2 = gy$:

$$4y^3 + 3a^2y - 2a^2y_0 = 0.$$

El lado izquierdo crece con $y$, es negativo en $y = 0$ y positivo en $y = y_0$.
Hay una sola altura de despegue, entre $0$ e $y_0$.

{{< /details >}}

## Problema 4

Si $T$ es la energía cinética de un sistema de partículas, demostrar que:

a) $\displaystyle\frac{\partial T}{\partial q_\alpha} = \sum_\nu m_\nu\dot{\vec
r}_\nu\cdot\frac{\partial\dot{\vec r}_\nu}{\partial q_\alpha}$ (2 puntos)

b) $\displaystyle\frac{\partial T}{\partial\dot q_\alpha} = \sum_\nu
m_\nu\dot{\vec r}_\nu\cdot\frac{\partial\vec r_\nu}{\partial q_\alpha}$ (3
puntos)

{{< details "Solución" >}}
**a)** Derivamos $T = \frac{1}{2}\sum_\nu m_\nu\,\dot{\vec r}_\nu\cdot\dot{\vec
r}_\nu$ respecto de $q_\alpha$. La regla del producto da dos términos iguales,
que cancelan el factor $\frac{1}{2}$:

$$\frac{\partial T}{\partial q_\alpha} = \sum_\nu m_\nu\dot{\vec r}_\nu\cdot\frac{\partial\dot{\vec r}_\nu}{\partial q_\alpha}.$$

**b)** De la misma forma,

$$\frac{\partial T}{\partial\dot q_\alpha} = \sum_\nu m_\nu\dot{\vec r}_\nu\cdot\frac{\partial\dot{\vec r}_\nu}{\partial\dot q_\alpha}.$$

Como $\vec r_\nu = \vec r_\nu(q_1,\dots,q_n,t)$, su velocidad es

$$\dot{\vec r}_\nu = \sum_\beta\frac{\partial\vec r_\nu}{\partial q_\beta}\dot q_\beta + \frac{\partial\vec r_\nu}{\partial t}.$$

Las derivadas parciales de $\vec r_\nu$ no dependen de las velocidades $\dot
q_\beta$. Por eso $\dfrac{\partial\dot{\vec r}_\nu}{\partial\dot q_\alpha} =
\dfrac{\partial\vec r_\nu}{\partial q_\alpha}$, y al reemplazar queda la
expresión pedida.
{{< /details >}}
