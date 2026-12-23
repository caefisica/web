---
title: "Termodinámica: examen parcial 2015-I"
layout: "exam"
exam: "Examen parcial"
semester: "2015-I"
author: "jesus-felix-sanchez-ortiz"
date: 2026-12-22
draft: false
math: true
---

De las siguientes preguntas, elija y conteste solo cinco.

## Problema 1

Defina brevemente los conceptos físicos fundamentales de la Teoría Clásica del
Calor. Describa las propiedades de los sistemas termodinámicos.

{{< details "Solución" >}}

**Conceptos.** Los principales son

- Sistema: la parte del universo que se estudia. Lo demás es el entorno, y los
  separa una frontera.
- Estado de equilibrio: el estado en que las propiedades macroscópicas no
  cambian con el tiempo ni hay flujos dentro del sistema.
- Temperatura: la propiedad que tienen en común los sistemas en equilibrio
  térmico (ley cero).
- Calor: la energía que pasa de un sistema a otro por una diferencia de
  temperatura.
- Trabajo: la energía que se transfiere cuando cambia una variable externa, como
  el volumen.
- Energía interna y entropía: las funciones de estado que introducen la primera
  y la segunda ley.

**Sistemas.** Un sistema aislado no intercambia energía ni materia. Uno cerrado
intercambia solo energía. Uno abierto intercambia energía y materia.

**Propiedades.** Son extensivas si dependen del tamaño del sistema, como $V$,
$U$, $S$ y $N$. Son intensivas si no dependen de él, como $T$, $P$ y $\mu$. En
el equilibrio no son todas independientes: las relaciona una ecuación de estado,
$f(P,V,T)=0$.

{{< /details >}}

## Problema 2

Describa y explique brevemente los modelos matemáticos acerca de dos procesos
físicos termodinámicos fundamentales, en el ejemplo del sistema termodinámico
llamado "gas ideal". Formule sus ecuaciones matemáticas, analice y explique su
sentido físico, en cada uno de los casos.

{{< details "Solución" >}}

Se eligen el proceso isotérmico y el adiabático reversible, que son los del
ciclo de Carnot. Los procesos isotérmico e isobárico están en el
[problema 3 del parcial 2022-II](../examen-parcial-2022-ii/#problema-3).

**Proceso isotérmico.** Con $T$ constante, $PV=nRT$ da

$$
P_1V_1=P_2V_2,\qquad\Delta U=0,\qquad Q=W=nRT\ln\frac{V_2}{V_1}
$$

El gas no guarda energía: el calor que recibe sale por completo como trabajo.

**Proceso adiabático.** Con $\delta Q=0$, la primera ley es

$$
nC_V\,dT=-P\,dV=-nRT\,\frac{dV}{V}
$$

Al integrar, con $R/C_V=\gamma-1$, se obtiene

$$
TV^{\gamma-1}=\text{constante},\qquad PV^\gamma=\text{constante}
$$

$$
W=-\Delta U=nC_V(T_1-T_2)
$$

El trabajo sale de la energía interna, y el gas se enfría al expandirse. Como
$\gamma\gt1$, en el plano $P$-$V$ la curva adiabática baja más rápido que la
isotérmica.

{{< /details >}}

## Problema 3

Explique brevemente la primera ley de la Termodinámica y escriba su ecuación
matemática correspondiente, en la forma diferencial e integral. Formule dos
ejemplos de su aplicación y resuélvalos.

{{< details "Solución" >}}

La energía de un sistema cambia solo por el calor que recibe y el trabajo que
hace. Con $W$ como trabajo hecho por el sistema,

$$
dU=\delta Q-P\,dV,\qquad\Delta U=Q-\int_{V_1}^{V_2}P\,dV
$$

La energía interna $U$ es función de estado. El calor y el trabajo dependen del
proceso.

**Ejemplo 1.** Un kilogramo de agua hierve a 100 °C y a la presión de 1 atm. El
calor de vaporización es $2{,}257\times10^6$ J/kg y el volumen pasa de 0,001 m³
a 1,673 m³. ¿Cuánto cambia la energía interna?

El trabajo contra la atmósfera es

$$
W=P\,\Delta V=(1{,}013\times10^5)(1{,}672)\approx1{,}69\times10^5\ \text{J}
$$

y el cambio de energía interna es

$$
\Delta U=Q-W\approx2{,}09\times10^6\ \text{J}
$$

Solo el 7,5 % del calor se usa en empujar la atmósfera. El resto separa las
moléculas del líquido.

**Ejemplo 2.** Un mol de gas ideal monoatómico a 300 K se expande de forma
adiabática y reversible hasta duplicar su volumen. ¿Cuál es su temperatura final
y cuánto trabajo hace?

Con $\gamma=5/3$ y $C_V=\frac32R$,

$$
\begin{aligned}T_2&=T_1\left(\frac{V_1}{V_2}\right)^{\gamma-1}=300\,(0{,}5)^{2/3}\approx189\ \text{K}\\[1ex]W&=C_V(T_1-T_2)\approx1{,}38\times10^3\ \text{J}\end{aligned}
$$

{{< /details >}}

## Problema 4

Explique brevemente la segunda ley de la Termodinámica y escriba su ecuación
matemática correspondiente, en la forma diferencial e integral. Formule dos
ejemplos de su aplicación y resuélvalos.

{{< details "Solución" >}}

La segunda ley fija el sentido de los procesos. El calor no pasa por sí solo de
un cuerpo frío a uno caliente (Clausius), y ninguna máquina cíclica convierte en
trabajo todo el calor que toma de una sola fuente (Kelvin). En términos de la
entropía,

$$
dS\ge\frac{\delta Q}{T},\qquad S_2-S_1\ge\int_1^2\frac{\delta Q}{T}
$$

La igualdad corresponde a los procesos reversibles. En un sistema aislado,
$\Delta S\ge0$.

**Ejemplo 1.** Un mol de gas ideal se expande en el vacío, dentro de un
recipiente aislado, hasta duplicar su volumen. ¿Cuánto cambia su entropía?

No hay calor ni trabajo, y la temperatura no cambia. La entropía es función de
estado, así que se calcula con una expansión isotérmica reversible entre los
mismos estados:

$$
\Delta S=R\ln\frac{V_2}{V_1}=8{,}314\ln2\approx5{,}76\ \text{J/K}
$$

Es positiva aunque $Q=0$: el proceso es irreversible.

**Ejemplo 2.** Una máquina toma 1000 J de una fuente a 500 K y trabaja con otra
a 300 K. ¿Cuánto trabajo puede hacer como máximo?

En cada ciclo la máquina vuelve a su estado inicial, y la entropía de las dos
fuentes no puede disminuir:

$$
\;-\frac{Q_1}{T_1}+\frac{Q_2}{T_2}\ge0\quad\Rightarrow\quad Q_2\ge Q_1\frac{T_2}{T_1}=600\ \text{J}
$$

El trabajo es $W=Q_1-Q_2\le400$ J. La eficiencia no puede pasar de 40 %.

{{< /details >}}

## Problema 5

Deduzca la Ecuación Fundamental de la Termodinámica y escriba su ecuación
matemática correspondiente, para los casos de un sistema cerrado y abierto.
Formule dos ejemplos de su aplicación y resuélvalos.

{{< details "Solución" >}}

**Sistema cerrado.** En un proceso reversible, $\delta Q=T\,dS$ y $\delta
W=P\,dV$. La primera ley queda

$$
dU=T\,dS-P\,dV
$$

**Sistema abierto.** Si también cambia el número de partículas, $U=U(S,V,N)$ y
su diferencial tiene un término más:

$$
dU=T\,dS-P\,dV+\mu\,dN,\qquad\mu=\left(\frac{\partial U}{\partial N}\right)_{S,V}
$$

El potencial químico $\mu$ es la energía que gana el sistema por cada partícula
que entra, con $S$ y $V$ constantes. Con varias especies se suma $\mu_i\,dN_i$
para cada una.

**Ejemplo 1.** Halle la entropía de $n$ moles de gas ideal con $C_V$ constante.

$$
dS=\frac{dU+P\,dV}{T}=nC_V\frac{dT}{T}+nR\frac{dV}{V}
$$

$$
S=S_0+nC_V\ln\frac{T}{T_0}+nR\ln\frac{V}{V_0}
$$

**Ejemplo 2.** Halle cómo depende del volumen la energía interna de un gas de
van der Waals.

Se divide la ecuación fundamental entre $dV$ a $T$ constante, y se usa la
relación de Maxwell $(\partial S/\partial V)_T=(\partial P/\partial T)_V$:

$$
\left(\frac{\partial U}{\partial V}\right)_T=T\left(\frac{\partial P}{\partial T}\right)_V-P
$$

Con $P=nRT/(V-nb)-an^2/V^2$ resulta

$$
\left(\frac{\partial U}{\partial V}\right)_T=\frac{an^2}{V^2}
$$

La energía aumenta con el volumen, porque las moléculas se atraen. En el gas
ideal, $a=0$ y $U$ no depende de $V$.

{{< /details >}}

## Problema 6

Con ayuda del Método de Potenciales Termodinámicos o Funciones Características,
construya dos funciones energéticas (energía interna, energía libre de
Helmholtz, energía de Gibbs, entalpía) para el caso de un sistema compuesto de
un número arbitrario de $N$ partículas que varían su estructura.

{{< details "Solución" >}}

Se interpreta que el número de partículas puede cambiar. Entonces la ecuación
fundamental incluye el potencial químico:

$$
dU=T\,dS-P\,dV+\mu\,dN
$$

Se construyen la energía libre de Helmholtz y la energía de Gibbs.

**Energía libre de Helmholtz.** Se define $F=U-TS$. Al derivar se cancela
$T\,dS$:

$$
dF=-S\,dT-P\,dV+\mu\,dN
$$

Es función de $T$, $V$ y $N$, y de ella se obtienen

$$
S=-\left(\frac{\partial F}{\partial T}\right)_{V,N},\quad P=-\left(\frac{\partial F}{\partial V}\right)_{T,N},\quad\mu=\left(\frac{\partial F}{\partial N}\right)_{T,V}
$$

**Energía de Gibbs.** Se define $G=U-TS+PV$:

$$
dG=-S\,dT+V\,dP+\mu\,dN
$$

Es función de $T$, $P$ y $N$. Las dos primeras no dependen del tamaño del
sistema, y $G$ es extensiva. Por eso tiene que ser proporcional a $N$:

$$
G=\mu(T,P)\,N
$$

El potencial químico es la energía de Gibbs por partícula.

**Varias especies.** Si las partículas cambian de una especie a otra, como en
una reacción química, se reemplaza $\mu\,dN$ por $\sum_i\mu_i\,dN_i$. A $T$ y
$P$ constantes, $G$ es mínima en el equilibrio, y

$$
\sum_i\mu_i\,dN_i=0
$$

{{< /details >}}

## Problema 7

Describa y analice el Ciclo de Carnot y sus aplicaciones.

{{< details "Solución" >}}

Es un ciclo reversible entre dos fuentes, a temperaturas $T_1$ y $T_2$, con
$T_1\gt T_2$. Tiene cuatro etapas:

- 1 → 2: expansión isotérmica a $T_1$. El sistema recibe el calor $Q_1$.
- 2 → 3: expansión adiabática. La temperatura baja de $T_1$ a $T_2$.
- 3 → 4: compresión isotérmica a $T_2$. El sistema entrega el calor $Q_2$.
- 4 → 1: compresión adiabática. La temperatura vuelve a $T_1$.

{{< svg src="carnot.typ" alt="Ciclo de Carnot en el plano P-V. Dos isotermas, a T1 arriba y T2 abajo, unidas por dos adiabáticas. El recorrido es 1, 2, 3, 4 en el sentido de las agujas del reloj." >}}

**Eficiencia con un gas ideal.** En las isotermas,

$$
Q_1=nRT_1\ln\frac{V_2}{V_1},\qquad Q_2=nRT_2\ln\frac{V_3}{V_4}
$$

Las adiabáticas cumplen $T_1V_2^{\gamma-1}=T_2V_3^{\gamma-1}$ y
$T_1V_1^{\gamma-1}=T_2V_4^{\gamma-1}$. Al dividirlas, $V_2/V_1=V_3/V_4$, y

$$
\frac{Q_2}{Q_1}=\frac{T_2}{T_1}
$$

$$
\eta=\frac{W}{Q_1}=1-\frac{Q_2}{Q_1}=1-\frac{T_2}{T_1}
$$

**Análisis.** La eficiencia depende solo de las temperaturas, no de la
sustancia. Por la segunda ley, ninguna máquina que trabaje entre las mismas
fuentes puede superarla. Solo llegaría a 1 si $T_2=0$.

**Aplicaciones.**

- Es el límite con el que se compara toda máquina térmica real.
- Recorrido al revés, describe refrigeradores y bombas de calor. El refrigerador
  ideal extrae $Q_2=W\,T_2/(T_1-T_2)$.
- La relación $Q_2/Q_1=T_2/T_1$ define la escala absoluta de temperatura, sin
  usar ninguna sustancia.
- De ella se deducen la entropía y la ecuación de Clapeyron.

{{< /details >}}

## Problema 8

Desarrolle un "tema libre" relacionado a la Teoría Clásica del Calor.
