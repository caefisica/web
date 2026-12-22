---
title: "Física Moderna I: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "sthy-warren-flores-daorta"
original: "https://drive.google.com/file/d/1dMQnbAcRUXll1rrBiDXFiiiLy6mQfU4u/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 26 de agosto de 2022. En cada problema, el primer puntaje es por el
resultado y el segundo por ser ordenado y detallado.

## Problema 1

(4 + 2 puntos) A partir de los datos de un experimento fotovoltaico se ha
realizado una gráfica de potencial de frenado versus la frecuencia de la luz
incidente sobre una superficie de metal.

{{< img src="potencial-de-frenado.png" alt="Potencial de frenado, en voltios, contra la frecuencia, en unidades de 10 a la 15 hertz. Una recta sale del eje horizontal en 1,25 y sube hasta cerca de 7,6 voltios en 3,25." >}}

a) Determine la función trabajo de este metal.

b) ¿Qué valor de la constante de Planck da esta gráfica?

c) ¿Por qué la gráfica no se extiende por debajo del eje $x$?

d) Si se empleara un metal diferente, ¿qué características de la gráfica
esperaría que fueran iguales y cuáles diferentes?

{{< details "Solución" >}}

La ecuación de Einstein es la de una recta en $f$:

$$
V_0 = \frac he\,f-\frac\phi e
$$

La pendiente es $h/e$, y la recta corta el eje horizontal en la frecuencia
umbral, $f_0=\phi/h$. Conviene empezar por la parte b).

b) De la gráfica se lee $f_0=1{,}25\times10^{15}$ Hz. La recta llega a cerca de
7,6 V en $3{,}25\times10^{15}$ Hz. La pendiente es

$$
\frac he = \frac{7{,}6\ \text{V}}{(3{,}25-1{,}25)\times10^{15}\ \text{Hz}} = 3{,}8\times10^{-15}\ \text{V·s}
$$

Entonces $h\approx3{,}8\times10^{-15}$ eV·s $=6{,}1\times10^{-34}$ J·s. Está un
8 % por debajo del valor aceptado, $6{,}63\times10^{-34}$ J·s.

a) La función trabajo es

$$
\phi = hf_0 = 3{,}8\times10^{-15}\times1{,}25\times10^{15} = 4{,}8\ \text{eV}
$$

c) Por debajo de $f_0$, un fotón no tiene energía suficiente para arrancar un
electrón. Sin fotoelectrones no hay corriente que frenar, y el potencial de
frenado no está definido.

d) La pendiente sería la misma, porque $h/e$ no depende del metal. Cambiaría la
función trabajo, y con ella el punto donde la recta corta el eje. La recta nueva
sería paralela a esta.

{{< /details >}}

## Problema 2

(4 + 1 puntos) a) Un átomo está inicialmente en un nivel de energía $E=-6{,}52$
eV, y absorbe un fotón de 860 nm de longitud de onda. ¿Cuál es la energía
interna del átomo después de absorber al fotón?

b) Un átomo que inicialmente está en un nivel de energía con $E=-2{,}68$ eV
emite un fotón de 420 nm de longitud de onda. ¿Cuál es la energía interna del
átomo después de emitir el fotón?

{{< details "Solución" >}}

a) El átomo gana la energía del fotón:

$$
E = -6{,}52+\frac{1239{,}8}{860} = -6{,}52+1{,}44 = -5{,}08\ \text{eV}
$$

b) El átomo pierde la energía del fotón:

$$
E = -2{,}68-\frac{1239{,}8}{420} = -2{,}68-2{,}95 = -5{,}63\ \text{eV}
$$

{{< /details >}}

## Problema 3

(4 + 1 puntos) a) Use el modelo de Bohr y calcule la rapidez del electrón en un
átomo de hidrógeno que se encuentra en los niveles de energía $n=1$, 2 y 3.

b) Calcule el periodo orbital en cada uno de esos niveles.

c) La vida promedio del primer nivel excitado de un átomo de hidrógeno es
$1\times10^{-8}$ s. En el modelo de Bohr, ¿cuántas órbitas describe un electrón
en el nivel $n=2$, antes de regresar al nivel fundamental?

{{< details "Solución" >}}

a) Se combinan $m_evr=n\hbar$ y la segunda ley de Newton,
$m_ev^2/r=e^2/4\pi\varepsilon_0r^2$:

$$
v_n = \frac{e^2}{4\pi\varepsilon_0\hbar}\,\frac1n = \frac{2{,}19\times10^{6}\ \text{m/s}}{n}
$$

Las rapideces son $2{,}19\times10^{6}$ m/s, $1{,}09\times10^{6}$ m/s y
$0{,}729\times10^{6}$ m/s.

b) El radio es $r_n=n^2a_0$, con $a_0=5{,}29\times10^{-11}$ m:

$$
T_n = \frac{2\pi r_n}{v_n} = n^3\,T_1, \qquad T_1 = \frac{2\pi a_0}{v_1} = 1{,}52\times10^{-16}\ \text{s}
$$

Los periodos son $1{,}52\times10^{-16}$ s, $1{,}22\times10^{-15}$ s y
$4{,}10\times10^{-15}$ s.

c) El número de órbitas en $n=2$ es

$$
N = \frac{1\times10^{-8}}{1{,}22\times10^{-15}} = 8{,}2\times10^{6}
$$

{{< /details >}}

## Problema 4

(3 + 1 puntos) La coordenada $x$ de un electrón se mide con una incertidumbre de
0,20 mm. ¿Cuál es la componente $x$ de la velocidad del electrón, $v_x$, si la
incertidumbre porcentual mínima en una medición simultánea de $v_x$ es 1 %?

{{< details "Solución" >}}

La incertidumbre mínima en la velocidad es

$$
\Delta v_x = \frac{\hbar}{2m_e\,\Delta x} = \frac{1{,}055\times10^{-34}}{2\times9{,}11\times10^{-31}\times0{,}20\times10^{-3}} = 0{,}29\ \text{m/s}
$$

Es el 1 % de $v_x$:

$$
v_x = \frac{0{,}29}{0{,}01} = 29\ \text{m/s}
$$

{{< /details >}}
