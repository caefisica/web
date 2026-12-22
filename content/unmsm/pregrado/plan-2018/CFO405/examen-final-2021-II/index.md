---
title: "Mecánica Clásica I: examen final 2021-II"
layout: "exam"
exam: "Examen final"
semester: "2021-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1gbcH25L_Wdjj9F_l82Xt5Rv2kXsRzZ-W/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Se tiene un punto material de masa $m$, que se mueve libremente en el vacío.

a) Escriba la función de Lagrange en coordenadas cilíndricas.

b) Escriba las ecuaciones de movimiento.

c) Halle las integrales de movimiento.

d) Halle la ley de movimiento del punto, en términos de las integrales de
movimiento.

{{< details "Solución" >}}
**a)** La partícula es libre, así que $L$ es su energía cinética:

$$L = \frac{m}{2}\left(\dot\rho^2 + \rho^2\dot\varphi^2 + \dot z^2\right).$$

**b)** Una ecuación por coordenada:

$$\ddot\rho - \rho\dot\varphi^2 = 0, \qquad \frac{d}{dt}(m\rho^2\dot\varphi) = 0, \qquad m\ddot z = 0.$$

**c)** Las coordenadas $\varphi$ y $z$ son cíclicas y $L$ no depende del tiempo.
Se conservan

$$p_\varphi = m\rho^2\dot\varphi, \qquad p_z = m\dot z, \qquad E = \frac{m}{2}\left(\dot\rho^2+\rho^2\dot\varphi^2+\dot z^2\right).$$

**d)** Llamamos $E_\perp = E - \dfrac{p_z^2}{2m}$ a la energía del movimiento en
el plano. Entonces

$$\dot\rho^2 = \frac{2E_\perp}{m} - \frac{p_\varphi^2}{m^2\rho^2}.$$

Integramos, con $t_0$ el instante en que $\rho$ es mínimo:

$$\rho(t) = \sqrt{\frac{2E_\perp}{m}(t-t_0)^2 + \frac{p_\varphi^2}{2mE_\perp}},$$

$$\varphi(t) = \varphi_0 + \arctan\frac{2E_\perp(t-t_0)}{p_\varphi}, \qquad z(t) = z_0 + \frac{p_z}{m}t.$$

Es una recta escrita en coordenadas cilíndricas.
{{< /details >}}

## Problema 2

Una partícula de masa $m$ se mueve en un campo potencial esférico-simétrico
$U=\frac{1}{2}ar^2$. Demostrar que el tensor

$$T_{\alpha\beta} = m\dot x_\alpha\dot x_\beta + ax_\alpha x_\beta$$

es integral de movimiento, donde la magnitud $x_\alpha$ para $\alpha=1,2,3$
representa las componentes $x$, $y$ y $z$ del radio vector $\vec r$ de la
partícula.

{{< details "Solución" >}}
La ecuación de movimiento de cada componente es $m\ddot x_\alpha = -ax_\alpha$.
Derivamos el tensor:

$$\frac{dT_{\alpha\beta}}{dt} = m\ddot x_\alpha\dot x_\beta + m\dot x_\alpha\ddot x_\beta + a\dot x_\alpha x_\beta + ax_\alpha\dot x_\beta.$$

Al reemplazar las aceleraciones,

$$\frac{dT_{\alpha\beta}}{dt} = -ax_\alpha\dot x_\beta - a\dot x_\alpha x_\beta + a\dot x_\alpha x_\beta + ax_\alpha\dot x_\beta = 0.$$

La mitad de la traza del tensor es la energía: $\frac{1}{2}\sum_\alpha
T_{\alpha\alpha} = E$.
{{< /details >}}

## Problema 3

Determinar las condiciones para las cuales el movimiento es finito y hallar el
período $T$ de este movimiento en dependencia de la energía $\mathcal E$, si la
función de Lagrange en notación adimensional tiene la forma:

a) $L = \dot q^2 - \tan^2 q$

b) $L = \dot q^2 - e^{2q} + 2e^q$

c) $L = \dot q^2 - \dfrac{2a}{q} - \dfrac{1}{q^2}$, $a>0$

{{< details "Solución" >}}
En los tres casos $\mathcal E = \dot q^2 + U(q)$, así que

$$T = 2\int_{q_1}^{q_2}\frac{dq}{\sqrt{\mathcal E-U(q)}}.$$

**a)** Con $U=\tan^2q$ el movimiento es finito para todo $\mathcal E\geq 0$.
Usamos $s = \sin q$:

$$T = 2\int\frac{\cos q\,dq}{\sqrt{\mathcal E-(\mathcal E+1)\sin^2q}} = \frac{2\pi}{\sqrt{1+\mathcal E}}.$$

**b)** $U = e^{2q}-2e^q$ tiene su mínimo en $q=0$, donde vale $-1$, y tiende a
cero cuando $q\to-\infty$. El movimiento es finito si $-1\leq\mathcal E<0$. Con
$w=e^{-q}$:

$$T = 2\int\frac{dw}{\sqrt{-|\mathcal E|w^2+2w-1}} = \frac{2\pi}{\sqrt{|\mathcal E|}}.$$

**c)** Con los signos del enunciado, $U = \dfrac{2a}{q}+\dfrac{1}{q^2}$. Para
$q>0$ es siempre repulsivo y no hay movimiento finito. Para $q<0$ hay un pozo
con mínimo $-a^2$ en $q=-1/a$, y el movimiento es finito si $-a^2\leq\mathcal
E<0$. Con $x=|q|$:

$$T = 2\int_{x_1}^{x_2}\frac{x\,dx}{\sqrt{-|\mathcal E|x^2+2ax-1}} = \frac{2\pi a}{|\mathcal E|^{3/2}}.$$
{{< /details >}}

## Problema 4

Determinar todas las integrales de movimiento independientes que no contienen
explícitamente al tiempo para los siguientes sistemas mecánicos:

a) Un punto material de masa $m$.

b) Una partícula de masa $m$ en el campo de Coulomb $U=\alpha/r$.

c) Una partícula con carga $e$ en un campo eléctrico constante con intensidad
$\vec E$.

{{< details "Solución" >}}
Un sistema con $n=3$ grados de libertad tiene $2n-1=5$ integrales independientes
que no contienen al tiempo.

**a)** Se conservan $\vec p$ y $\vec M=\vec r\times\vec p$. Son seis componentes
con una relación, $\vec p\cdot\vec M=0$. Quedan cinco. La energía $p^2/2m$ no
agrega otra.

**b)** Se conservan la energía $\mathcal E$, el momento angular $\vec M$ y el
vector de Laplace

$$\vec A = \frac{\vec p\times\vec M}{m} + \alpha\frac{\vec r}{r}.$$

Son siete cantidades con dos relaciones:

$$\vec A\cdot\vec M = 0, \qquad A^2 = \alpha^2 + \frac{2\mathcal EM^2}{m}.$$

Quedan cinco independientes.

**c)** Con el eje $z$ a lo largo de $\vec E$, $\dot p_z = eE$ y las otras dos
componentes de $\vec p$ son constantes. Las cinco integrales son

$$p_x, \qquad p_y, \qquad \mathcal E = \frac{p^2}{2m} - eEz, \qquad x - \frac{p_xp_z}{meE}, \qquad y - \frac{p_yp_z}{meE}.$$

La componente $M_z = xp_y - yp_x$ también se conserva, pero es una combinación
de las anteriores.
{{< /details >}}
