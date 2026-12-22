---
title: "Mecánica Clásica I: examen parcial 2021-II"
layout: "exam"
exam: "Examen parcial"
semester: "2021-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1c_IvbBybSznZ8IUMn_F0O705eJ8jKU_R/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

a) Un electrón de masa $m$ y carga $e$ se mueve alrededor del núcleo con carga
$Q$. Halle la función de Lagrange del electrón en coordenadas esféricas,
asumiendo que el sistema se encuentra en un campo eléctrico homogéneo de
intensidad $\vec E$.

b) Un péndulo esférico es un punto material de masa $m$ que se mueve por la
superficie de una esfera de radio $R$, en el campo gravitacional de la Tierra.
Halle su función de Lagrange.

{{< details "Solución" >}}
**a)** Ponemos el núcleo en el origen y el eje $z$ a lo largo de $\vec E$. En
unidades gaussianas la energía potencial es $U = \dfrac{eQ}{r} - e\vec
E\cdot\vec r$, donde $e$ lleva su signo:

$$L = \frac{m}{2}\left(\dot r^2 + r^2\dot\theta^2 + r^2\sin^2\theta\,\dot\varphi^2\right) - \frac{eQ}{r} + eEr\cos\theta.$$

**b)** Medimos $\theta$ desde la vertical hacia abajo, con $r=R$ fijo:

$$L = \frac{mR^2}{2}\left(\dot\theta^2 + \sin^2\theta\,\dot\varphi^2\right) + mgR\cos\theta.$$
{{< /details >}}

## Problema 2

Un protón de masa $m$ y carga $e$ se mueve en el campo potencial $U =
2eq\ln\dfrac{R}{r}$ de un hilo cargado homogéneamente, donde $q$ es la densidad
lineal de carga, $r$ la distancia del hilo al protón y $R$ una constante con
dimensiones de longitud. Halle las ecuaciones de Lagrange en coordenadas
cilíndricas.

{{< details "Solución" >}}
Con el hilo en el eje $z$:

$$L = \frac{m}{2}\left(\dot r^2 + r^2\dot\varphi^2 + \dot z^2\right) - 2eq\ln\frac{R}{r}.$$

Las ecuaciones de Lagrange son

$$m\ddot r - mr\dot\varphi^2 = \frac{2eq}{r}, \qquad \frac{d}{dt}\left(mr^2\dot\varphi\right) = 0, \qquad m\ddot z = 0.$$
{{< /details >}}

## Problema 3

Una partícula de masa $m$ con energía total $\mathcal E$ se mueve en un pozo de
potencial $U(x)$. Halle el período $T$ de su movimiento si:

a) $U(x) = U_0\dfrac{x^2}{a^2}$ para $x\leq 0$ y $U(x) = U_0\dfrac{x^2}{b^2}$
para $x\geq 0$.

b) $U(x) = U_0e^{-x^2/a^2}$ para $x\leq 0$ y $U(x) = U_0e^{x^2/b^2}$ para $x\geq
0$.

{{< details "Solución de a)" >}}
Cada lado es medio oscilador armónico. En el lado izquierdo $\omega_a =
\dfrac{1}{a}\sqrt{\dfrac{2U_0}{m}}$ y en el derecho $\omega_b =
\dfrac{1}{b}\sqrt{\dfrac{2U_0}{m}}$. La partícula pasa medio período en cada
lado:

$$T = \frac{\pi}{\omega_a} + \frac{\pi}{\omega_b} = \pi(a+b)\sqrt{\frac{m}{2U_0}}.$$

El período no depende de la energía.
{{< /details >}}

**Nota:** el inciso b) está copiado como aparece en el examen. Con el signo
menos en $e^{-x^2/a^2}$ no hay pozo para $x\leq 0$: la partícula escapa hacia la
izquierda y no hay período. La solución supone que es un error de impresión y
usa $e^{x^2/a^2}$.

{{< details "Solución de b)" >}}
El mínimo del pozo es $U_0$, en $x=0$, así que hay oscilación si $\mathcal E >
U_0$. Los puntos de retorno cumplen $U(x)=\mathcal E$:

$$x_1 = -a\sqrt{\ln\frac{\mathcal E}{U_0}}, \qquad x_2 = b\sqrt{\ln\frac{\mathcal E}{U_0}}.$$

El período es dos veces el tiempo de $x_1$ a $x_2$:

$$T = \sqrt{2m}\int_{x_1}^{x_2}\frac{dx}{\sqrt{\mathcal E-U(x)}}.$$

Con $x=-as$ en el lado izquierdo y $x=bs$ en el derecho, las dos integrales son
iguales salvo el factor $a$ o $b$:

$$T = (a+b)\sqrt{\frac{2m}{U_0}}\int_0^{\sqrt{\ln(\mathcal E/U_0)}}\frac{ds}{\sqrt{\mathcal E/U_0-e^{s^2}}}.$$

Esta integral no se expresa con funciones elementales. A diferencia de a), el
período depende de la energía: disminuye cuando $\mathcal E$ crece.

Para oscilaciones pequeñas, $\mathcal E\to U_0$ y $e^{s^2}\approx 1+s^2$. La
integral tiende a $\pi/2$ y se recupera el resultado de a):

$$T \to \pi(a+b)\sqrt{\frac{m}{2U_0}}.$$
{{< /details >}}

## Problema 4

Una partícula de masa $m$ se mueve en un campo central. Determine las distancias
máxima y mínima, respecto al origen de coordenadas, si el potencial es:

a) $U = \dfrac{a}{r^2}$

b) $U = \dfrac{a}{r^2} + br^2$, $a>0$

{{< details "Solución" >}}
En los puntos de retorno $\dot r=0$, es decir, $\mathcal E = U(r) +
\dfrac{L^2}{2mr^2}$. Definimos $A = a + \dfrac{L^2}{2m}$.

**a)** Si $A>0$, la condición $\mathcal E = A/r^2$ tiene una sola raíz:

$$r_{min} = \sqrt{\frac{A}{\mathcal E}}.$$

No hay distancia máxima: la partícula se aleja al infinito. Si $A<0$ no hay
distancia mínima y la partícula puede caer al centro. En ese caso, si $\mathcal
E<0$, la distancia máxima es $r_{max} = \sqrt{|A|/|\mathcal E|}$.

**b)** La condición es $br^4 - \mathcal Er^2 + A = 0$. Para $b>0$:

$$r^2_{max,\,min} = \frac{\mathcal E \pm \sqrt{\mathcal E^2-4bA}}{2b}.$$

Hace falta que $\mathcal E\geq 2\sqrt{bA}$. En la igualdad la órbita es
circular.
{{< /details >}}

## Problema 5

Una partícula con masa $m$, energía $\mathcal E$ y momento angular $\vec L$ se
mueve en un campo central atractivo $U=ar^2$. Halle la ley de variación de la
coordenada radial, $r=r(t)$, de la partícula, si en el instante inicial, $t=0$,
se encontraba en el punto máximo de su trayectoria.

{{< details "Solución" >}}
Partimos de la energía, multiplicada por $r^2$:

$$\frac{m}{2}r^2\dot r^2 = \mathcal Er^2 - ar^4 - \frac{L^2}{2m}.$$

Con $u=r^2$ y $\dot u = 2r\dot r$:

$$\dot u^2 = \frac{8}{m}\left(\mathcal Eu - au^2 - \frac{L^2}{2m}\right).$$

Derivamos respecto del tiempo:

$$\ddot u + \frac{8a}{m}u = \frac{4\mathcal E}{m}.$$

Es un oscilador de frecuencia $2\omega$, con $\omega=\sqrt{2a/m}$, alrededor de
$u=\mathcal E/2a$. En $t=0$ está en su máximo, así que

$$r(t) = \sqrt{\frac{\mathcal E}{2a} + \sqrt{\frac{\mathcal E^2}{4a^2}-\frac{L^2}{2ma}}\,\cos\left(2\sqrt{\frac{2a}{m}}\,t\right)}.$$
{{< /details >}}
