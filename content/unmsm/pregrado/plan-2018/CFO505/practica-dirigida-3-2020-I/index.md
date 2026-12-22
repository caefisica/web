---
title: "Física Moderna I: práctica dirigida 3, 2020-I"
layout: "exam"
exam: "Práctica dirigida 3"
semester: "2020-I"
original: "https://drive.google.com/file/d/1XfaSgSu7ESXmKT8u88kK5Osfw4BD0fG-/view"
date: 2026-12-22
draft: false
math: true
---

Transformaciones de Lorentz. Práctica del 23 de junio de 2020. El número entre
paréntesis es el que lleva cada problema en el _Curso de física moderna_ de
Virgilio Acosta.

En las soluciones, $S_2$ se mueve con velocidad $v$ en la dirección $+x_1$,
$\beta=v/c$ y $\gamma=1/\sqrt{1-\beta^2}$.

## Problema 1

**(4-1)** Empiece con la transformación de Lorentz, de la ecuación (4-15), y
resuélvala algebraicamente para $x_1$, $y_1$, $z_1$ y $t_1$, mostrando que la
transformación inversa de Lorentz, ecuación (4-16), se puede obtener
intercambiando los subíndices 1 y 2 de las coordenadas y reemplazando $v$ por
$-v$.

{{< details "Solución" >}}

La transformación de Lorentz es

$$
x_2 = \gamma(x_1-vt_1), \quad y_2 = y_1, \quad z_2 = z_1, \quad t_2 = \gamma\left(t_1-\frac{v}{c^2}x_1\right)
$$

Se multiplica la última por $v$ y se suma a la primera. Los términos en $t_1$ se
cancelan:

$$
x_2+vt_2 = \gamma x_1\left(1-\frac{v^2}{c^2}\right) = \frac{x_1}{\gamma} \quad\Rightarrow\quad x_1 = \gamma(x_2+vt_2)
$$

De la misma forma, se multiplica la primera por $v/c^2$ y se suma a la última:

$$
t_2+\frac{v}{c^2}x_2 = \frac{t_1}{\gamma} \quad\Rightarrow\quad t_1 = \gamma\left(t_2+\frac{v}{c^2}x_2\right)
$$

Además, $y_1=y_2$ y $z_1=z_2$. Son las ecuaciones iniciales con los subíndices
intercambiados y $-v$ en lugar de $v$.

{{< /details >}}

## Problema 2

**(4-3)** Use la transformación de velocidades de Lorentz para mostrar que si
$v_{x1}^2+v_{y1}^2+v_{z1}^2=c^2$ en el sistema inercial $S_1$, entonces
$v_{x2}^2+v_{y2}^2+v_{z2}^2=c^2$ en el sistema inercial $S_2$. (Esto muestra de
nuevo que la velocidad de la luz es la misma para todos los sistemas inerciales,
de acuerdo con las transformaciones de Lorentz).

{{< details "Solución" >}}

Sea $D=1-vv_{x1}/c^2$. Las velocidades se transforman como

$$
v_{x2} = \frac{v_{x1}-v}{D}, \qquad v_{y2} = \frac{v_{y1}}{\gamma D}, \qquad v_{z2} = \frac{v_{z1}}{\gamma D}
$$

Se suman los cuadrados y se usa $v_{y1}^2+v_{z1}^2=c^2-v_{x1}^2$:

$$
D^2\left(v_{x2}^2+v_{y2}^2+v_{z2}^2\right) = (v_{x1}-v)^2+\left(1-\frac{v^2}{c^2}\right)(c^2-v_{x1}^2)
$$

Al desarrollar el lado derecho, se cancelan $v_{x1}^2$ y $v^2$:

$$
c^2-2vv_{x1}+\frac{v^2v_{x1}^2}{c^2} = c^2\left(1-\frac{vv_{x1}}{c^2}\right)^2 = c^2D^2
$$

Al dividir entre $D^2$ queda $v_{x2}^2+v_{y2}^2+v_{z2}^2=c^2$.

{{< /details >}}

## Problema 3

**(4-5)** Dos vehículos de propulsión fónica se aproximan uno al otro en
direcciones paralelas y opuestas con velocidades de $0{,}80c$ y $0{,}70c$ con
respecto a un observador en reposo a lo largo de la línea de acción. Calcule la
velocidad relativa de los dos vehículos (a) medida según la mecánica clásica y
(b) medida según la mecánica relativista. Compare resultados.

{{< details "Solución" >}}

a) En la mecánica clásica las velocidades se suman: $0{,}80c+0{,}70c=1{,}50c$.

b) En la mecánica relativista:

$$
u = \frac{0{,}80+0{,}70}{1+0{,}80\times0{,}70}\,c = 0{,}96c
$$

El resultado clásico supera a $c$ en un 50 %. El relativista queda por debajo de
$c$.

{{< /details >}}

## Problema 4

**(4-6)** Cuando un reloj pasa por nuestro costado a la velocidad de $v=c/2$,
marca $t_2=0$ justamente cuando nuestro reloj marca $t_1=0$. Use la
transformación de Lorentz para determinar la lectura de nuestro reloj cuando el
reloj en movimiento marca $t_2=10$ s.

{{< details "Solución" >}}

El reloj en movimiento está siempre en $x_2=0$. Con
$\gamma=1/\sqrt{1-0{,}25}=1{,}155$:

$$
t_1 = \gamma\left(t_2+\frac{v}{c^2}x_2\right) = 1{,}155\times10\ \text{s} = 11{,}5\ \text{s}
$$

{{< /details >}}

## Problema 5

**(4-7)** Un hombre en un carro que se mueve a la velocidad de 60 km/h lanza una
pelota en la misma dirección en que se mueve el carro. La velocidad de la pelota
con respecto al carro es de 80 km/h. Calcule la velocidad de la pelota con
respecto al piso usando (a) ecuaciones relativistas y (b) galileanas. Compare
resultados.

{{< details "Solución" >}}

b) Con las ecuaciones de Galileo, la velocidad es $60+80=140$ km/h.

a) Con las relativistas, y con $c=1{,}08\times10^{9}$ km/h:

$$
u = \frac{140}{1+\dfrac{60\times80}{c^2}} = \frac{140}{1+4{,}1\times10^{-15}}\ \text{km/h}
$$

El resultado es menor que 140 km/h en solo $5{,}8\times10^{-13}$ km/h. A
velocidades cotidianas la diferencia no se puede medir.

{{< /details >}}

## Problema 6

**(4-8)** El capitán de un vehículo espacial que viaja a la velocidad de
$0{,}8c$ con respecto a un radar estacionario usa un cañón electrónico para
disparar electrones en la misma dirección de viaje a la velocidad de $0{,}9c$
con respecto al vehículo. Calcule la velocidad de los electrones con respecto a
la estación de radar (a) según la mecánica relativista y (b) según la mecánica
clásica.

{{< details "Solución" >}}

a) Según la mecánica relativista:

$$
u = \frac{0{,}9+0{,}8}{1+0{,}9\times0{,}8}\,c = 0{,}988c
$$

b) Según la mecánica clásica, $u=0{,}9c+0{,}8c=1{,}7c$.

{{< /details >}}

## Problema 7

**(4-9)** Muestre que la fórmula relativista

$$
v_{1x} = \frac{v_{2x}+v}{1+(v/c^2)\,v_{2x}}
$$

da (a) $v_{1x}<c$ cuando $v<c$ y $v_{2x}<c$ y (b) $v_{1x}=c$ cuando $v_{2x}$ o
$v=c$.

{{< details "Solución" >}}

Sean $a=v_{2x}/c$ y $b=v/c$. Se calcula cuánto le falta a $v_{1x}/c$ para llegar
a 1:

$$
1-\frac{v_{1x}}{c} = 1-\frac{a+b}{1+ab} = \frac{1-a-b+ab}{1+ab} = \frac{(1-a)(1-b)}{1+ab}
$$

a) Si $a<1$ y $b<1$, los dos factores del numerador son positivos. El
denominador también lo es, porque $|ab|<1$. Entonces $v_{1x}<c$.

b) Si $a=1$ o $b=1$, el numerador es cero y $v_{1x}=c$.

{{< /details >}}

## Problema 8

**(4-10)** Un evento que ocurre en el sistema $S_1$ tiene coordenadas
$x_1=1{,}0\times10^{5}$ m, $y_1=0$, $z_1=1{,}0\times10^{5}$ m,
$t_1=1{,}0\times10^{5}$ s. ¿Cuáles serían las coordenadas de este evento medidas
por un observador inercial unido a $S_2$ y moviéndose a la velocidad relativa de
$c/2$ en la dirección $x_1$?

{{< details "Solución" >}}

Con $v=c/2=1{,}5\times10^{8}$ m/s y $\gamma=1{,}155$:

$$
x_2 = \gamma(x_1-vt_1) = 1{,}155\,(1{,}0\times10^{5}-1{,}5\times10^{13}) = -1{,}7\times10^{13}\ \text{m}
$$

$$
t_2 = \gamma\left(t_1-\frac{v}{c^2}x_1\right) = 1{,}155\,(1{,}0\times10^{5}-1{,}7\times10^{-4}) = 1{,}2\times10^{5}\ \text{s}
$$

Las otras dos no cambian: $y_2=0$ y $z_2=1{,}0\times10^{5}$ m.

{{< /details >}}

## Problema 9

**(4-11)** Un electrón es proyectado a un ángulo de $37^\circ$ con respecto a
$x_1$ a la velocidad de $c/2$. Determine la magnitud y dirección de la velocidad
de este electrón medida desde un sistema inercial que se mueve a la velocidad de
$c/2$ como se ve en la figura 4-4.

**Nota:** la figura 4-4 es del libro y no está en la hoja. En ella, el sistema
se mueve en la dirección $+x_1$.

{{< details "Solución" >}}

Las componentes en $S_1$ son $v_{1x}=0{,}5c\cos37^\circ=0{,}399c$ y
$v_{1y}=0{,}5c\operatorname{sen}37^\circ=0{,}301c$. En $S_2$:

$$
v_{2x} = \frac{0{,}399-0{,}5}{1-0{,}5\times0{,}399}\,c = -0{,}126c, \qquad v_{2y} = \frac{0{,}301\sqrt{1-0{,}25}}{1-0{,}5\times0{,}399}\,c = 0{,}326c
$$

La magnitud es $\sqrt{0{,}126^2+0{,}326^2}\,c=0{,}35c$. La velocidad forma un
ángulo de $111^\circ$ con el eje $+x_2$: el electrón se mueve hacia atrás en
$S_2$.

{{< /details >}}

## Problema 10

**(4-12)** Un experimento es iniciado en la Tierra (supuesta en reposo) en el
cual cuando $t_1=1{,}000$ s se dispara un pulso láser hacia la Luna y cuando
$t_1'=2{,}210$ s un detector sobre la superficie de la Luna marca la llegada del
pulso. ¿Cuál será el tiempo de viaje de este pulso medido por un observador que
viaja en la misma dirección del pulso a la velocidad de $0{,}800c$?

{{< details "Solución" >}}

En la Tierra, el pulso viaja durante $\Delta t_1=1{,}210$ s y recorre $\Delta
x_1=c\,\Delta t_1$. Con $\gamma=1/0{,}600$:

$$
\Delta t_2 = \gamma\left(\Delta t_1-\frac{v}{c^2}\Delta x_1\right) = \gamma\,\Delta t_1(1-\beta) = \frac{1{,}210\times0{,}200}{0{,}600} = 0{,}403\ \text{s}
$$

{{< /details >}}
