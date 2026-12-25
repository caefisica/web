---
title: "Electricidad y Magnetismo: examen final 2023-I (Supanta)"
layout: "exam"
exam: "Examen final (Supanta)"
semester: "2023-I"
author: "gustavo-cuba-supanta"
original: "https://drive.google.com/file/d/1CjT-VEOZntu-rXEtCmxAAR3cECfh3mfM/view"
date: 2026-12-22
draft: false
math: true
---

La copia archivada solo tiene la parte práctica, que vale 16 puntos.

## Problema 1

(3 puntos) Un físico desea producir ondas electromagnéticas con $3\ \text{THz}$
de frecuencia (3 terahertz) usando en particular un magnetrón. Determine:

- a) ¿Cuál sería el campo magnético necesario? Compare este campo con los campos
  magnéticos constantes más intensos que se han producido en la Tierra, de
  aproximadamente 45 T.
- b) ¿Habría alguna ventaja en usar protones en vez de electrones en el
  magnetrón?

Datos: $m_{-e}=9{,}11\times10^{-31}\ \text{kg}$ y
$m_{+e}=1{,}67\times10^{-27}\ \text{kg}$.

{{< details "Solución" >}}

**a)** En un magnetrón los electrones giran en el campo magnético y emiten ondas
con su frecuencia de giro. La fuerza magnética es la fuerza centrípeta:

$$
evB=\frac{mv^2}{R}\quad\Rightarrow\quad\omega=\frac{v}{R}=\frac{eB}{m}
$$

Con $\omega=2\pi f$:

$$
B=\frac{2\pi f\,m}{e}=\frac{2\pi\,(3\times10^{12}\ \text{Hz})(9{,}11\times10^{-31}\ \text{kg})}{1{,}60\times10^{-19}\ \text{C}}\approx107\ \text{T}
$$

Es más del doble de los 45 T de los campos constantes más intensos, así que no
se puede lograr con esos equipos.

**b)** No. El campo necesario es proporcional a la masa de la partícula, y el
protón tiene una masa unas 1830 veces mayor:

$$
B_p=\frac{2\pi f\,m_p}{e}\approx1{,}97\times10^{5}\ \text{T}
$$

Con protones haría falta un campo mucho más intenso, por lo que conviene usar
electrones.

{{< /details >}}

## Problema 2

(3 puntos) Demostrar paso a paso que la magnitud del campo magnético de un
conductor que transporta corriente (ver figura 1) es dada por la siguiente
expresión aplicando la ley de Biot y Savart:

$$
d\vec B=\frac{\mu_0}{4\pi}\,\frac{I\,d\vec l\times\hat r}{r^2},\qquad B=\frac{\mu_0I}{4\pi}\,\frac{2a}{x\sqrt{x^2+a^2}}
$$

{{< svg src="conductor.typ" alt="Figura 1: conductor recto sobre el eje y, desde −a hasta a, con corriente I hacia arriba. El elemento dl está a la altura y. El vector unitario r̂ apunta de dl al punto P, que está en el eje x a la distancia x. La distancia es r, igual a la raíz de x² + y². El ángulo entre dl y r̂ es φ. En P el campo dB entra en la página." >}}

En el punto $P$, el campo $d\vec B$ causado por cada elemento del conductor
apunta hacia el plano de la página, al igual que el campo total $\vec B$.

{{< details "Solución" >}}

El elemento de corriente es $d\vec l=dy\,\hat\jmath$, a la altura $y$. El punto
$P$ está a la distancia $r=\sqrt{x^2+y^2}$.

**Dirección.** El producto $d\vec l\times\hat r$ es perpendicular al plano de la
figura y entra en la página para todos los elementos. Todos los $d\vec B$ tienen
la misma dirección, y basta sumar sus magnitudes.

**Magnitud de cada elemento.** Como $|d\vec l\times\hat
r|=dy\,\operatorname{sen}\phi$, y en el triángulo de la figura
$\operatorname{sen}\phi=\operatorname{sen}(\pi-\phi)=x/r$:

$$
dB=\frac{\mu_0I}{4\pi}\,\frac{\operatorname{sen}\phi\,dy}{r^2}=\frac{\mu_0I}{4\pi}\,\frac{x\,dy}{(x^2+y^2)^{3/2}}
$$

**Integral.** Se suma sobre todo el conductor, de $-a$ a $a$:

$$
B=\frac{\mu_0I\,x}{4\pi}\int_{-a}^{a}\frac{dy}{(x^2+y^2)^{3/2}}
$$

Con $y=x\tan\theta$ se tiene $dy=x\sec^2\theta\,d\theta$ y
$(x^2+y^2)^{3/2}=x^3\sec^3\theta$:

$$
\int\frac{dy}{(x^2+y^2)^{3/2}}=\frac{1}{x^2}\int\cos\theta\,d\theta=\frac{\operatorname{sen}\theta}{x^2}=\frac{y}{x^2\sqrt{x^2+y^2}}
$$

Al evaluar entre los límites:

$$
B=\frac{\mu_0I\,x}{4\pi}\cdot\frac{2a}{x^2\sqrt{x^2+a^2}}=\frac{\mu_0I}{4\pi}\,\frac{2a}{x\sqrt{x^2+a^2}}
$$

Si el conductor es muy largo, $a\gg x$, el resultado se reduce a
$B=\frac{\mu_0I}{2\pi x}$.

{{< /details >}}

## Problema 3

(3 puntos) Una curva cerrada encierra varios conductores, donde la integral de
línea $\int\vec B\cdot d\vec l$ alrededor de dicha curva es
$3{,}83\times10^{-4}\ \text{T}\cdot\text{m}$. Determine:

- a) ¿Cuál es la corriente neta en los conductores?
- b) ¿Cuál sería el valor de la integral de línea, si se integra alrededor de la
  curva cerrada pero en sentido opuesto? Explique su respuesta.

{{< details "Solución" >}}

**a)** Según la ley de Ampère, $\oint\vec B\cdot d\vec l=\mu_0I_{\text{neta}}$:

$$
I_{\text{neta}}=\frac{3{,}83\times10^{-4}\ \text{T}\cdot\text{m}}{4\pi\times10^{-7}\ \text{T}\cdot\text{m/A}}\approx305\ \text{A}
$$

**b)** El valor sería $-3{,}83\times10^{-4}\ \text{T}\cdot\text{m}$. Al recorrer
la curva en sentido opuesto, cada $d\vec l$ cambia de signo y el campo $\vec B$
sigue igual. Por eso cambia el signo de $\vec B\cdot d\vec l$ en cada tramo y el
de toda la integral. La corriente es la misma: lo que cambia es el sentido que
se toma como positivo.

{{< /details >}}

## Problema 4

(4 puntos) Un generador pequeño consiste en una bobina plana y cuadrada con 120
espiras y cuyos lados tienen una longitud de 1,6 cm. La bobina gira en un campo
magnético de 0,0750 T. ¿Cuál es la rapidez angular de la bobina si la fem máxima
producida es de 24,0 mV?

{{< details "Solución" >}}

El flujo por la bobina es $\Phi=NBA\cos\omega t$, y la fem es

$$
\varepsilon=-\frac{d\Phi}{dt}=NBA\,\omega\,\operatorname{sen}\omega t\quad\Rightarrow\quad\varepsilon_{\text{máx}}=NBA\,\omega
$$

El área es $A=(0{,}016\ \text{m})^2=2{,}56\times10^{-4}\ \text{m}^2$. Entonces

$$
\omega=\frac{\varepsilon_{\text{máx}}}{NBA}=\frac{24{,}0\times10^{-3}\ \text{V}}{(120)(0{,}0750\ \text{T})(2{,}56\times10^{-4}\ \text{m}^2)}\approx10{,}4\ \text{rad/s}
$$

{{< /details >}}

## Problema 5

(3 puntos) En un circuito L-R-C en serie, $R=150\ \Omega$, $L=0{,}750\ \text{H}$
y $C=0{,}0180\ \text{μF}$. La fuente tiene una amplitud de voltaje
$V=150\ \text{V}$ y una frecuencia igual a la frecuencia de resonancia del
circuito. Determine:

- a) ¿Cuál es el factor de potencia?
- b) ¿Cuál es la potencia media que entrega la fuente?

{{< details "Solución" >}}

**a)** En resonancia las reactancias son iguales, $\omega L=\frac{1}{\omega C}$,
y la impedancia es solo la resistencia, $Z=R$. El factor de potencia es

$$
\cos\phi=\frac{R}{Z}=1
$$

La frecuencia angular de resonancia es
$\omega_0=\frac{1}{\sqrt{LC}}\approx8{,}61\times10^{3}\ \text{rad/s}$, pero no
hace falta para responder.

**b)** La potencia media es

$$
P=\frac12\,\frac{V^2}{Z}\cos\phi=\frac{(150\ \text{V})^2}{2\,(150\ \Omega)}=75{,}0\ \text{W}
$$

{{< /details >}}
