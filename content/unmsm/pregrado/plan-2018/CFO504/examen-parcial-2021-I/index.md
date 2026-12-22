---
title: "Física Matemática III: examen parcial 2021-I"
layout: "exam"
exam: "Examen parcial"
semester: "2021-I"
author: "juan-carlos-gonzalez-gonzalez"
original: "https://drive.google.com/file/d/1mlw_hcMpODUM4Il1PiFwU7aPd-lPGioY/view"
date: 2026-12-22
draft: false
math: true
---

Examen de julio de 2021.

## Problema 1

**Transformadas de Laplace.** Una viga voladiza, como se muestra en la figura,
asegurada en el extremo $x = 0$ y libre en el extremo $x = l$, soporta una carga
$W(x)$ por unidad de longitud dada por

$$
W(x) = \begin{cases} W_0, & 0 < x < l/2 \\ 0, & l/2 < x < l \end{cases}
$$

Encuentre la deflexión de la viga.

{{< img src="viga-voladiza.png" alt="Viga de longitud l empotrada en la pared izquierda y libre a la derecha, con carga uniforme W0 en su primera mitad; el eje y apunta hacia abajo" >}}

{{< details "Solución" >}}

Con $y$ positiva hacia abajo,

$$
EI\,\frac{d^4y}{dx^4} = W_0\left[1 - H\!\left(x-\frac{l}{2}\right)\right]
$$

El empotramiento da $y(0) = y'(0) = 0$ y el extremo libre da $y''(l) = y'''(l) =
0$. Llamamos $A = y''(0)$ y $B = y'''(0)$. La transformada de Laplace es

$$
\hat y(s) = \frac{A}{s^3} + \frac{B}{s^4} + \frac{W_0}{EI}\,\frac{1-e^{-ls/2}}{s^5}
$$

y su antitransformada

$$
y(x) = \frac{Ax^2}{2} + \frac{Bx^3}{6} + \frac{W_0}{24EI}\left[x^4 - \left(x-\frac{l}{2}\right)^4H\!\left(x-\frac{l}{2}\right)\right]
$$

La condición $y'''(l) = 0$ da $B = -W_0l/2EI$, y $y''(l) = 0$ da $A =
W_0l^2/8EI$. Por lo tanto,

$$
y(x) = \frac{W_0}{EI}\left[\frac{l^2x^2}{16} - \frac{lx^3}{12} + \frac{x^4}{24} - \frac{1}{24}\left(x-\frac{l}{2}\right)^4H\!\left(x-\frac{l}{2}\right)\right]
$$

La deflexión del extremo libre es $y(l) = 7W_0l^4/384EI$.

{{< /details >}}

## Problema 2

**Transformadas de Fourier.** Utilice la transformada de Fourier para encontrar
la solución a la ecuación de Poisson

$$
\nabla^2\Phi = -4\pi\rho(\mathbf r)
$$

{{< details "Solución" >}}

Definimos

$$
\hat\Phi(\mathbf k) = \int\Phi(\mathbf r)\,e^{-i\mathbf k\cdot\mathbf r}\,d^3r
$$

Si $\Phi$ se anula en el infinito, el laplaciano se transforma en $-k^2$, y

$$
\hat\Phi(\mathbf k) = \frac{4\pi\hat\rho(\mathbf k)}{k^2}
$$

La antitransformada de $4\pi/k^2$ se calcula en coordenadas esféricas con el eje
polar en la dirección de $\mathbf r$:

$$
\frac{1}{(2\pi)^3}\int\frac{4\pi}{k^2}\,e^{i\mathbf k\cdot\mathbf r}\,d^3k
= \frac{2}{\pi r}\int_0^{\infty}\frac{\operatorname{sen}kr}{k}\,dk
= \frac{1}{r}
$$

Por el teorema de convolución, la solución es

$$
\Phi(\mathbf r) = \int\frac{\rho(\mathbf r')}{|\mathbf r-\mathbf r'|}\,d^3r'
$$

{{< /details >}}

## Problema 3

**Series de Fourier-Legendre.** Dos hemisferios conductores de radio $a$ son
colocados uno contra otro, formando una esfera, pero son aislados a lo largo del
círculo de contacto. Los hemisferios son mantenidos a los potenciales
electrostáticos $+V$ y $-V$, respectivamente. Encuentre el potencial $\varphi$
fuera de la esfera.

{{< img src="hemisferios.png" alt="Esfera de radio a formada por un hemisferio superior a potencial +V y uno inferior a −V; el ángulo θ se mide desde el eje z" >}}

{{< details "Solución" >}}

La solución de la ecuación de Laplace que se anula en el infinito es

$$
\varphi(r,\theta) = V\sum_{l=0}^{\infty}c_l\left(\frac{a}{r}\right)^{l+1}P_l(\cos\theta)
$$

En $r = a$ el potencial es $V$ para $0 < \cos\theta < 1$ y $-V$ para $-1 <
\cos\theta < 0$. Esta función es impar en $\cos\theta$, así que solo aparecen
los $l$ impares. La ortogonalidad de los $P_l$ da

$$
c_l = (2l+1)\int_0^1P_l(u)\,du
$$

Los primeros coeficientes son $c_1 = 3/2$, $c_3 = -7/8$ y $c_5 = 11/16$.
Entonces

$$
\varphi(r,\theta) = V\left[\frac{3}{2}\left(\frac{a}{r}\right)^2P_1(\cos\theta) - \frac{7}{8}\left(\frac{a}{r}\right)^4P_3(\cos\theta) + \frac{11}{16}\left(\frac{a}{r}\right)^6P_5(\cos\theta) - \cdots\right]
$$

Lejos de la esfera domina el primer término, que es el potencial de un dipolo de
momento $p = \frac{3}{2}Va^2$ en unidades gaussianas.

{{< /details >}}
