---
title: "Física Experimental I: Examen final 2021-II"
layout: "exam"
exam: "Examen final"
semester: "2021-II"
original: "https://drive.google.com/file/d/15klgOA2XIqYutpb1EDPsntlguVyWqqqd/view"
date: 2026-12-22
draft: false
math: true
---

Segundo examen, 26 de enero de 2022. Cada pregunta vale 5 puntos. Tiene que dar
su respuesta con 4 decimales en las unidades del SI.

## Problema 1

En un experimento de Franck-Hertz hay una separación de 9,8 V entre dos máximos
relativos contiguos de la corriente que sale del colector en función del voltaje
de aceleración. Determinar la longitud de onda de la radiación emitida.

{{< details "Solución" >}}

La separación entre máximos indica la energía que un electrón entrega a un átomo
en cada choque inelástico: $\Delta E=9{,}8$ eV. El átomo excitado vuelve a su
estado inicial y emite un fotón con esa energía:

$$
\lambda=\frac{hc}{\Delta E}=\frac{(6{,}62607\times10^{-34})(2{,}99792\times10^{8})}{(9{,}8)(1{,}60218\times10^{-19})}=1{,}2651\times10^{-7}\ \text{m}
$$

Son 126,51 nm, en el ultravioleta.

{{< /details >}}

## Problema 2

¿Cuál es el mínimo número de detectores que se necesita para la tomografía por
emisión de positrones (PET)?

{{< details "Solución" >}}

Se necesitan **dos detectores**.

El positrón emitido por el núcleo se aniquila con un electrón del tejido. El par
está casi en reposo, así que por conservación del momento lineal salen dos
fotones de 511 keV en sentidos opuestos. Dos detectores enfrentados que
registran los fotones en coincidencia determinan la recta sobre la que ocurrió
la aniquilación.

Con solo dos detectores hay que moverlos alrededor del paciente para obtener
muchas rectas y reconstruir la imagen. Por eso los equipos usan anillos con
muchos detectores.

{{< /details >}}

## Problema 3

En un estudio de resonancia magnética nuclear (RMN) de núcleos $^1\text{H}$,
determinar para qué frecuencia ocurrirá la absorción de la radiación
electromagnética.

**Nota:** el enunciado no da el valor del campo magnético. La respuesta queda en
función de $B$.

{{< details "Solución" >}}

El núcleo $^1\text{H}$ es un protón, de espín $1/2$. En un campo $B$ su energía
toma dos valores, $E=\mp\tfrac{1}{2}\gamma\hbar B$, donde
$\gamma=2{,}67522\times10^{8}\ \text{rad}\,\text{s}^{-1}\text{T}^{-1}$ es su
razón giromagnética. Hay absorción cuando el fotón tiene la energía que separa
los dos niveles:

$$
h\nu=\gamma\hbar B\quad\Rightarrow\quad\nu=\frac{\gamma}{2\pi}B
$$

$$
\nu=(4{,}2577\times10^{7}\ \text{Hz/T})\,B
$$

Por ejemplo, en un campo de 1 T la absorción ocurre en $4{,}2577\times10^{7}$
Hz, es decir, 42,577 MHz.

{{< /details >}}

## Problema 4

Al estudiar un material a 4,2 K y bajo la acción de un campo magnético variable
entre cero y 40 T, determinar el valor más grande que puede tomar la resistencia
Hall del material.

{{< details "Solución" >}}

A baja temperatura y en campos intensos, la resistencia Hall de un sistema de
electrones en dos dimensiones está cuantizada. En el efecto Hall cuántico entero
toma los valores

$$
R_H=\frac{h}{\nu e^2},\qquad\nu=1,2,3,\ldots
$$

Al aumentar el campo, $\nu$ disminuye y $R_H$ crece por escalones. El valor más
grande corresponde a $\nu=1$:

$$
R_H=\frac{h}{e^2}=\frac{6{,}62607015\times10^{-34}}{(1{,}602176634\times10^{-19})^2}=25812{,}8075\ \Omega
$$

Esta respuesta supone que el material muestra el efecto Hall cuántico entero. En
el efecto fraccionario, que requiere muestras muy puras y por lo general
temperaturas menores, hay escalones con $\nu<1$ y resistencias mayores.

{{< /details >}}
