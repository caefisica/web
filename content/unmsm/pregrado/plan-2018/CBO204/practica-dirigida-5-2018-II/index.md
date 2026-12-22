---
title: "Cálculo II: práctica dirigida 5, 2018-II"
layout: "exam"
exam: "Práctica dirigida 5"
semester: "2018-II"
original: "https://drive.google.com/file/d/1xO23KFSghQ-lRNZ6o_XwyZy8DW-_H31l/view"
date: 2026-12-22
draft: false
math: true
---

Temas: ecuaciones diferenciales elementales, crecimiento de poblaciones,
velocidad y aceleración instantánea, desintegración radioactiva, enfriamiento,
caída libre y mezclas.

La hoja numera cada tema por separado. Aquí la numeración es corrida.

## Problema 1

Ecuaciones diferenciales elementales. Resuelva:

1. $\frac{dy}{dx} = -x^3 + \frac{2}{x^2}$, $\;y(1) = 1$
2. $\frac{dy}{dx} = \frac{1}{\sqrt{x+2}}$, $\;y(2) = 1$
3. $y^2\frac{dy}{dx} - x^2 = 0$, $\;y(-2) = -2$
4. $\frac{dy}{dx} = \frac{x^2y - y}{y+1}$, $\;y(3) = 1$
5. $(4x + xy^2)\,dx + (y + x^2y)\,dy = 0$, $\;y(1) = 2$
6. $\frac{d^2y}{dx^2} = \sqrt{x+1}$, $\;y(0) = 1$, $\;y'(0) = 2$
7. $\frac{d^2y}{dx^2} = \frac{1}{x(x+1)}$, $\;y(1) = 1$, $\;y'(1) = 0$
8. $\frac{dy}{dx} = \frac{x^2 - 2x + 3}{y^2 + 4y - 1}$, $\;y(2) = -1$
9. $\frac{d^2y}{dx^2} = 6x - 2$, $\;y(-1) = 3$, $\;y'(-1) = -2$
10. $\tan(x)\operatorname{sen}^2(y)\,dx + \cos^2(x)\cot(y)\,dy = 0$
11. $(xy^2 + x)\,dx + (x^2y - y)\,dy = 0$, $\;y(0) = 1$

{{< details "Solución" >}}

Las ecuaciones 1, 2, 6, 7 y 9 se integran directamente. En las demás se separan
las variables. La constante sale de las condiciones dadas.

1. $y = -\frac{x^4}{4} - \frac{2}{x} + \frac{13}{4}$
2. $y = 2\sqrt{x+2} - 3$
3. $y^3 = x^3 + C$ con $C = 0$, es decir, $y = x$
4. $y + \ln|y| = \frac{x^3}{3} - x - 5$
5. $(1 + x^2)(4 + y^2) = 16$
6. $y = \frac{4}{15}(x+1)^{5/2} + \frac{4x}{3} + \frac{11}{15}$
7. $y = x\ln x - (x+1)\ln(x+1) + (x+1)\ln 2 + 1$
8. $\frac{y^3}{3} + 2y^2 - y = \frac{x^3}{3} - x^2 + 3x - 2$
9. $y = x^3 - x^2 - 7x - 2$
10. $\sec^2 x - \csc^2 y = C$
11. $(1 - x^2)(1 + y^2) = 2$

En la 7 se usa $\frac{1}{x(x+1)} = \frac{1}{x} - \frac{1}{x+1}$. En la 10, al
dividir entre $\cos^2 x\,\operatorname{sen}^2 y$ queda

$$
\frac{\operatorname{sen} x}{\cos^3 x}\,dx + \frac{\cos y}{\operatorname{sen}^3 y}\,dy = 0
$$

{{< /details >}}

## Problema 2

Halle la ecuación de la familia de curvas cuya pendiente en un punto dado sea
igual y de signo contrario al doble de la abscisa en dicho punto. Determine la
curva de la familia que pasa por el punto $(1, 1)$.

{{< details "Solución" >}}

La condición es $y' = -2x$. La familia es $y = -x^2 + C$. Con $(1, 1)$ sale $C =
2$, y la curva es $y = 2 - x^2$.

{{< /details >}}

## Problema 3

Halle la ecuación de la curva que pasa por el punto $(1, 1)$ y es tangente a la
recta $x + 12y = 13$ en dicho punto, sabiendo que en cualquier punto de ella se
verifica $y'' = x^2 - 1$.

{{< details "Solución" >}}

La recta tiene pendiente $-\frac{1}{12}$, así que $y'(1) = -\frac{1}{12}$. Al
integrar una vez,

$$
y' = \frac{x^3}{3} - x + C_1, \qquad C_1 = \frac{7}{12}
$$

Se integra otra vez y se usa $y(1) = 1$:

$$
y = \frac{x^4}{12} - \frac{x^2}{2} + \frac{7x}{12} + \frac{5}{6}
$$

{{< /details >}}

## Problema 4

Halle la ecuación de la familia de curvas cuya pendiente en un punto $P(x, y)$
es $m = 3x^2y$ y determine la curva de la familia que pasa por el punto $(0,
8)$.

{{< details "Solución" >}}

De $\frac{dy}{y} = 3x^2\,dx$ se obtiene la familia $y = Ce^{x^3}$. Con $(0, 8)$
sale $C = 8$, y la curva es $y = 8e^{x^3}$.

{{< /details >}}

## Problema 5

Un cultivo de bacterias crece a una tasa proporcional al número de bacterias
presentes. Se tienen 1000 bacterias presentes ahora y el número se duplicará en
30 minutos.

**a)** Determine la función de crecimiento de las bacterias.

**b)** ¿Cuántas bacterias se tendrán dentro de 2 horas?

**c)** ¿Dentro de cuánto tiempo se tendrán 50 000 bacterias?

{{< details "Solución" >}}

**a)** De $\frac{dN}{dt} = kN$ sale $N = 1000\,e^{kt}$. Como $e^{30k} = 2$, con
$t$ en minutos

$$
N(t) = 1000 \cdot 2^{t/30}
$$

**b)** En 120 minutos hay cuatro duplicaciones: $N = 1000 \cdot 2^4 = 16\,000$
bacterias.

**c)** Se despeja $t$ de $2^{t/30} = 50$:

$$
t = 30\,\frac{\ln 50}{\ln 2} \approx 169\ \text{min}
$$

Son unas 2 horas y 49 minutos.

{{< /details >}}

## Problema 6

La tasa de crecimiento de la población de una cierta ciudad es proporcional a la
población. En 1955 la población fue de 40 000 y en 1995 fue de 60 000.

**a)** Exprese la función de la población en cualquier tiempo $t$.

**b)** ¿Cuál será la población para 2010?

**c)** ¿En qué año la población será de 100 000?

{{< details "Solución" >}}

**a)** Sea $t$ el tiempo en años desde 1955. En 40 años la población se
multiplica por $\frac{3}{2}$:

$$
P(t) = 40\,000\left(\frac{3}{2}\right)^{t/40}
$$

**b)** Para 2010, $t = 55$:

$$
P(55) = 40\,000\,(1{,}5)^{1{,}375} \approx 69\,900
$$

**c)** Se despeja $t$ de $(1{,}5)^{t/40} = 2{,}5$:

$$
t = 40\,\frac{\ln 2{,}5}{\ln 1{,}5} \approx 90{,}4\ \text{años}
$$

Ocurre durante el año 2045.

{{< /details >}}

## Problema 7

Un cultivo tiene una cantidad inicial $N_0$ de bacterias. Cuando $t = 1$ la
cantidad medida de bacterias es $\frac{3}{2}N_0$. Si la razón de reproducción es
proporcional a la cantidad de bacterias presentes, calcule el tiempo necesario
para triplicar la cantidad inicial de los microorganismos.

{{< details "Solución" >}}

La solución es $N = N_0\left(\frac{3}{2}\right)^t$. Se triplica cuando
$\left(\frac{3}{2}\right)^t = 3$:

$$
t = \frac{\ln 3}{\ln 1{,}5} \approx 2{,}71
$$

El tiempo está en la misma unidad que el dato $t = 1$.

{{< /details >}}

## Problema 8

Se lanza una pelota verticalmente hacia arriba desde el suelo con una velocidad
inicial de 20 pies/s. La aceleración de la gravedad es $g =
-32\ \text{pies/s}^2$.

**a)** ¿Cuánto tiempo ascenderá la pelota?

**b)** ¿Qué tan alto llegará la pelota?

**c)** ¿Cuánto tardará la pelota en llegar al suelo?

{{< details "Solución" >}}

Al integrar $s'' = -32$ dos veces se obtiene

$$
v = 20 - 32t, \qquad s = 20t - 16t^2
$$

**a)** Asciende hasta que $v = 0$: $t = \frac{20}{32} = 0{,}625$ s.

**b)** La altura máxima es $s(0{,}625) = 6{,}25$ pies.

**c)** De $s = 0$ sale $t = \frac{20}{16} = 1{,}25$ s.

{{< /details >}}

## Problema 9

Se lanza una piedra verticalmente hacia arriba desde la azotea de un edificio de
60 pies de altura con una velocidad inicial de 40 pies/s. La aceleración de la
gravedad es $g = -32\ \text{pies/s}^2$.

**a)** ¿Cuánto tiempo tardará la piedra en alcanzar su máxima altura?

**b)** ¿Cuál es la altura máxima?

**c)** ¿Cuánto tiempo tardará la piedra en pasar por la azotea del edificio?
¿Cuál es la velocidad en ese instante?

**d)** ¿Cuánto tiempo tardará la piedra en llegar al suelo?

**e)** ¿Con qué rapidez golpeará la piedra al llegar al suelo?

{{< details "Solución" >}}

Con el origen en el suelo,

$$
v = 40 - 32t, \qquad s = 60 + 40t - 16t^2
$$

**a)** $v = 0$ en $t = 1{,}25$ s.

**b)** $s(1{,}25) = 60 + 50 - 25 = 85$ pies sobre el suelo.

**c)** $s = 60$ cuando $40t = 16t^2$, es decir, $t = 2{,}5$ s. La velocidad es
$v = -40$ pies/s: la misma rapidez inicial, hacia abajo.

**d)** De $s = 0$ sale $4t^2 - 10t - 15 = 0$:

$$
t = \frac{10 + \sqrt{340}}{8} \approx 3{,}55\ \text{s}
$$

**e)** $v = 40 - 32t = -\sqrt{5440}$. La rapidez es de unos 73,8 pies/s.

{{< /details >}}

## Problema 10

Se dispara un proyectil verticalmente hacia arriba con una velocidad inicial de
150 m/s desde 2 metros arriba del suelo. La aceleración de la gravedad es $g =
-10\ \text{m/s}^2$.

**a)** Halle la función posición del proyectil si la única fuerza que actúa
sobre él es la gravedad.

**b)** ¿Qué tan alto estará el proyectil desde el suelo después de 4 s de
disparado?

**c)** ¿Cuánto tiempo tardará el proyectil en alcanzar una altura de 500 m desde
el suelo?

{{< details "Solución" >}}

**a)** Con $s(0) = 2$ y $v(0) = 150$,

$$
s(t) = 2 + 150t - 5t^2
$$

**b)** $s(4) = 2 + 600 - 80 = 522$ m.

**c)** De $s = 500$ sale $5t^2 - 150t + 498 = 0$:

$$
t = 15 \pm \sqrt{125{,}4}
$$

La primera vez es a los 3,80 s, al subir. Vuelve a pasar por esa altura a los
26,2 s, al bajar.

{{< /details >}}

## Problema 11

Si un conductor de un automóvil desea aumentar la rapidez de 40 a 100 km/h
mientras recorre una distancia de 200 m, ¿qué aceleración constante debe
mantener?

{{< details "Solución" >}}

Con aceleración constante, $v\,dv = a\,ds$. Al integrar,

$$
a = \frac{v_2^2 - v_1^2}{2d}
$$

Las rapideces se pasan a m/s al dividir entre 3,6:

$$
a = \frac{100^2 - 40^2}{(3{,}6)^2 \cdot 400} \approx 1{,}62\ \text{m/s}^2
$$

{{< /details >}}

## Problema 12

Datación de fósiles mediante $\text{C}_{14}$. El carbono-14, sustancia
radioactiva presente en ciertos fósiles, se desintegra a una velocidad
proporcional a la cantidad presente. La vida media (tiempo en desintegrarse a la
mitad una cantidad inicial) es de 5730 años. Averigüe la edad del fósil sabiendo
que contiene el 77,7 % del $\text{C}_{14}$ inicial.

{{< details "Solución" >}}

La cantidad presente es $A = A_0\,2^{-t/5730}$. Se iguala a $0{,}777\,A_0$:

$$
t = 5730\,\frac{\ln(1/0{,}777)}{\ln 2} \approx 2086\ \text{años}
$$

{{< /details >}}

## Problema 13

Desintegración de elementos radiactivos. El plutonio 239, virtualmente casi
inexistente en la naturaleza, es uno de los productos radiactivos que se
utilizan en los reactores nucleares. Su vida media es de unos 24 000 años.
Determine la constante de desintegración de este isótopo.

{{< details "Solución" >}}

La vida media se entiende como el tiempo en que la cantidad se reduce a la
mitad. De $e^{-24\,000\,k} = \frac{1}{2}$,

$$
k = \frac{\ln 2}{24\,000} \approx 2{,}89 \times 10^{-5}\ \text{por año}
$$

{{< /details >}}

## Problema 14

Ley de enfriamiento de Newton. Un recipiente con agua hirviendo
($100\ \text{°C}$) se retira del fuego en el instante $t = 0$ y se deja enfriar
en una habitación grande. Pasados 5 minutos la temperatura del agua ha bajado
hasta $80\ \text{°C}$, y pasados otros 5 minutos la temperatura es de
$65\ \text{°C}$.

**a)** Determine a qué temperatura está la habitación.

**b)** Determine la constante de proporcionalidad.

{{< details "Solución" >}}

**a)** Sea $T_a$ la temperatura de la habitación. La diferencia $T - T_a$ decae
como $e^{-kt}$, así que se multiplica por el mismo factor cada 5 minutos:

$$
\frac{80 - T_a}{100 - T_a} = \frac{65 - T_a}{80 - T_a}
$$

Al multiplicar en cruz se cancela $T_a^2$ y queda $5T_a = 100$. La habitación
está a $20\ \text{°C}$.

**b)** El factor es $\frac{60}{80} = \frac{3}{4}$:

$$
k = \frac{1}{5}\ln\frac{4}{3} \approx 0{,}0575\ \text{min}^{-1}
$$

{{< /details >}}

## Problema 15

Justo antes del mediodía se encuentra el cuerpo de una víctima de un presunto
homicidio dentro de un cuarto que se conserva a una temperatura constante de
$70\ \text{°F}$. A las 12 del día la temperatura del cuerpo es de
$80\ \text{°F}$ y a la 1 p. m. es de $75\ \text{°F}$. Considere que la
temperatura del cuerpo al morir era de $98{,}6\ \text{°F}$ y que este se ha
enfriado de acuerdo con la ley de Newton. ¿A qué hora murió la víctima?

{{< details "Solución" >}}

La diferencia con el cuarto baja de 10 a 5 en una hora: se reduce a la mitad
cada hora. Con $t$ en horas desde el mediodía,

$$
T - 70 = 10 \cdot 2^{-t}
$$

Al morir, la diferencia era $28{,}6\ \text{°F}$:

$$
t = -\frac{\ln 2{,}86}{\ln 2} \approx -1{,}52\ \text{h}
$$

Es 1 hora y 31 minutos antes del mediodía. Murió cerca de las 10:29 a. m.

{{< /details >}}

## Problema 16

Un tanque contiene 200 litros de salmuera en la cual hay 3 kg de sal por litro.
Se desea diluir esa solución agregando salmuera que contiene 1 kg de sal por
litro, la cual fluye al tanque a una tasa de 4 L/min. La mezcla se mantiene
uniforme mediante agitación y sale a la misma tasa. ¿Cuándo tendrá el tanque 1,5
kg de sal por litro?

{{< details "Solución" >}}

El volumen no cambia. Si $c$ es la concentración en kg/L,

$$
200\,\frac{dc}{dt} = 4(1 - c) \quad \Rightarrow \quad c = 1 + 2e^{-t/50}
$$

De $c = 1{,}5$ sale $e^{-t/50} = \frac{1}{4}$:

$$
t = 50\ln 4 \approx 69{,}3\ \text{min}
$$

{{< /details >}}

## Problema 17

Un recipiente contiene 20 kg de sal disuelta en 5000 L de agua. Salmuera que
contiene 0,03 kg de sal por litro de agua entra al recipiente con una relación
de 25 L/min. La solución se mantiene mezclada por completo y sale del recipiente
con la misma proporción. ¿Cuánta sal queda en el recipiente después de media
hora?

{{< details "Solución" >}}

Entran $0{,}03 \cdot 25 = 0{,}75$ kg de sal por minuto. Si $S$ es la sal en kg,

$$
\frac{dS}{dt} = 0{,}75 - \frac{S}{200} \quad \Rightarrow \quad S = 150 - 130e^{-t/200}
$$

Después de 30 minutos,

$$
S(30) = 150 - 130e^{-0{,}15} \approx 38{,}1\ \text{kg}
$$

{{< /details >}}
