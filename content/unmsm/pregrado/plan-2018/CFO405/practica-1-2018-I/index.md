---
title: "Mecánica Clásica I: práctica calificada 1 2018-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2018-I"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1pSvwRU433qagT5G2-235srcgUDpwO0Yt/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Dadas las coordenadas parabólicas

$$x = \xi\eta\cos\varphi, \qquad y = \xi\eta\sin\varphi, \qquad z = \frac{\xi^2-\eta^2}{2},$$

halle:

a) Los vectores base $\vec e_i$ y sus recíprocos $\vec e^{\,j}$.

b) Los coeficientes de Lamé.

c) Las componentes covariantes de la velocidad y la aceleración.

{{< details "Solución" >}}
**a)** Los vectores base son $\vec e_i = \partial\vec r/\partial q^i$:

$$\vec e_\xi = (\eta\cos\varphi,\ \eta\sin\varphi,\ \xi), \quad \vec e_\eta = (\xi\cos\varphi,\ \xi\sin\varphi,\ -\eta), \quad \vec e_\varphi = (-\xi\eta\sin\varphi,\ \xi\eta\cos\varphi,\ 0).$$

Son ortogonales entre sí, así que cada recíproco es el mismo vector dividido por su módulo al cuadrado:

$$\vec e^{\,\xi} = \frac{\vec e_\xi}{\xi^2+\eta^2}, \qquad \vec e^{\,\eta} = \frac{\vec e_\eta}{\xi^2+\eta^2}, \qquad \vec e^{\,\varphi} = \frac{\vec e_\varphi}{\xi^2\eta^2}.$$

**b)** Los coeficientes de Lamé son los módulos $h_i = |\vec e_i|$:

$$h_\xi = h_\eta = \sqrt{\xi^2+\eta^2}, \qquad h_\varphi = \xi\eta.$$

**c)** Las componentes covariantes de la velocidad son $v_i = h_i^2\dot q^i$:

$$v_\xi = (\xi^2+\eta^2)\dot\xi, \qquad v_\eta = (\xi^2+\eta^2)\dot\eta, \qquad v_\varphi = \xi^2\eta^2\dot\varphi.$$

Para la aceleración usamos $a_i = \dfrac{d}{dt}\dfrac{\partial}{\partial\dot q^i}\dfrac{v^2}{2} - \dfrac{\partial}{\partial q^i}\dfrac{v^2}{2}$, con $v^2 = (\xi^2+\eta^2)(\dot\xi^2+\dot\eta^2) + \xi^2\eta^2\dot\varphi^2$:

$$a_\xi = (\xi^2+\eta^2)\ddot\xi + \xi(\dot\xi^2-\dot\eta^2) + 2\eta\dot\xi\dot\eta - \xi\eta^2\dot\varphi^2,$$

$$a_\eta = (\xi^2+\eta^2)\ddot\eta + \eta(\dot\eta^2-\dot\xi^2) + 2\xi\dot\xi\dot\eta - \xi^2\eta\dot\varphi^2,$$

$$a_\varphi = \frac{d}{dt}\left(\xi^2\eta^2\dot\varphi\right).$$
{{< /details >}}

## Problema 2

Una partícula describe una trayectoria plana, con velocidad constante $V$, de tal manera que el vector aceleración de la partícula apunta todo el tiempo a un punto inmóvil $O$. Halle la trayectoria si en el momento inicial la partícula se encuentra a una distancia $b$ del punto $O$.

{{< details "Solución" >}}
Ponemos el origen en $O$. La rapidez es constante, así que

$$\frac{d}{dt}\frac{v^2}{2} = \vec v\cdot\vec a = 0.$$

La aceleración apunta a $O$, es decir, $\vec a = -\lambda\vec r$ con $\lambda>0$. Entonces $\vec v\cdot\vec r = 0$ y

$$\frac{d}{dt}r^2 = 2\,\vec r\cdot\vec v = 0.$$

La distancia a $O$ no cambia. La trayectoria es una circunferencia de radio $b$ con centro en $O$, y la aceleración tiene módulo $V^2/b$.
{{< /details >}}

## Problema 3

Un punto $M$ se mueve por una espiral, cuya ley de movimiento en coordenadas cilíndricas es

$$\varrho = b, \qquad \varphi = kt, \qquad z = vt.$$

Halle la expresión para la velocidad y aceleración en estas coordenadas, las componentes tangencial y normal de la aceleración y el radio de curvatura de la trayectoria.

{{< details "Solución" >}}
Con $\dot\varrho = 0$, $\dot\varphi = k$ y $\dot z = v$:

$$\vec V = bk\,\hat e_\varphi + v\,\hat e_z, \qquad \vec a = -bk^2\,\hat e_\varrho.$$

La rapidez $V = \sqrt{b^2k^2+v^2}$ es constante. Por eso la componente tangencial es cero y toda la aceleración es normal:

$$a_t = \dot V = 0, \qquad a_n = bk^2.$$

El radio de curvatura sale de $a_n = V^2/R$:

$$R = \frac{b^2k^2+v^2}{bk^2} = b + \frac{v^2}{bk^2}.$$
{{< /details >}}

## Problema 4

Una partícula se mueve en el plano $z=0$. Hallar la ecuación de la trayectoria si el segmento de la tangente, que se encuentra entre el punto de tangencia $T$ y el punto de su intersección con el eje $x$ tiene una longitud constante $p$ (ver figura).

{{< img src="tractriz.png" alt="Curva decreciente en el plano xy. Desde el punto T de la curva baja una tangente hasta el punto C del eje x, donde forma el ángulo alfa." >}}

{{< details "Solución" >}}
Sea $\alpha$ el ángulo de la tangente con el eje $x$. El segmento $TC$ mide $p$, así que $y = p\sin\alpha$. La curva decrece:

$$\frac{dy}{dx} = -\tan\alpha = -\frac{y}{\sqrt{p^2-y^2}}.$$

Separamos variables:

$$x = -\int\frac{\sqrt{p^2-y^2}}{y}\,dy = p\ln\frac{p+\sqrt{p^2-y^2}}{y} - \sqrt{p^2-y^2} + x_0.$$

Aquí $x_0$ es el valor de $x$ donde $y=p$. La curva se llama tractriz.
{{< /details >}}
