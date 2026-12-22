---
title: "Mecánica Clásica I: examen parcial 2020-II"
layout: "exam"
exam: "Examen parcial"
semester: "2020-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1VZdo3-K-VuYPoTLXA53OzfKthZt65C4c/view"
date: 2026-12-22
draft: false
math: true
---

## Parte 1

### Problema 1

Escriba la función de Lagrange de un punto material de masa $m$, que se
desplaza:

a) En el campo potencial $U = \dfrac{a}{r} + \dfrac{\vec b\cdot\vec r}{r^3}$,
donde $a$ y $\vec b$ son magnitudes constantes y $r$ es la distancia hasta el
origen de coordenadas. Utilice coordenadas esféricas. (1 punto)

b) Por una curva descrita por las ecuaciones paramétricas $x=x(s)$, $y=y(s)$,
$z=z(s)$, donde el parámetro $s$ toma valores arbitrarios y el eje $z$ del
sistema cartesiano está dirigido en sentido contrario a la fuerza de atracción
de la Tierra. (1 punto)

c) Por la espiral $r=F(\varphi)$, en el campo potencial $U=U(r,\varphi)$, donde
$r$ y $\varphi$ son las coordenadas polares. (1 punto)

{{< details "Solución" >}}
**a)** Ponemos el eje $z$ a lo largo de $\vec b$, así que $\vec b\cdot\vec r =
br\cos\theta$:

$$L = \frac{m}{2}\left(\dot r^2 + r^2\dot\theta^2 + r^2\sin^2\theta\,\dot\varphi^2\right) - \frac{a}{r} - \frac{b\cos\theta}{r^2}.$$

**b)** La única coordenada es $s$. Con $x' = dx/ds$, y lo mismo para $y$ y $z$:

$$L = \frac{m}{2}\left(x'^2+y'^2+z'^2\right)\dot s^2 - mgz(s).$$

**c)** Con $\dot r = F'(\varphi)\dot\varphi$:

$$L = \frac{m}{2}\left[F'^2(\varphi) + F^2(\varphi)\right]\dot\varphi^2 - U(F(\varphi),\varphi).$$
{{< /details >}}

### Problema 2

El movimiento de una partícula de masa $m$, en coordenadas cartesianas, se
describe por la función de Lagrange

$$L = \frac{1}{2}m\dot x^2 - F_0t\dot x - \frac{1}{2}\alpha x,$$

donde $F_0$ y $\alpha$ son constantes. Determine la fuerza $\vec F$ aplicada a
la partícula. (1 punto)

{{< details "Solución" >}}
La ecuación de Lagrange es

$$\frac{d}{dt}\left(m\dot x - F_0t\right) = -\frac{\alpha}{2}.$$

De aquí sale una fuerza constante a lo largo del eje $x$:

$$F = m\ddot x = F_0 - \frac{\alpha}{2}.$$
{{< /details >}}

### Problema 3

Un punto material de masa $m$ se mueve en el campo gravitacional de la Tierra,
por la superficie de un cono de vértice $2\theta_0$. El cono es vertical, con su
vértice hacia abajo, en la dirección de la fuerza de atracción de la Tierra.
Escriba las ecuaciones de movimiento del punto material, en coordenadas
esféricas, utilizando las ecuaciones de Lagrange. (2 puntos)

{{< details "Solución" >}}
Ponemos el origen en el vértice. Sobre el cono $\theta=\theta_0$ es constante y
la altura es $r\cos\theta_0$:

$$L = \frac{m}{2}\left(\dot r^2 + r^2\sin^2\theta_0\,\dot\varphi^2\right) - mgr\cos\theta_0.$$

Las ecuaciones de movimiento son

$$\ddot r - r\sin^2\theta_0\,\dot\varphi^2 + g\cos\theta_0 = 0, \qquad \frac{d}{dt}\left(mr^2\sin^2\theta_0\,\dot\varphi\right) = 0.$$
{{< /details >}}

### Problema 4

Un punto material de masa $m$ se mueve por el paraboloide de revolución $az =
x^2+y^2$. El eje $Z$ de las coordenadas cartesianas está dirigido en contra de
la dirección de la fuerza de atracción de la Tierra. Halle las ecuaciones de
Lagrange en coordenadas cilíndricas. (2 puntos)

{{< details "Solución" >}}
En coordenadas cilíndricas $z = \rho^2/a$ y $\dot z = 2\rho\dot\rho/a$:

$$L = \frac{m}{2}\left[\left(1+\frac{4\rho^2}{a^2}\right)\dot\rho^2 + \rho^2\dot\varphi^2\right] - \frac{mg\rho^2}{a}.$$

Las ecuaciones de Lagrange son

$$\left(1+\frac{4\rho^2}{a^2}\right)\ddot\rho + \frac{4\rho}{a^2}\dot\rho^2 - \rho\dot\varphi^2 + \frac{2g}{a}\rho = 0, \qquad \frac{d}{dt}\left(m\rho^2\dot\varphi\right) = 0.$$
{{< /details >}}

## Parte 2

### Problema 1

Una partícula de masa $m$ se mueve en un campo con simetría central, $U=U(r)$.
En el instante de tiempo inicial $t=0$ la masa se encontraba en reposo a una
distancia $R$ del centro. Determine el tiempo $t_f$ que tarda la partícula en
caer al centro del campo si: (6 puntos)

a) $U = -\dfrac{a}{r}$

b) $U = ar^2$

c) $U = -\dfrac{a}{r^2}$

{{< details "Solución" >}}
La partícula parte del reposo, así que su momento angular es cero y se mueve en
línea recta hacia el centro. La energía es $E=U(R)$ y

$$t_f = \sqrt{\frac{m}{2}}\int_0^R\frac{dr}{\sqrt{U(R)-U(r)}}.$$

**a)** Con el cambio $r = R\cos^2\beta$:

$$t_f = \sqrt{\frac{mR}{2a}}\int_0^R\sqrt{\frac{r}{R-r}}\,dr = \sqrt{\frac{mR}{2a}}\cdot\frac{\pi R}{2} = \pi\sqrt{\frac{mR^3}{8a}}.$$

**b)** Es un oscilador armónico, y la caída dura un cuarto de período:

$$t_f = \sqrt{\frac{m}{2a}}\int_0^R\frac{dr}{\sqrt{R^2-r^2}} = \frac{\pi}{2}\sqrt{\frac{m}{2a}}.$$

El tiempo no depende de $R$.

**c)** La integral es directa:

$$t_f = \sqrt{\frac{m}{2a}}\int_0^R\frac{Rr\,dr}{\sqrt{R^2-r^2}} = R^2\sqrt{\frac{m}{2a}}.$$
{{< /details >}}

### Problema 2

Halle el período $T$ de las oscilaciones radiales de un punto material de masa
$m$ que se mueve con energía $E$ y momento angular $\vec L$ en el campo central
($a>0$, $b>0$): (6 puntos)

a) $U = \dfrac{a}{r^2} + br^2$

b) $U = \dfrac{a}{r^2} - \dfrac{b}{r}$

{{< details "Solución" >}}
El término centrífugo $\dfrac{L^2}{2mr^2}$ se suma a $\dfrac{a}{r^2}$. Definimos
$A = a + \dfrac{L^2}{2m}$. El período es el doble del tiempo entre $r_{min}$ y
$r_{max}$.

**a)** Con $u=r^2$:

$$T = 2\sqrt{\frac{m}{2}}\int\frac{r\,dr}{\sqrt{Er^2-A-br^4}} = \sqrt{\frac{m}{2}}\int_{u_1}^{u_2}\frac{du}{\sqrt{Eu-A-bu^2}} = \pi\sqrt{\frac{m}{2b}}.$$

La última integral vale $\pi/\sqrt b$ porque va entre las dos raíces del
polinomio. El período no depende de $E$ ni de $L$.

**b)** El movimiento es finito si $E<0$:

$$T = 2\sqrt{\frac{m}{2}}\int_{r_1}^{r_2}\frac{r\,dr}{\sqrt{br-A-|E|r^2}}.$$

La integral es $\dfrac{\pi}{\sqrt{|E|}}$ multiplicada por el punto medio entre
las raíces, $\dfrac{b}{2|E|}$. Entonces

$$T = \pi b\sqrt{\frac{m}{2|E|^3}}.$$

El período depende de la energía, pero no de $L$ ni de $a$.
{{< /details >}}
