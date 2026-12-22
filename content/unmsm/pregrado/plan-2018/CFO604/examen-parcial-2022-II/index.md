---
title: "Termodinámica: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "jesus-felix-sanchez-ortiz"
original: "https://drive.google.com/file/d/1XYz49PLqlmQR5oqyWXRYxoGvKMkfQAjh/view"
date: 2026-12-22
draft: false
math: true
---

El examen tiene una duración de 90 minutos y debe ser desarrollado con lapicero
de color azul o negro, tener una ordenada y correcta redacción, sin enmendaduras
ni borrones.

## Problema 1

¿Qué es un proceso termodinámico y qué tipos de procesos termodinámicos
fundamentales se definen en la Termodinámica? (2 puntos)

{{< details "Solución" >}}

Un proceso termodinámico es el paso de un sistema de un estado de equilibrio a
otro. En él cambia al menos una de las variables de estado, como $P$, $V$ o $T$.

Según la variable o cantidad que se mantiene constante:

- Isotérmico: $T$ constante.
- Isobárico: $P$ constante.
- Isocórico: $V$ constante.
- Adiabático: no hay intercambio de calor, $\delta Q=0$. Si además es
  reversible, es isentrópico, con $S$ constante.
- Politrópico: $PV^n$ constante. En el gas ideal contiene a los anteriores como
  casos particulares.

Según cómo ocurre:

- Cuasiestático: es tan lento que pasa por una sucesión de estados de
  equilibrio.
- Reversible: se puede invertir sin dejar cambios en el sistema ni en el
  entorno.
- Irreversible: no se puede invertir así. Todos los procesos reales son de este
  tipo.
- Cíclico: el estado final es igual al inicial.

{{< /details >}}

## Problema 2

¿Qué es una función termodinámica y qué tipos de funciones termodinámicas se
definen en la teoría clásica del calor o Termodinámica? (2 puntos)

{{< details "Solución" >}}

Una función termodinámica, o función de estado, es una cantidad que depende solo
del estado de equilibrio del sistema y no del camino por el que llegó a él. Su
cambio entre dos estados es siempre el mismo, su diferencial es exacta y su
integral en un ciclo es cero:

$$
\oint dU=0,\qquad\oint dS=0
$$

El calor y el trabajo no son funciones de estado, porque dependen del proceso.

Las funciones más usadas son

- la energía interna $U$ y la entropía $S$, que introducen la primera y la
  segunda ley;
- los potenciales que se obtienen de $U$: la entalpía $H=U+PV$, la energía libre
  de Helmholtz $F=U-TS$ y la energía de Gibbs $G=H-TS$.

También se clasifican en extensivas, que son proporcionales al tamaño del
sistema ($U$, $S$, $V$, $H$, $F$, $G$), e intensivas, que no dependen de él
($T$, $P$, $\mu$).

{{< /details >}}

## Problema 3

Para el modelo matemático del gas ideal escriba la ecuación matemática, grafique
e interprete sus resultados en los siguientes procesos termodinámicos: (2
puntos)

- (a) En el proceso isotérmico.
- (b) En el proceso isobárico.

{{< details "Solución" >}}

La ecuación de estado es $PV=nRT$.

**(a) Proceso isotérmico.** Con $T$ constante,

$$
P=\frac{nRT}{V}
$$

La gráfica es una hipérbola. La energía interna del gas ideal depende solo de
$T$, así que $\Delta U=0$ y todo el calor recibido se convierte en trabajo:

$$
Q=W=\int_{V_1}^{V_2}P\,dV=nRT\ln\frac{V_2}{V_1}
$$

{{< img src="isotermica.png" alt="Expansión isotérmica en el plano P-V. La curva es una hipérbola que baja de V1 a V2. El área bajo la curva es el trabajo." >}}

**(b) Proceso isobárico.** Con $P$ constante, el volumen es proporcional a la
temperatura:

$$
\frac{V_1}{T_1}=\frac{V_2}{T_2}
$$

El calor recibido aumenta la energía interna y además produce trabajo:

$$
\begin{aligned}W&=P(V_2-V_1)=nR(T_2-T_1)\\\Delta U&=nC_V(T_2-T_1)\\Q&=\Delta U+W=nC_P(T_2-T_1)\end{aligned}
$$

De la última línea sale la relación de Mayer, $C_P-C_V=R$.

{{< img src="isobarica.png" alt="Expansión isobárica en el plano P-V. La recta es horizontal, de V1 a V2. El área bajo la recta es el trabajo." >}}

{{< /details >}}

## Problema 4

Represente matemáticamente las formas diferencial e integral de la primera ley
de la Termodinámica para un sistema termodinámico cerrado simple, explique su
significado. Formule un problema de aplicación de la primera ley de la
Termodinámica, resuélvalo y analice sus resultados. (3 puntos)

{{< details "Solución" >}}

Con $W$ como el trabajo que hace el sistema, la forma diferencial es

$$
dU=\delta Q-\delta W=\delta Q-P\,dV
$$

y la forma integral entre los estados 1 y 2 es

$$
\Delta U=U_2-U_1=Q-\int_{V_1}^{V_2}P\,dV
$$

La energía se conserva. El calor que entra al sistema aumenta su energía interna
o sale como trabajo. Aunque $Q$ y $W$ dependen del proceso, su diferencia no:
$U$ es una función de estado. El término $P\,dV$ vale para un proceso
reversible.

**Problema.** Un mol de gas ideal a 300 K duplica su volumen a temperatura
constante. ¿Cuánto calor recibe?

**Resolución.** La energía interna no cambia, $\Delta U=0$, y

$$
Q=W=RT\ln2=(8{,}314)(300)(0{,}693)\approx1{,}73\times10^3\ \text{J}
$$

**Análisis.** El gas toma 1,73 kJ del entorno y los entrega como trabajo. Si la
misma expansión fuera adiabática, el trabajo saldría de la energía interna y el
gas se enfriaría.

{{< /details >}}

## Problema 5

Represente matemáticamente las formas diferencial e integral de la segunda ley
de la Termodinámica para un sistema termodinámico cerrado simple. Formule un
problema de su aplicación, resuélvalo y analice sus resultados. (3 puntos)

{{< details "Solución" >}}

La forma diferencial y la forma integral son

$$
dS\ge\frac{\delta Q}{T},\qquad S_2-S_1\ge\int_1^2\frac{\delta Q}{T}
$$

La igualdad vale para un proceso reversible y la desigualdad para uno
irreversible. $T$ es la temperatura de la fuente que entrega el calor. En un
ciclo se obtiene la desigualdad de Clausius, y en un sistema aislado la entropía
no puede disminuir:

$$
\oint\frac{\delta Q}{T}\le0,\qquad\Delta S_{\text{aislado}}\ge0
$$

**Problema.** Un kilogramo de agua a 20 °C se pone en contacto con un depósito a
100 °C hasta que alcanza su temperatura. Calcule el cambio de entropía del agua,
del depósito y del conjunto. El calor específico del agua es $c=4186$ J/(kg·K).

**Resolución.** Las temperaturas son 293,15 K y 373,15 K. El agua recibe calor
de manera gradual y el depósito lo entrega a temperatura fija:

$$
\begin{aligned}\Delta S_{\text{agua}}&=mc\ln\frac{T_2}{T_1}\approx1010\ \text{J/K}\\[1ex]\Delta S_{\text{dep}}&=-\frac{mc\,(T_2-T_1)}{T_2}\approx-897\ \text{J/K}\end{aligned}
$$

$$
\Delta S_{\text{total}}\approx113\ \text{J/K}
$$

**Análisis.** El total es positivo, así que el proceso es irreversible. La
entropía del depósito disminuye, pero la del agua aumenta más. Con varios
depósitos a temperaturas intermedias el total sería menor, como en el
[problema 3 del parcial de Castillo](../examen-parcial-castillo-2021-ii/#problema-3).

{{< /details >}}

## Problema 6

Deduzca la ecuación fundamental de la Termodinámica para un sistema
termodinámico simple. Aplique dicha ecuación para calcular la función entropía
$S=S(T,V)$ para el modelo del gas ideal. (3 puntos)

{{< details "Solución" >}}

**Ecuación fundamental.** En un proceso reversible la segunda ley da $\delta
Q=T\,dS$ y el trabajo es $\delta W=P\,dV$. Al reemplazar en la primera ley,

$$
dU=T\,dS-P\,dV
$$

Todas las cantidades son funciones de estado. Por eso la ecuación vale entre dos
estados de equilibrio próximos, aunque el proceso real no sea reversible.

**Entropía del gas ideal.** Se despeja $dS$ y se usan $dU=nC_V\,dT$ y $P=nRT/V$:

$$
dS=\frac{dU}{T}+\frac PT\,dV=nC_V\frac{dT}{T}+nR\frac{dV}{V}
$$

Con $C_V$ constante se integra desde un estado de referencia $(T_0,V_0)$:

$$
S(T,V)=S_0+nC_V\ln\frac{T}{T_0}+nR\ln\frac{V}{V_0}
$$

La entropía aumenta con la temperatura y con el volumen.

{{< /details >}}

## Problema 7

Explique en qué consiste la tercera ley de la Termodinámica y enuncie algunas de
sus aplicaciones. (3 puntos)

{{< details "Solución" >}}

La tercera ley, o teorema de Nernst, dice que el cambio de entropía en un
proceso isotérmico reversible tiende a cero cuando la temperatura tiende al cero
absoluto:

$$
\lim_{T\to0}\Delta S=0
$$

En la forma de Planck, la entropía de un cristal perfecto es cero en $T=0$. Un
enunciado equivalente es que no se puede llegar al cero absoluto con un número
finito de procesos.

Consecuencias y aplicaciones:

- Permite calcular entropías absolutas a partir de medidas de calor, sin una
  constante desconocida:

$$
S(T)=\int_0^T\frac{C_P(T')}{T'}\,dT'
$$

A esto se suma $L/T$ por cada cambio de fase.

- Las capacidades caloríficas tienden a cero cuando $T\to0$. De otro modo, la
  integral anterior no sería finita.
- El coeficiente de dilatación térmica también tiende a cero, porque
  $V\beta=-(\partial S/\partial P)_T$.
- El modelo del gas ideal clásico, con $C_V$ constante, no puede valer a
  temperaturas muy bajas.
- En química, permite calcular constantes de equilibrio con entropías absolutas
  de tablas.
- En criogenia, explica por qué cada etapa de enfriamiento, como la
  desmagnetización adiabática, rinde menos cerca del cero absoluto.

{{< /details >}}

## Problema 8

Deducir las expresiones analíticas solo de dos potenciales termodinámicos o
funciones características que se enuncian a continuación: (2 puntos)

- (a) Energía interna $U$.
- (b) Energía libre de Helmholtz $F$.
- (c) Energía de Gibbs $G$.
- (d) La entalpía $H$.

{{< details "Solución" >}}

Se deducen los cuatro. El punto de partida es la ecuación fundamental, y cada
uno de los otros potenciales se obtiene con una transformación de Legendre.

**(a) Energía interna.** Sus variables naturales son $S$ y $V$:

$$
dU=T\,dS-P\,dV,\qquad T=\left(\frac{\partial U}{\partial S}\right)_V,\quad P=-\left(\frac{\partial U}{\partial V}\right)_S
$$

**(b) Energía libre de Helmholtz.** Se define $F=U-TS$, y $dF=dU-T\,dS-S\,dT$:

$$
dF=-S\,dT-P\,dV,\qquad S=-\left(\frac{\partial F}{\partial T}\right)_V,\quad P=-\left(\frac{\partial F}{\partial V}\right)_T
$$

A temperatura constante, la disminución de $F$ es el trabajo máximo que puede
hacer el sistema.

**(c) Energía de Gibbs.** Se define $G=U-TS+PV$:

$$
dG=-S\,dT+V\,dP,\qquad S=-\left(\frac{\partial G}{\partial T}\right)_P,\quad V=\left(\frac{\partial G}{\partial P}\right)_T
$$

Es mínima en el equilibrio a $T$ y $P$ constantes.

**(d) Entalpía.** Se define $H=U+PV$:

$$
dH=T\,dS+V\,dP,\qquad T=\left(\frac{\partial H}{\partial S}\right)_P,\quad V=\left(\frac{\partial H}{\partial P}\right)_S
$$

A presión constante, el cambio de $H$ es el calor recibido.

{{< /details >}}
