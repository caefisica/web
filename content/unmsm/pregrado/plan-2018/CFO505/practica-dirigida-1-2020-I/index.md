---
title: "Física Moderna I: práctica dirigida 1, 2020-I"
layout: "exam"
exam: "Práctica dirigida 1"
semester: "2020-I"
original: "https://drive.google.com/file/d/1bR8K2YW-_VIc0kHSI5WNWRy29joNhiFS/view"
date: 2026-12-22
draft: false
math: true
---

Leyes de conservación. Práctica del 12 de junio de 2020. El número entre
paréntesis es el que lleva cada problema en el _Curso de física moderna_ de
Virgilio Acosta.

## Problema 1

**(2-1)** Una partícula de masa $m_1=2{,}0$ kg tiene una velocidad $\vec
v_1=3\hat\imath+5\hat\jmath$ m/s y una segunda partícula de masa $m_2=6{,}0$ kg
tiene una velocidad $\vec v_2=4\hat\imath+2\hat\jmath$ m/s. ¿Cuál es el momento
total del sistema compuesto de estas dos partículas?

{{< details "Solución" >}}

$$
\vec p = m_1\vec v_1+m_2\vec v_2 = (6+24)\,\hat\imath+(10+12)\,\hat\jmath = 30\,\hat\imath+22\,\hat\jmath\ \text{kg·m/s}
$$

Su magnitud es 37 kg·m/s.

{{< /details >}}

## Problema 2

**(2-2)** Un neutrón con una velocidad de $8{,}0\times10^{6}\,\hat\imath$ m/s
efectúa una colisión elástica de frente con un núcleo de helio inicialmente en
reposo. Determine el momento y la velocidad del núcleo de helio después de la
colisión.

{{< details "Solución" >}}

En una colisión elástica de frente, la conservación del momento y de la energía
cinética da

$$
v_\text{He} = \frac{2m_n}{m_n+m_\text{He}}\,v = \frac{2\times1{,}009}{1{,}009+4{,}003}\times8{,}0\times10^{6} = 3{,}2\times10^{6}\ \text{m/s}
$$

Con $m_\text{He}=6{,}65\times10^{-27}$ kg, el momento es $p=2{,}1\times10^{-20}$
kg·m/s. Los dos vectores apuntan en la dirección $+\hat\imath$.

{{< /details >}}

## Problema 3

**(2-5)** Una masa de 3,0 kg con una velocidad de $\vec
v=9{,}6\hat\imath+12{,}8\hat\jmath$ m/s golpea una pared perpendicular al eje
$x$. Suponga que esta es una colisión perfectamente elástica. Determine el
impulso dado a la masa como un resultado de la colisión.

{{< details "Solución" >}}

La pared solo ejerce fuerza en $x$. La componente $v_x$ cambia de signo y $v_y$
no cambia:

$$
\vec I = m\,\Delta\vec v = 3{,}0\,(-9{,}6-9{,}6)\,\hat\imath = -57{,}6\,\hat\imath\ \text{N·s}
$$

{{< /details >}}

## Problema 4

**(2-4)** Una partícula $\alpha$ con una velocidad de $6{,}0\times10^{5}$ m/s
hace una colisión elástica con un átomo de carbón inicialmente en reposo. La
partícula $\alpha$ es dispersada a un ángulo de $60^\circ$ con respecto a la
dirección original y el átomo de carbón a un ángulo de $30^\circ$ al otro lado
de la dirección inicial. La masa del átomo de carbón es tres veces la de la
partícula $\alpha$. Encuentre la velocidad del átomo de carbón después de la
colisión.

**Nota:** los datos, iguales en la hoja y en el libro, no son compatibles con
una colisión elástica. La solución usa los dos ángulos y la conservación del
momento.

{{< details "Solución" >}}

Sean $u$ la velocidad final de la partícula $\alpha$, de masa $m$, y $V$ la del
carbono, de masa $3m$. El momento se conserva en los dos ejes:

$$
m v = m u\cos60^\circ+3mV\cos30^\circ, \qquad 0 = m u\operatorname{sen}60^\circ-3mV\operatorname{sen}30^\circ
$$

De la segunda, $u=\sqrt3\,V$. Al reemplazar en la primera:

$$
V = \frac{v}{2\sqrt3} = 1{,}7\times10^{5}\ \text{m/s}
$$

Con estos valores, $u=3{,}0\times10^{5}$ m/s y la energía cinética final es la
mitad de la inicial. Si la colisión fuera elástica y la partícula $\alpha$
saliera a $60^\circ$, el carbono saldría a $51{,}6^\circ$ con
$1{,}9\times10^{5}$ m/s.

{{< /details >}}

## Problema 5

**(2-6)** Una masa de 5,0 kg con una velocidad de $\vec v_1=20\hat\imath$ m/s
choca con otra masa de 4,0 kg que viaja a la velocidad $\vec v_2=-65\hat\imath$
m/s. Si estas masas permanecen unidas, encuentre la velocidad de la combinación
después del choque. ¿Cuál es el impulso dado a la masa de 5,0 kg?

{{< details "Solución" >}}

El momento total se conserva:

$$
\vec v = \frac{5{,}0\times20-4{,}0\times65}{9{,}0}\,\hat\imath = -17{,}8\,\hat\imath\ \text{m/s}
$$

El impulso sobre la masa de 5,0 kg es su cambio de momento:

$$
\vec I = 5{,}0\,(-17{,}8-20)\,\hat\imath = -189\,\hat\imath\ \text{N·s}
$$

{{< /details >}}

## Problema 6

**(2-3)** Muestre que para un planeta en órbita alrededor del Sol bajo la
influencia de fuerzas radiales solamente, el momento angular del planeta se
conserva.

{{< details "Solución" >}}

El momento angular respecto al Sol es $\vec L=\vec r\times\vec p$. Su derivada
es

$$
\frac{d\vec L}{dt} = \frac{d\vec r}{dt}\times\vec p+\vec r\times\frac{d\vec p}{dt} = \vec v\times m\vec v+\vec r\times\vec F
$$

El primer término es cero porque los dos vectores son paralelos. El segundo
también, porque una fuerza radial es paralela a $\vec r$. Entonces $d\vec
L/dt=0$ y $\vec L$ es constante.

{{< /details >}}

## Problema 7

**(2-8)** Un electrón gira en una trayectoria circular de radio
$5{,}3\times10^{-11}$ m con una velocidad de $2{,}2\times10^{6}$ m/s. ¿Cuál es
la magnitud del momento lineal del electrón? ¿Cuál es la magnitud del momento
angular?

{{< details "Solución" >}}

$$
p = m_ev = 9{,}11\times10^{-31}\times2{,}2\times10^{6} = 2{,}0\times10^{-24}\ \text{kg·m/s}
$$

$$
L = pr = 2{,}0\times10^{-24}\times5{,}3\times10^{-11} = 1{,}06\times10^{-34}\ \text{J·s}
$$

Es casi igual a $\hbar=1{,}055\times10^{-34}$ J·s, como en la primera órbita de
Bohr.

{{< /details >}}

## Problema 8

**(2-7)** Una partícula de masa $m=2{,}0$ kg se mueve con una velocidad
constante de $\vec v=20\hat\imath$ m/s. Si pasa por el punto
$P(0{,}10\ \text{m})$ en el tiempo $t=0$, encuentre su momento angular con
respecto al origen cuando $t=1{,}0$ s y cuando $t=3{,}0$ s.

**Nota:** la hoja y el libro dan una sola coordenada del punto $P$. La solución
muestra el resultado para los dos ejes.

{{< details "Solución" >}}

La posición es $\vec r=(x_0+20t)\,\hat\imath+y_0\,\hat\jmath$. El momento
angular es

$$
\vec L = \vec r\times m\vec v = -m\,v\,y_0\,\hat k
$$

No depende de $t$, así que es el mismo en 1,0 s y en 3,0 s. Es lo que se espera,
porque no hay fuerzas.

- Si $P$ está en el eje $y$, con $y_0=0{,}10$ m, $\vec L=-4{,}0\,\hat k$
  kg·m²/s.
- Si $P$ está en el eje $x$, la partícula se mueve sobre una recta que pasa por
  el origen y $\vec L=0$.

{{< /details >}}

## Problema 9

**(2-10)** ¿Qué tanto trabajo se requiere para acelerar una masa de 0,012 kg de
una velocidad de 200 m/s hasta otra de 380 m/s?

{{< details "Solución" >}}

El trabajo es el cambio de energía cinética:

$$
W = \frac12m\,(v_2^2-v_1^2) = \frac12\times0{,}012\,(380^2-200^2) = 626\ \text{J}
$$

{{< /details >}}

## Problema 10

**(2-11)** Las estrellas binarias de igual masa giran alrededor de su centro de
masa. Discuta la conservación del momento lineal y angular para este sistema.

{{< details "Solución" >}}

Las dos estrellas forman un sistema aislado. Las únicas fuerzas son las de
atracción entre ellas, iguales y opuestas, dirigidas a lo largo de la recta que
las une.

**Momento lineal.** La suma de las fuerzas es cero y el momento total se
conserva. En el sistema del centro de masa, dos estrellas de igual masa tienen
siempre velocidades opuestas, y el momento total es cero. El momento de cada
estrella sí cambia de dirección.

**Momento angular.** Las dos fuerzas pasan por el centro de masa y no producen
torque respecto a él. El momento angular se conserva. En una órbita circular de
radio $r$, cada estrella aporta $mvr$ y el total es $L=2mvr$.

{{< /details >}}
