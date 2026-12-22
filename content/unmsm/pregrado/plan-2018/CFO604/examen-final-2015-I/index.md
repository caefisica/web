---
title: "Termodinámica: examen final 2015-I"
layout: "exam"
exam: "Examen final"
semester: "2015-I"
author: "jesus-felix-sanchez-ortiz"
date: 2026-12-22
draft: false
math: true
---

Elija y resuelva solo cuatro preguntas.

## Problema 1

Describa brevemente los fundamentos de la teoría clásica de las condiciones de
equilibrio y estabilidad termodinámica para sistemas físicos. Explique y enuncie
algunos ejemplos de su aplicación.

{{< details "Solución" >}}

**Principio.** En un sistema aislado la entropía no puede disminuir. El
equilibrio es el estado de entropía máxima:

$$
dS=0,\qquad d^2S\lt0
$$

La primera condición da el equilibrio y la segunda, la estabilidad. Si el
sistema no está aislado, se minimiza un potencial: $F$ a $T$ y $V$ constantes, y
$G$ a $T$ y $P$ constantes.

**Condiciones de equilibrio.** Se divide un sistema aislado en dos partes que
intercambian energía, volumen y partículas. Lo que gana una lo pierde la otra:

$$
dS=\left(\frac1{T_1}-\frac1{T_2}\right)dU_1+\left(\frac{P_1}{T_1}-\frac{P_2}{T_2}\right)dV_1-\left(\frac{\mu_1}{T_1}-\frac{\mu_2}{T_2}\right)dN_1=0
$$

Los cambios son independientes, así que cada paréntesis es cero:

$$
T_1=T_2,\qquad P_1=P_2,\qquad\mu_1=\mu_2
$$

Son los equilibrios térmico, mecánico y químico.

**Condiciones de estabilidad.** Del signo de la segunda variación se obtienen

$$
C_V\gt0,\qquad\kappa_T=-\frac1V\left(\frac{\partial V}{\partial P}\right)_T\gt0
$$

Si un cuerpo recibe calor, su temperatura sube. Si se comprime a temperatura
constante, su presión aumenta. Así, toda perturbación pequeña produce un cambio
que la corrige (principio de Le Chatelier). Además,
$C_P-C_V=TV\beta^2/\kappa_T\ge0$.

**Ejemplos.**

- Dos cuerpos en contacto intercambian calor hasta igualar sus temperaturas.
- Un pistón libre que separa dos gases se mueve hasta igualar las presiones.
- En la ecuación de van der Waals, por debajo de la temperatura crítica, hay un
  tramo con $(\partial P/\partial V)_T\gt0$. Ese tramo es inestable, y la
  sustancia se separa en líquido y vapor.

{{< /details >}}

## Problema 2

Deduzca y explique acerca de las condiciones de equilibrio en la frontera de dos
fases o estados de la materia en el modelo del agua en estado líquido y de
vapor. Formule sus ecuaciones fundamentales y explique su sentido físico.

{{< details "Solución" >}}

**Condiciones de equilibrio.** El líquido ($l$) y el vapor ($v$) están a la
misma temperatura y presión. La energía de Gibbs total es
$G=N_l\,\mu_l+N_v\,\mu_v$. Si pasan $dN$ moléculas del líquido al vapor,

$$
dG=(\mu_v-\mu_l)\,dN=0\quad\Rightarrow\quad\mu_l(T,P)=\mu_v(T,P)
$$

Es una relación entre $T$ y $P$. Las dos fases coexisten solo sobre una curva
$P(T)$: a cada temperatura le corresponde una presión de vapor. Si
$\mu_v\lt\mu_l$, el agua se evapora; si $\mu_v\gt\mu_l$, el vapor se condensa.

**Ecuación de Clapeyron.** Al moverse sobre la curva, $d\mu_l=d\mu_v$. Por mol,
$d\mu=-s\,dT+v\,dP$, y

$$
\;-s_l\,dT+v_l\,dP=-s_v\,dT+v_v\,dP
$$

La diferencia de entropías es $s_v-s_l=L/T$, donde $L$ es el calor latente
molar. Entonces

$$
\frac{dP}{dT}=\frac{L}{T\,(v_v-v_l)}
$$

El vapor ocupa más volumen que el líquido, y $L\gt0$. Por eso la presión de
vapor crece con la temperatura.

**Ecuación de Clausius-Clapeyron.** Lejos del punto crítico $v_v\gg v_l$, y el
vapor se trata como gas ideal, $v_v=RT/P$. Con $L$ constante,

$$
\frac{dP}{P}=\frac{L}{R}\,\frac{dT}{T^2}\quad\Rightarrow\quad\ln\frac{P_2}{P_1}=-\frac LR\left(\frac1{T_2}-\frac1{T_1}\right)
$$

**Aplicación al agua.** A 1 atm hierve a 373,15 K, con $L\approx40{,}7$ kJ/mol.
En un lugar alto, donde la presión es 0,70 atm,

$$
\frac1{T_2}=\frac1{373{,}15}-\frac{8{,}314}{40700}\ln(0{,}70)\quad\Rightarrow\quad T_2\approx363\ \text{K}
$$

El agua hierve cerca de 90 °C. La curva termina en el punto crítico (374 °C, 218
atm). Allí las dos fases son iguales y $L=0$.

{{< /details >}}

## Problema 3

Formule la segunda ley de la Termodinámica y la función entropía y sus
consecuencias. Enuncie dos ejemplos de su aplicación y resuélvalos.

{{< details "Solución" >}}

**Segunda ley.** En todo ciclo se cumple la desigualdad de Clausius:

$$
\oint\frac{\delta Q}{T}\le0
$$

La igualdad vale en los ciclos reversibles. En ellos la integral de $\delta Q/T$
no depende del camino, y define una función de estado, la entropía:

$$
dS=\frac{\delta Q_{\text{rev}}}{T},\qquad S_2-S_1\ge\int_1^2\frac{\delta Q}{T}
$$

**Consecuencias.**

- La entropía de un sistema aislado no disminuye. En el equilibrio es máxima.
- Los procesos naturales tienen un sentido: son irreversibles.
- Ninguna máquina entre dos fuentes supera la eficiencia de Carnot, $1-T_2/T_1$.
- Junto con la primera ley da la ecuación fundamental, $dU=T\,dS-P\,dV$.

**Ejemplo 1.** Dos cuerpos iguales, de capacidad calorífica $C$, están a $T_1$ y
$T_2$. Se ponen en contacto, aislados del entorno. ¿Cuánto cambia la entropía?

La temperatura final es $T_f=(T_1+T_2)/2$, y

$$
\Delta S=C\ln\frac{T_f}{T_1}+C\ln\frac{T_f}{T_2}=C\ln\frac{(T_1+T_2)^2}{4T_1T_2}
$$

Como $(T_1+T_2)^2-4T_1T_2=(T_1-T_2)^2\ge0$, el cambio nunca es negativo. Es cero
solo si $T_1=T_2$.

**Ejemplo 2.** ¿Cuál es el trabajo máximo que se puede obtener de los mismos dos
cuerpos con una máquina térmica?

El trabajo es máximo cuando el proceso es reversible, con $\Delta S=0$. La
temperatura final cumple

$$
C\ln\frac{T_f^2}{T_1T_2}=0\quad\Rightarrow\quad T_f=\sqrt{T_1T_2}
$$

El trabajo es la energía que pierden los cuerpos:

$$
W_{\text{máx}}=C\left(T_1+T_2-2\sqrt{T_1T_2}\right)=C\left(\sqrt{T_1}-\sqrt{T_2}\right)^2
$$

En el primer ejemplo no se obtiene trabajo, y esa posibilidad se pierde al
crecer la entropía.

{{< /details >}}

## Problema 4

Resuma brevemente los resultados físicos del trabajo de investigación
desarrollado por usted.

## Problema 5

Analice y desarrolle un tema libre del sílabo, correspondiente a la segunda
parte del curso.
