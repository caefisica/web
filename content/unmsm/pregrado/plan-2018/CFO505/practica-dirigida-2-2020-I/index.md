---
title: "Física Moderna I: práctica dirigida 2, 2020-I"
layout: "exam"
exam: "Práctica dirigida 2"
semester: "2020-I"
original: "https://drive.google.com/file/d/1vB84OLbQ7iZFDppnwxLjWUmtTCbiXwfd/view"
date: 2026-12-22
draft: false
math: true
---

Relatividad clásica. Práctica del 16 de junio de 2020. El número entre
paréntesis es el que lleva cada problema en el _Curso de física moderna_ de
Virgilio Acosta.

## Problema 1

**(3-1)** Una estación de radar fijada a la Tierra rastrea dos naves muy rápidas
que se aproximan una a la otra a velocidades de $0{,}60c$ y $0{,}80c$,
respectivamente, donde $c$ es la velocidad de la luz. ¿Cuál es la velocidad con
que se aproximan entre sí las dos naves según un astronauta situado en una de
ellas de acuerdo con las transformaciones galileanas?

{{< details "Solución" >}}

Las velocidades se suman: $0{,}60c+0{,}80c=1{,}40c$. El resultado supera a $c$.
Esto muestra que las transformaciones de Galileo no sirven a estas velocidades.

{{< /details >}}

## Problema 2

**(3-2)** Una partícula en un sistema estacionario $S_1$ tiene una posición dada
por $x_1=30t_1+10t_1^2$, donde $t_1$ se expresa en segundos y $x_1$ en metros.
Encuentre expresiones para la posición, velocidad y aceleración medidas por un
observador que se mueve en la dirección $x$ positiva a la velocidad de 100 m/s.
Suponga que $t_1=t_2=0$ cuando los sistemas $S_1$ y $S_2$ coinciden.

{{< details "Solución" >}}

En la transformación de Galileo, $t_2=t_1=t$ y $x_2=x_1-100t$. En unidades del
SI:

$$
x_2 = 10t^2-70t, \qquad v_2 = 20t-70, \qquad a_2 = 20
$$

La aceleración es la misma en los dos sistemas.

{{< /details >}}

## Problema 3

**(3-5)** Un elevador se mueve verticalmente hacia arriba a una velocidad
constante de 5,0 m/s. Cuando está a 10 m sobre el piso, una persona sobre el
piso tira una pelota verticalmente hacia arriba con una velocidad de 20 m/s.
Escriba las expresiones que representan la posición, velocidad y aceleración de
la pelota con respecto a la persona en el piso y a la persona en el elevador.

{{< details "Solución" >}}

Se toma $t=0$ en el lanzamiento, el eje $y$ hacia arriba y $g=9{,}8$ m/s². Todo
va en unidades del SI.

Respecto a la persona en el piso:

$$
y_1 = 20t-4{,}9t^2, \qquad v_1 = 20-9{,}8t, \qquad a_1 = -9{,}8
$$

El elevador está en $10+5t$. Respecto a la persona en el elevador:

$$
y_2 = y_1-(10+5t) = -10+15t-4{,}9t^2, \qquad v_2 = 15-9{,}8t, \qquad a_2 = -9{,}8
$$

{{< /details >}}

## Problema 4

**(3-6)** En $t_1=0$ una pelota es lanzada desde $O_1$ en el sistema
estacionario $S_1$ con una velocidad inicial $v_0=30$ m/s a un ángulo de
$60^\circ$ como se ve en la figura 3-5. Los sistemas $S_1$ y $S_2$ coinciden en
$t_1=0$, y el sistema $S_2$ se mueve en la dirección $x_1$ positiva a la
velocidad de 10 m/s. Escriba las expresiones para la posición y para las
componentes rectangulares de la velocidad y de la aceleración de la pelota
vistas desde los sistemas $S_1$ y $S_2$.

**Nota:** la figura 3-5 es del libro y no está en la hoja. En ella, el ángulo se
mide desde el eje $x_1$ horizontal y $S_2$ se mueve en la dirección $+x_1$.

{{< details "Solución" >}}

Las componentes iniciales son $30\cos60^\circ=15$ m/s y
$30\operatorname{sen}60^\circ=26$ m/s. En unidades del SI, desde $S_1$:

$$
x_1 = 15t, \quad y_1 = 26t-4{,}9t^2, \quad v_{1x} = 15, \quad v_{1y} = 26-9{,}8t
$$

Desde $S_2$ se resta la velocidad de 10 m/s en $x$:

$$
x_2 = 5t, \quad y_2 = 26t-4{,}9t^2, \quad v_{2x} = 5, \quad v_{2y} = 26-9{,}8t
$$

La aceleración es la misma en los dos sistemas: $a_x=0$ y $a_y=-9{,}8$ m/s².

{{< /details >}}

## Problema 5

**(3-7)** Dos puntos A y B están separados dos kilómetros sobre la misma orilla
de un río. De dos hombres que están haciendo el viaje redondo de A a B y de
regreso a A, el primero rema en un bote a 8,0 km/h con respecto al agua,
mientras que el segundo camina por la orilla a 8,0 km/h. (a) Si la velocidad de
la corriente es de 4,0 km/h de A a B, ¿cuál es el tiempo para que cada hombre
haga el viaje completo? (b) ¿Cuál es la velocidad del hombre que camina con
respecto al hombre en el bote, en el viaje de A a B?

{{< details "Solución" >}}

a) El bote va a $8+4=12$ km/h a favor de la corriente y a $8-4=4$ km/h en
contra:

$$
t_\text{bote} = \frac{2}{12}+\frac{2}{4} = 0{,}67\ \text{h} = 40\ \text{min}, \qquad t_\text{pie} = \frac{4}{8} = 0{,}50\ \text{h} = 30\ \text{min}
$$

b) De A a B, la velocidad del que camina respecto al del bote es $8-12=-4$ km/h.
El del bote lo ve quedarse atrás a 4 km/h.

{{< /details >}}

## Problema 6

**(3-8)** Un hombre que puede remar en un bote a 5,0 km/h en agua tranquila
desea cruzar un río de 1,0 km de ancho que corre a la velocidad de 3,0 km/h. (a)
¿A qué ángulo con respecto a la orilla debe dirigir el bote para alcanzar
exactamente el punto opuesto del que parte? (b) ¿Cuál es el tiempo requerido
para cruzar el río?

{{< details "Solución" >}}

a) La componente de la velocidad del bote a lo largo de la orilla debe cancelar
la corriente:

$$
5{,}0\cos\theta = 3{,}0 \quad\Rightarrow\quad \theta = 53^\circ
$$

El bote apunta a $53^\circ$ de la orilla, río arriba.

b) La componente perpendicular a la orilla es
$5{,}0\operatorname{sen}\theta=4{,}0$ km/h. El tiempo es $1{,}0/4{,}0=0{,}25$ h,
es decir, 15 min.

{{< /details >}}

## Problema 7

**(3-9)** En la figura, un río de anchura $L$ fluye con velocidad constante $v$.
El nadador A hace un viaje redondo SRS paralelo a la orilla y el nadador B hace
un viaje redondo STS perpendicular a la orilla. Si la velocidad de cada nadador
con respecto al agua es $c$, muestre que:

(a) el tiempo de viaje redondo SRS es

$$
t_\parallel = \frac{2Lc}{c^2-v^2}
$$

(b) el tiempo para el viaje redondo STS es

$$
t_\perp = \frac{2L}{\sqrt{c^2-v^2}}
$$

**Nota:** la hoja no incluye la figura, que es la 3-6 del libro. En ella, las
distancias SR y ST son iguales a $L$.

{{< details "Solución" >}}

a) El nadador A va a $c+v$ a favor de la corriente y a $c-v$ en contra:

$$
t_\parallel = \frac{L}{c+v}+\frac{L}{c-v} = \frac{2Lc}{c^2-v^2}
$$

b) El nadador B debe apuntar río arriba para no ser arrastrado. Una componente
de su velocidad, igual a $v$, cancela la corriente. La otra, perpendicular a la
orilla, vale $\sqrt{c^2-v^2}$ a la ida y a la vuelta:

$$
t_\perp = \frac{2L}{\sqrt{c^2-v^2}}
$$

El cociente es $t_\parallel/t_\perp=1/\sqrt{1-v^2/c^2}$. El mismo cálculo se usa
en el experimento de Michelson y Morley.

{{< /details >}}

## Problema 8

**(3-10)** Dos niños están jugando con pelotas idénticas, cada una de 0,080 kg
de masa, en el pasillo de un aeroplano que viaja a la velocidad de 150 m/s. Cada
uno tira una pelota al otro a velocidades de 20 m/s con respecto al aeroplano.
Determine el momento total y la energía cinética, cuando las pelotas están en
vuelo, según las mide (a) un pasajero en el aeroplano y (b) un observador en la
Tierra. Explique si son invariantes el momento y la energía cinética.

{{< details "Solución" >}}

Los niños se tiran las pelotas a lo largo del pasillo, en la dirección del
vuelo.

a) Para el pasajero, las velocidades son $+20$ y $-20$ m/s. El momento total es
cero y la energía cinética es

$$
K = 2\times\frac12\times0{,}080\times20^2 = 32\ \text{J}
$$

b) Para el observador en la Tierra, las velocidades son 170 y 130 m/s:

$$
p = 0{,}080\,(170+130) = 24\ \text{kg·m/s}, \qquad K = \frac12\times0{,}080\,(170^2+130^2) = 1832\ \text{J}
$$

Ni el momento ni la energía cinética son invariantes: su valor depende del
observador. Lo que vale para todos los observadores inerciales es que el momento
total se conserva.

{{< /details >}}

## Problema 9

**(3-11)** Un átomo radiactivo emite una partícula $\alpha$ a la velocidad de
$5{,}0\times10^{6}$ m/s con respecto al átomo. Si el átomo se mueve en la
dirección opuesta a la velocidad de $3{,}0\times10^{5}$ m/s con respecto al
laboratorio, determine la energía cinética y el momento de la partícula $\alpha$
como se observan (a) desde el átomo en movimiento y (b) por un observador
estacionario en el laboratorio.

{{< details "Solución" >}}

La masa de la partícula $\alpha$ es $6{,}64\times10^{-27}$ kg.

a) Desde el átomo, $v=5{,}0\times10^{6}$ m/s:

$$
p = mv = 3{,}3\times10^{-20}\ \text{kg·m/s}, \qquad K = \frac12mv^2 = 8{,}3\times10^{-14}\ \text{J} = 0{,}52\ \text{MeV}
$$

b) En el laboratorio, $v=5{,}0\times10^{6}-0{,}3\times10^{6}=4{,}7\times10^{6}$
m/s:

$$
p = 3{,}1\times10^{-20}\ \text{kg·m/s}, \qquad K = 7{,}3\times10^{-14}\ \text{J} = 0{,}46\ \text{MeV}
$$

{{< /details >}}

## Problema 10

**(3-12)** Un sistema $S_2(x_2,y_2)$ se desplaza con movimiento de traslación
uniforme con respecto al sistema $S_1(x_1,y_1)$ a la velocidad constante de 30
m/s paralelamente al eje $x$. Los ejes correspondientes en ambos sistemas son
paralelos entre sí. Dos pelotas de masas $m_1=2{,}0$ kg y $m_1'=3{,}0$ kg se
mueven con respecto a $S_1$ con velocidades $\vec v_1=3\hat\imath+4\hat\jmath$
m/s y $\vec v_1{}'=5\hat\imath+12\hat\jmath$ m/s. Calcular: (a) las velocidades
de las dos pelotas con respecto a $S_2$; (b) el momento total lineal con
respecto a $S_1$ y a $S_2$, respectivamente; y (c) la energía cinética total con
respecto a los sistemas $S_1$ y $S_2$.

{{< details "Solución" >}}

a) Se restan 30 m/s a la componente $x$ de cada velocidad:

$$
\vec v_2 = -27\hat\imath+4\hat\jmath\ \text{m/s}, \qquad \vec v_2{}' = -25\hat\imath+12\hat\jmath\ \text{m/s}
$$

b) El momento total en cada sistema es

$$
\vec P_1 = 21\hat\imath+44\hat\jmath\ \text{kg·m/s}, \qquad \vec P_2 = -129\hat\imath+44\hat\jmath\ \text{kg·m/s}
$$

c) Los cuadrados de las rapideces son 25 y 169 m²/s² en $S_1$, y 745 y 769 m²/s²
en $S_2$:

$$
K_1 = \frac12(2{,}0)(25)+\frac12(3{,}0)(169) = 278{,}5\ \text{J}
$$

$$
K_2 = \frac12(2{,}0)(745)+\frac12(3{,}0)(769) = 1898{,}5\ \text{J}
$$

{{< /details >}}
