---
title: "Mecánica Clásica I: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/1mWJV_eWvYw2WxDdwZCUBFL9m8dSTwCTS/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Determine y discuta el movimiento de un cuerpo que cae bajo la acción de la
fuerza gravitacional cerca a la superficie terrestre cuando la resistencia del
aire es proporcional al cuadrado de su velocidad. Encuentre y grafique la
velocidad en función de la coordenada ($V(x)$).

{{< details "Solución" >}}
Medimos $x$ hacia abajo desde el punto donde el cuerpo se suelta en reposo. Con
$\dot V = V\,dV/dx$:

$$mV\frac{dV}{dx} = mg - bV^2.$$

Con $w=V^2$ la ecuación es lineal: $\dfrac{m}{2}\dfrac{dw}{dx} = mg-bw$. La
solución con $w(0)=0$ da

$$V(x) = \sqrt{\frac{mg}{b}\left(1-e^{-2bx/m}\right)}.$$

Al inicio $V\approx\sqrt{2gx}$, como en la caída libre. Después de una distancia
de unas cuantas veces $m/2b$, la velocidad casi no cambia y vale
$V_T=\sqrt{mg/b}$, la velocidad límite.
{{< /details >}}

## Problema 2

Una masa de 1 kg es atada a un resorte vertical y lo estira 0.2 m. El peso es
luego comprimido contra el resorte 1.5 m y se suelta (oscila). ¿El movimiento es
infra amortiguado, sobre amortiguado o críticamente amortiguado? Determine la
posición del peso para cualquier tiempo $t$, si la fuerza de retardo que actúa
es numéricamente igual a 14 veces la rapidez instantánea.

{{< details "Solución" >}}
La constante del resorte es $k = \dfrac{mg}{0.2} = \dfrac{9.8}{0.2} = 49$ N/m.
Medimos $x$ desde el equilibrio, hacia abajo:

$$\ddot x + 14\dot x + 49x = 0.$$

La ecuación característica $(s+7)^2=0$ tiene una raíz doble. El movimiento es
críticamente amortiguado y el peso no llega a oscilar. Tomamos los 1.5 m desde
la posición de equilibrio, así que $x(0)=-1.5$ y $\dot x(0)=0$:

$$x(t) = -1.5\,(1+7t)\,e^{-7t}\ \text{m}.$$
{{< /details >}}

## Problema 3

Para la fuerza $\vec F = -kx\,\hat\imath$, donde $k$ es constante, que actúa
sobre una partícula de masa $m$:

a) Demuestre que la fuerza es conservativa. Calcule la energía potencial de la
partícula.

b) Dibuje los posibles gráficos asociados con el potencial. A partir de estos
gráficos y la conservación de la energía discuta los movimientos posibles para
esta partícula.

{{< details "Solución" >}}
**a)** La fuerza solo tiene componente $x$ y solo depende de $x$, así que
$\nabla\times\vec F=0$ y la fuerza es conservativa. Con $U(0)=0$:

$$U(x) = -\int_0^x(-kx')\,dx' = \frac{k}{2}x^2.$$

**b)** Si $k>0$, el gráfico es una parábola que se abre hacia arriba. La energía
cumple $E\geq 0$ y la partícula oscila entre $x=\pm\sqrt{2E/k}$ con frecuencia
$\sqrt{k/m}$. Con $E=0$ está en reposo en el origen.

Si $k<0$, la parábola se abre hacia abajo y el origen es un equilibrio
inestable:

- Con $E<0$ la partícula llega a $|x|=\sqrt{2E/k}$, se detiene y se aleja.
- Con $E>0$ pasa por el origen y sigue hasta el infinito.
- Con $E=0$ se acerca al origen sin llegar en un tiempo finito, o se aleja de
  él.

Si $k=0$, no hay fuerza y la velocidad es constante.
{{< /details >}}

## Problema 4

Una partícula de masa $m$ está sujeta a la acción de una fuerza dada por $\vec
F = -k\dfrac{\vec r}{r^3}$. La partícula pasa por el punto $\vec r_0$ con
velocidad $\vec V_0$, donde $\vec r_0=(x_0,y_0,0)$ y $\vec V_0=(u_1,u_2,0)$.

a) Argumente que el movimiento está confinado al plano $XY$, y demuestre que las
coordenadas cartesianas de la trayectoria cumplen

$$A_1x + A_2y + \frac{L^2}{mk} = (x^2+y^2)^{1/2},$$

donde $L$ es la magnitud del momento angular $\vec L=\vec r\times\vec p=(0,0,L)$
y $A_1$, $A_2$ son constantes que cumplen la relación

$$A_1^2+A_2^2 = 1+\frac{2L^2E}{mk^2},$$

y la energía está dada por $E=\frac{1}{2}mv^2-\dfrac{k}{r}$.

{{< details "Solución" >}}
La fuerza es central, así que el torque $\vec r\times\vec F$ es cero y $\vec L$
es constante. Al inicio $\vec r_0$ y $\vec V_0$ están en el plano $XY$, y por
eso $\vec L$ apunta a lo largo de $z$. Como $\vec r\cdot\vec L=0$ en todo
momento, la partícula no sale del plano.

Consideremos el vector

$$\vec A = \frac{\vec r}{r} - \frac{\vec p\times\vec L}{mk}.$$

Es constante. Para verlo usamos $\dfrac{d}{dt}\dfrac{\vec r}{r} = \dfrac{\vec
L\times\vec r}{mr^3}$ y

$$\frac{d}{dt}\frac{\vec p\times\vec L}{mk} = \frac{\vec F\times\vec L}{mk} = -\frac{\vec r\times\vec L}{mr^3} = \frac{\vec L\times\vec r}{mr^3}.$$

Las dos derivadas son iguales y se cancelan. Además $\vec A$ está en el plano
$XY$: $\vec A=(A_1,A_2,0)$. Lo multiplicamos por $\vec r$, con $\vec r\cdot(\vec
p\times\vec L) = L^2$:

$$A_1x+A_2y = r - \frac{L^2}{mk},$$

que es la ecuación pedida. Para el módulo usamos $|\vec p\times\vec L|^2 =
p^2L^2$:

$$A^2 = 1 - \frac{2L^2}{mkr} + \frac{p^2L^2}{m^2k^2} = 1 + \frac{2L^2}{mk^2}\left(\frac{p^2}{2m}-\frac{k}{r}\right) = 1+\frac{2L^2E}{mk^2}.$$
{{< /details >}}
