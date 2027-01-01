---
title: "Mecánica Clásica II: tarea 2, 2021-I"
layout: "exam"
exam: "Tarea 2"
semester: "2021-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1mZ0ff-djg2nKoV_09q7VfgR-_PQ7QBw8/view"
date: 2027-01-01
draft: false
math: true
---

La tarea de las ecuaciones de movimiento de 2021 —distinta en todo a la
secuencia de 2022—: la hélice, los lagrangianos exóticos, el péndulo paramétrico
y la integrabilidad.

## Problema 1

**(a)** Una partícula se mueve a lo largo de una hélice dada por las ecuaciones
$\rho=az$ y $\varphi=-bz$ ($a$ y $b$ son constantes) en un campo gravitatorio
con aceleración de magnitud $g$. Demuestre que la ecuación de movimiento está
dada por

$$
(a^2b^2z^2+a^2+1)\ddot z+a^2b^2z\dot z^2+g=0
$$

**(b)** El lagrangiano de un sistema viene dado por

$$
L=\frac12m(a\dot x^2+2b\dot x\dot y+c\dot y^2)-\frac12k(ax^2+2bxy+cy^2)
$$

donde $a$, $b$ y $c$ son constantes tales que $ac\neq b^2$. Calcule y resuelva
las ecuaciones de movimiento. ¿Qué sistema describe $L$? ¿Qué tiene de especial
la situación $ac=b^2$?

{{< details "Solución" >}}

**(a)** La hélice ata las tres coordenadas cilíndricas a la altura:
$\dot\rho=a\dot z$ y $\dot\varphi=-b\dot z$, y la energía cinética se vuelve de
una sola variable:

$$
T=\frac12m(\dot\rho^2+\rho^2\dot\varphi^2+\dot z^2)=\frac12m(a^2+a^2b^2z^2+1)\dot z^2
$$

El momento es $p_z=m(a^2+a^2b^2z^2+1)\dot z$ y su derivada temporal aporta el
término $2ma^2b^2z\dot z^2$ por la regla de la cadena, del que el $\partial
L/\partial z=ma^2b^2z\dot z^2-mg$ resta la mitad. El resultado es exactamente la
ecuación impresa —y se lee de un vistazo: la masa efectiva crece con $z$ porque
la hélice se abre, y el término centrífugo $a^2b^2z\dot z^2$ es el precio
cinético de esa apertura.

**(b)** La trampa del enunciado es que la misma matriz aparece en la energía
cinética y en la potencial. Las ecuaciones son

$$
mA\ddot{\mathbf q}+kA\mathbf q=0
\quad\Rightarrow\quad
\ddot{\mathbf q}=-\frac{k}{m}\mathbf q
$$

porque $ac\neq b^2$ hace la matriz invertible y se cancela. El sistema es el
**oscilador armónico isótropo disfrazado**: cualquier combinación de las
coordenadas oscila con la misma frecuencia $\sqrt{k/m}$, y la forma cruzada solo
revestía los ejes. Cuando $ac=b^2$ la forma degenera —su determinante se anula—
y una dirección entera del espacio de configuración desaparece del lagrangiano:
el sistema pierde un grado de libertad dinámico, el caso singular donde la
teoría de oscilaciones pequeñas tiene un modo cero.

{{< /details >}}

## Problema 2

Halle las ecuaciones de movimiento para los siguientes lagrangianos:

**(a)** El lagrangiano sin tiempo explícito

$$
L(x,\dot x)=e^{x^2-\dot x}+2\dot xe^{-x^2}\int_0^{\dot x}e^{-y^2}dy
$$

**(b)** El lagrangiano dependiente del tiempo

$$
L(x,\dot x,t)=\frac12m(\dot x^2-\omega^2x^2)e^{\gamma t}
$$

donde $\omega$ y $\gamma$ son constantes positivas.

{{< details "Solución" >}}

**(a)** Es el ejercicio de cálculo formal puro: la ecuación de Euler-Lagrange se
escribe derivando la estructura compuesta —el momento $p=\partial L/\partial\dot
x$ combina la exponencial con la regla de Leibniz sobre la integral, cuya
derivada respecto al límite es el integrando mismo, y la ecuación resultante es
la forma explícita aunque immanejable de una dinámica que ninguna intuición
newtoniana anticiparía. El punto del problema es exactamente ese: la maquinaria
lagrangiana no pregunta si el lagrangiano es razonable.

**(b)** Este lagrangiano dependiente del tiempo es el caballo clásico del
amortiguamiento. El momento es $p=m\dot xe^{\gamma t}$ y su derivada total
aporta el arrastre:

$$
\frac{d}{dt}(m\dot xe^{\gamma t})+m\omega^2xe^{\gamma t}=0
\quad\Rightarrow\quad
\ddot x+\gamma\dot x+\omega^2x=0
$$

la ecuación exacta del oscilador amortiguado. La lección es famosa: un sistema
disipativo, que no conserva energía, admite una descripción lagrangiana pura al
precio de una dependencia explícita en el tiempo —la exponencial es el peso que
simula la pérdida, y la solución $x=Ae^{-\gamma t/2}\cos(\Omega t+\delta)$ con
$\Omega^2=\omega^2-\gamma^2/4$ muestra incluso la reducción de frecuencia
correcta.

{{< /details >}}

## Problema 3

Encuentre la ecuación de movimiento de un péndulo paramétrico de masa $m$ cuya
longitud se hace variar de la forma $l=l_0(1+b\,\mathrm{sen}\,\omega t)$.

{{< details "Solución" >}}

La longitud es una función prescrita del tiempo, así que el único grado de
libertad es el ángulo $\theta$ con la vertical. La velocidad del extremo tiene
la parte radial —impuesta, $\dot l$— y la parte tangencial $l\dot\theta$:

$$
T=\frac12m(\dot l^2+l^2\dot\theta^2),
\qquad
V=-mgl\cos\theta
$$

La ecuación de Euler-Lagrange para $\theta$ arrastra la variación de la
longitud:

$$
\frac{d}{dt}(ml^2\dot\theta)+mgl\,\mathrm{sen}\,\theta=0
\quad\Rightarrow\quad
\ddot\theta+2\frac{\dot l}{l}\dot\theta+\frac{g}{l}\,\mathrm{sen}\,\theta=0
$$

El término $2\dot l\dot\theta/l$ es la modulación paramétrica: cuando la
longitud crece actúa como amortiguamiento y cuando decrece como amplificación, y
sincronizado con la oscilación es exactamente el mecanismo del columpio —la
resonancia paramétrica que la tarea de 2022 explora en el régimen lineal.

{{< /details >}}

## Problema 4

El lagrangiano de un sistema esclerónomo con tres grados de libertad viene dado
por

$$
L=\frac12m\left(\dot r^2+r^2\dot\theta^2+(a-r)^2\dot\varphi^2\right)
$$

en coordenadas esféricas, donde $m$ es la masa de la partícula y $a>0$.

**(a)** Demuestre que el sistema es integrable.

**(b)** Obtenga las correspondientes integrales primeras.

{{< details "Solución" >}}

**(a)** El lagrangiano es energía cinética pura —no hay potencial— y dos de las
tres coordenadas son cíclicas: ni $\theta$ ni $\varphi$ aparecen. Un sistema
autónomo con dos coordenadas cíclicas en tres dimensiones tiene tres constantes
independientes en involución —la energía y los dos momentos conjugados— y por el
teorema de Liouville es integrable exactamente.

**(b)** Las tres integrales primeras se escriben directo:

$$
p_\theta=mr^2\dot\theta=\text{const},
\qquad
p_\varphi=m(a-r)^2\dot\varphi=\text{const},
\qquad
E=\frac12m(\dot r^2+r^2\dot\theta^2+(a-r)^2\dot\varphi^2)=\text{const}
$$

La física se lee en la estructura: el momento radial efectivo queda gobernado
por un potencial efectivo que las dos constantes angulares construyen, y el
problema de tres dimensiones colapsa a la cuadratura unidimensional que es la
firma de todo sistema integrable.

{{< /details >}}

## Problema 5

La energía cinética de un sistema dinámico es

$$
T=\frac12(q_1^2+q_2^2)(\dot q_1^2+\dot q_2^2)
$$

y la energía potencial es $V=1/(q_1^2+q_2^2)$. Demuestre que la relación entre
$q_1$ y $q_2$ es

$$
a^2q_1^2+b^2q_2^2+2abq_1q_2\cos\gamma=\mathrm{sen}^2\gamma
$$

donde $a$, $b$, $\gamma$ son constantes de integración.

{{< details "Solución" >}}

La forma impresa es la firma inconfundible de un oscilador bidimensional: es
exactamente el lugar geométrico de dos movimientos armónicos de la misma
frecuencia, $q_1=a^{-1}\mathrm{sen}(\tau+\delta_1)$ y
$q_2=b^{-1}\mathrm{sen}(\tau+\delta_2)$ con diferencia de fase $\gamma$ —la
elipse de Lissajous de frecuencias iguales. La demostración consiste en
desenmascarar ese oscilador: la métrica cinética conforme
$(q_1^2+q_2^2)(dq_1^2+dq_2^2)$ se aplana reparametrizando el tiempo con el
propio factor conforme, y en el tiempo nuevo la dinámica conserva la energía del
oscilador armónico cuyas elipses son la respuesta. Las tres constantes $a$, $b$,
$\gamma$ son las amplitudes y la fase relativa del par de oscilaciones —dos
grados de libertad, dos amplitudes y una fase, exactamente las constantes de
integración que las condiciones iniciales fijan.

{{< /details >}}
