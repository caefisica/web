---
title: "Física Moderna I: práctica dirigida 4, 2020-I"
layout: "exam"
exam: "Práctica dirigida 4"
semester: "2020-I"
original: "https://drive.google.com/file/d/1Sjo2abuTYwCaBCoDZhmVY0UiNe3FyPnj/view"
date: 2026-12-22
draft: false
math: true
---

Aplicaciones de las transformaciones de Lorentz. Práctica del 3 de julio
de 2020. El número entre paréntesis es el que lleva cada problema en el _Curso
de física moderna_ de Virgilio Acosta.

## Problema 1

**(5-1)** Una barra rígida, de 1 m de largo, es medida por dos observadores, uno
en reposo con respecto a la barra y el segundo moviéndose con respecto al
primero a lo largo de la longitud de la barra. ¿A qué velocidad debe moverse el
observador para observar la barra contraída a 0,999 m y 0,500 m?

{{< details "Solución" >}}

De $L=L_0\sqrt{1-v^2/c^2}$ se despeja $v=c\sqrt{1-(L/L_0)^2}$:

$$
v = c\sqrt{1-0{,}999^2} = 0{,}0447c, \qquad v = c\sqrt{1-0{,}500^2} = 0{,}866c
$$

{{< /details >}}

## Problema 2

**(5-2)** Determine las dimensiones y forma de una placa de 1 m cuadrado que se
mueve alejándose de un observador en línea recta a lo largo de su base, a la
velocidad relativa de $0{,}80c$. Compare el área de la placa cuando está en
reposo con el área medida cuando está en movimiento.

{{< details "Solución" >}}

Solo se contrae la base, que es paralela al movimiento:
$1\ \text{m}\times\sqrt{1-0{,}64}=0{,}60$ m. La altura sigue siendo 1 m. La
placa se ve como un rectángulo de 0,60 m por 1 m, con un área de 0,60 m², el 60
% del área en reposo.

{{< /details >}}

## Problema 3

**(5-3)** Una barra de 1 m que se mueve paralelamente a su longitud es medida
cuando su velocidad es $0{,}98c$. ¿Cuál es la longitud de esta barra comparada
con su longitud de reposo?

{{< details "Solución" >}}

$L = 1\ \text{m}\times\sqrt{1-0{,}98^2} = 0{,}20$ m. Es la quinta parte de la
longitud en reposo.

{{< /details >}}

## Problema 4

**(5-4)** Una estación de radar situada en la Tierra observa a una nave espacial
A, que viaja a la velocidad de $0{,}8c$, perseguida por una segunda nave B,
situada a 10 000 m de la primera, y que se desplaza a la velocidad de $0{,}98c$.
¿Cuánto tiempo le lleva a la nave B alcanzar a la nave A según el reloj de B?
¿Según la estación de radar?

{{< details "Solución" >}}

La distancia y las dos velocidades están medidas por la estación. Para ella, la
separación disminuye a $0{,}98c-0{,}8c=0{,}18c$:

$$
t = \frac{10^4\ \text{m}}{0{,}18\times3{,}00\times10^{8}\ \text{m/s}} = 1{,}85\times10^{-4}\ \text{s}
$$

El reloj de B está presente al inicio y en el encuentro, así que mide el tiempo
propio:

$$
t_B = t\sqrt{1-0{,}98^2} = 3{,}69\times10^{-5}\ \text{s}
$$

{{< /details >}}

## Problema 5

**(5-5)** Un péndulo «segundero» necesita dos segundos para completar un ciclo
(1 s para oscilar en cada dirección). ¿Cuál será el periodo de este péndulo
medido por un observador que viaja a la velocidad de $0{,}80c$?

{{< details "Solución" >}}

El tiempo propio es de 2 s:

$$
T = \frac{T_0}{\sqrt{1-v^2/c^2}} = \frac{2\ \text{s}}{0{,}60} = 3{,}3\ \text{s}
$$

{{< /details >}}

## Problema 6

**(5-6)** ¿Qué tan rápido tendrá que viajar una nave para que un intervalo de 1
año medido por un observador en la nave sea de 2 años medido por un observador
terrestre estacionario?

{{< details "Solución" >}}

Hace falta $\gamma=2$:

$$
v = c\sqrt{1-\frac1{\gamma^2}} = c\sqrt{0{,}75} = 0{,}866c
$$

{{< /details >}}

## Problema 7

**(5-7)** Un pasajero viaja en un tren que se mueve a la velocidad de $0{,}75c$.
Cuando el tren pasa frente a la plataforma de una estación, un dependiente
levanta un reloj y después lo deja. Si el pasajero observa que el dependiente
sostuvo el reloj durante 8,0 s, ¿qué tanto tiempo piensa el dependiente haberlo
sostenido?

{{< details "Solución" >}}

Para el dependiente, los dos hechos ocurren en el mismo lugar. Él mide el tiempo
propio:

$$
\Delta t_0 = \Delta t\sqrt{1-\frac{v^2}{c^2}} = 8{,}0\sqrt{1-0{,}75^2} = 5{,}3\ \text{s}
$$

{{< /details >}}

## Problema 8

**(5-12)** Muestre que el volumen de un cubo que se mueve a la velocidad $v$ en
la dirección paralela a uno de los bordes es

$$
V = V_0\sqrt{1-\frac{v^2}{c^2}}
$$

donde $V_0$ es el volumen en reposo.

{{< details "Solución" >}}

Sea $L_0$ el borde en reposo, con $V_0=L_0^3$. Solo se contrae el borde paralelo
al movimiento, y los otros dos no cambian:

$$
V = L_0\sqrt{1-\frac{v^2}{c^2}}\;L_0\,L_0 = V_0\sqrt{1-\frac{v^2}{c^2}}
$$

{{< /details >}}

## Problema 9

**(5-11)** Una barra rígida hace un ángulo de $\theta_2=37^\circ$ con respecto
al eje $x_2$. ¿A qué velocidad debe moverse la barra paralelamente al eje $x_1$
para que parezca formar un ángulo $\theta_1=45^\circ$?

{{< details "Solución" >}}

La barra está en reposo en $S_2$. En $S_1$ su proyección sobre $x$ se contrae y
su proyección sobre $y$ no cambia:

$$
\tan\theta_1 = \frac{\tan\theta_2}{\sqrt{1-v^2/c^2}} \quad\Rightarrow\quad \sqrt{1-\frac{v^2}{c^2}} = \frac{\tan37^\circ}{\tan45^\circ} = 0{,}754
$$

Entonces $v=c\sqrt{1-0{,}754^2}=0{,}66c$.

{{< /details >}}

## Problema 10

**(5-13)** Un astrónomo dispara un láser pulsante, y 1,3 s después el pulso
llega a la Luna, situada a una distancia de $3{,}9\times10^{8}$ m. Un observador
que viaja en la misma dirección del pulso ve los dos eventos (o sea, el disparo
y la llegada a la Luna) como un solo evento. ¿Cuál es la velocidad de este
observador?

{{< details "Solución" >}}

Para que los dos eventos sean uno solo, el observador tendría que medir $\Delta
x_2=0$ y $\Delta t_2=0$. De $\Delta x_2=\gamma(\Delta x_1-v\,\Delta t_1)=0$:

$$
v = \frac{\Delta x_1}{\Delta t_1} = \frac{3{,}9\times10^{8}\ \text{m}}{1{,}3\ \text{s}} = 3{,}0\times10^{8}\ \text{m/s} = c
$$

Es la velocidad del propio pulso. Ningún observador puede alcanzarla: es solo un
caso límite. Para un observador con $v$ cercana a $c$, el tiempo entre los dos
eventos es $\Delta t_1\sqrt{(1-\beta)/(1+\beta)}$, que se acerca a cero sin
llegar a serlo.

{{< /details >}}
