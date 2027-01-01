---
title: "Mecánica Clásica II: tarea 4, 2022-I"
layout: "exam"
exam: "Tarea 4"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1HsNN2d93f0LRBiyyeobNByOKEXIa1QIg/view"
date: 2027-01-01
draft: false
math: true
---

La mecánica de Hamilton. Asignada con diez días de plazo.

## Problema 1

Dada la lagrangiana

$$
L=\frac{m\dot q^2}{2}-\frac12kq^2+\lambda\dot qq
$$

**(a)** Hallar la hamiltoniana.

**(b)** Hallar las ecuaciones de Hamilton.

{{< details "Solución" >}}

**(a)** El momento conjugado recoge el término extra:

$$
p=\frac{\partial L}{\partial\dot q}=m\dot q+\lambda q
\quad\Rightarrow\quad
\dot q=\frac{p-\lambda q}{m}
$$

y la transformación de Legendre da

$$
H=p\dot q-L=\frac{(p-\lambda q)^2}{2m}+\frac12kq^2
$$

**(b)** Las ecuaciones de Hamilton son

$$
\dot q=\frac{p-\lambda q}{m},
\qquad
\dot p=\frac{\lambda(p-\lambda q)}{m}-kq
$$

El sistema esconde un secreto: el término $\lambda\dot qq$ es una derivada
total, $\frac\lambda2\frac{d(q^2)}{dt}$, y las derivadas totales no cambian las
ecuaciones de movimiento. Comprobación: eliminando $p$ entre las dos ecuaciones
sale $\ddot q=-kq/m$, el oscilador de siempre, sin rastro de $\lambda$. El
momento canónico $p$ ya no es el mecánico $m\dot q$, pero la física es idéntica
—un buen ejemplo de que la cantidad de movimiento depende de la representación y
la trayectoria no.

{{< /details >}}

## Problema 2

Una partícula de masa $m$ se mueve bajo la influencia de la gravedad a lo largo
de la espiral $z=k\varphi$, como se muestra en la figura, donde $r$ y $k$ son
constantes. Hallar las ecuaciones de movimiento de Hamilton.

{{< details "Solución" >}}

Es una hélice circular de radio $r$ fijo: en cilíndricas la ligadura es $\rho=r$
y $\varphi=z/k$. La energía cinética tiene un solo grado de libertad:

$$
T=\frac12m\left(1+\frac{r^2}{k^2}\right)\dot z^2,
\qquad
L=T-mgz
$$

El momento es $p=m(1+r^2/k^2)\dot z$ y la hamiltoniana

$$
H=\frac{p^2}{2m\left(1+r^2/k^2\right)}+mgz
$$

Las ecuaciones de Hamilton:

$$
\dot z=\frac{p}{m\left(1+r^2/k^2\right)},
\qquad
\dot p=-mg
$$

El momento decrece uniformemente y la altura cae con aceleración constante

$$
\ddot z=-\frac{g}{1+r^2/k^2}=-\frac{k^2}{k^2+r^2}\,g
$$

la gravedad reducida por la geometría de la hélice, igual que el plano inclinado
reduce la aceleración por el seno del ángulo —una hélice no es más que un plano
inclinado enrollado en un cilindro.

{{< /details >}}

## Problema 3

Una partícula de masa $m$ se mueve en una dimensión bajo la influencia de la
fuerza

$$
F(x,t)=\frac{k}{x^2}\,e^{-t/\tau}
$$

donde $k$ y $\tau$ son constantes.

**(a)** Encuentre la función de Hamilton o hamiltoniana.

**(b)** Halle las ecuaciones de Hamilton.

**(c)** ¿Es la hamiltoniana igual a la energía total?

{{< details "Solución" >}}

**(a)** La fuerza deriva del potencial dependiente del tiempo
$V(x,t)=(k/x)e^{-t/\tau}$, así que

$$
L=\frac12m\dot x^2-\frac{k}{x}e^{-t/\tau},
\qquad
H=\frac{p^2}{2m}+\frac{k}{x}e^{-t/\tau}
$$

**(b)** Las ecuaciones de Hamilton son

$$
\dot x=\frac pm,
\qquad
\dot p=\frac{k}{x^2}e^{-t/\tau}
$$

la segunda no es otra cosa que el enunciado del problema: la fuerza dada.

**(c)** La hamiltoniana _es_ la energía total, $H=T+V$: la ligadura no depende
del tiempo y la energía cinética es cuadrática en la velocidad, así que no hay
diferencia entre ambas. Pero ni la una ni la otra se conserva:

$$
\frac{dH}{dt}=\frac{\partial H}{\partial t}=-\frac{k}{x\tau}e^{-t/\tau}
$$

El campo de fuerza se apaga solo con el tiempo, y la energía de la partícula
cambia porque el campo hace trabajo sin almacenar lo que quita. Es el ejemplo
más limpio de la distinción: hamiltoniana igual a energía es una cosa, energía
conservada es otra, y dependen de preguntas distintas.

{{< /details >}}

## Problema 4

Obtenga el hamiltoniano y las ecuaciones del movimiento de una partícula de masa
$m$ que desliza sin rozamiento por el interior de un casquete de radio $R$ de
forma esférica. ¿Qué constantes de movimiento posee el sistema?

{{< details "Solución" >}}

Es el péndulo esférico: sobre la esfera, con $\theta$ medido desde la vertical
hacia abajo y $\varphi$ el acimut,

$$
T=\frac12mR^2\left(\dot\theta^2+\sin^2\theta\,\dot\varphi^2\right),
\qquad
V=-mgR\cos\theta
$$

Los momentos son $p_\theta=mR^2\dot\theta$ y
$p_\varphi=mR^2\sin^2\theta\,\dot\varphi$, y la hamiltoniana

$$
H=\frac{p_\theta^2}{2mR^2}+\frac{p_\varphi^2}{2mR^2\sin^2\theta}-mgR\cos\theta
$$

Las ecuaciones de Hamilton:

$$
\dot\theta=\frac{p_\theta}{mR^2},
\qquad
\dot\varphi=\frac{p_\varphi}{mR^2\sin^2\theta}
$$

$$
\dot p_\theta=\frac{p_\varphi^2\cos\theta}{mR^2\sin^3\theta}-mgR\sin\theta,
\qquad
\dot p_\varphi=0
$$

Las constantes de movimiento son dos. La hamiltoniana misma —la energía— porque
no depende explícitamente del tiempo, y el momento $p_\varphi$ porque el acimut
es cíclico: es el momento angular alrededor del eje vertical, y la simetría de
revolución del casquete lo conserva. Con ellas el problema se reduce a una
dimensión, el movimiento en $\theta$ dentro del potencial efectivo del péndulo
cónico.

{{< /details >}}
