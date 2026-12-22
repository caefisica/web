---
title: "Termodinámica: examen parcial 2021-II (Félix)"
layout: "exam"
exam: "Examen parcial (Félix)"
semester: "2021-II"
author: "jesus-felix-sanchez-ortiz"
original: "https://drive.google.com/file/d/1ouTa6Wl2PkuyeC3M8A51B-c8OVtkcWPu/view"
date: 2026-12-22
draft: false
math: true
---

Se deben contestar seis preguntas. En las preguntas 1 a 6 se elige y contesta
solo una de las dos opciones.

## Problema 1

1.1) ¿Qué se entiende por función termodinámica? Describa la diferencia entre
una función termodinámica de estado y una función termodinámica de proceso.
Enuncie algunas de sus características y dé algunos ejemplos de funciones
termodinámicas.

1.2) ¿Qué se entiende por ecuación de estado? Explique en qué consiste una
ecuación térmica de estado y qué es una ecuación calórica de estado. Enuncie
ejemplos de ecuaciones de estado para el gas ideal y para el gas real.

{{< details "Solución" >}}

**1.1)** Una función termodinámica es una magnitud que depende de las variables
que describen al sistema, como $T$, $p$, $V$ y $N$.

Una **función de estado** depende solo del estado de equilibrio, no de cómo se
llegó a él. Su diferencial es exacta y su integral en un ciclo es cero:

$$
\oint dU = 0, \qquad \int_1^2 dU = U_2 - U_1.
$$

Son funciones de estado $U$, $S$, $H = U + pV$, $F = U - TS$ y $G = H - TS$.

Una **función de proceso** depende del camino entre los dos estados. No existe
«el calor del sistema», solo el calor intercambiado en un proceso. Por eso se
escribe $\delta Q$ y $\delta W$, que no son diferenciales exactas, y en un ciclo

$$
\oint \delta Q = \oint \delta W \neq 0 \quad \text{en general}.
$$

Un ejemplo: un gas ideal que pasa de $V_1$ a $V_2$ con la misma temperatura
inicial y final tiene siempre $\Delta U = 0$. El trabajo es $\nu R
T\ln(V_2/V_1)$ si la expansión es isotérmica y reversible, y cero si es libre en
el vacío.

**1.2)** Una ecuación de estado relaciona las variables de un sistema en
equilibrio. Hay de dos tipos.

La **ecuación térmica** relaciona presión, volumen y temperatura, $p = p(T, V)$.
Para $\nu$ moles:

$$
pV = \nu R T \quad \text{(gas ideal)}, \qquad
\left(p + \frac{a\nu^2}{V^2}\right)(V - \nu b) = \nu R T
\quad \text{(Van der Waals)}.
$$

La constante $a$ mide la atracción entre las moléculas y $b$ el volumen que
ocupan.

La **ecuación calórica** da la energía interna, $U = U(T, V)$. Con $C_V$
constante:

$$
U = C_V T + U_0 \quad \text{(gas ideal)}, \qquad
U = C_V T - \frac{a\nu^2}{V} + U_0 \quad \text{(Van der Waals)}.
$$

Las dos ecuaciones no son independientes. La segunda ley exige

$$
\left(\frac{\partial U}{\partial V}\right)_T
= T\left(\frac{\partial p}{\partial T}\right)_V - p,
$$

que vale 0 para el gas ideal y $a\nu^2/V^2$ para el de Van der Waals.

{{< /details >}}

## Problema 2

2.1) Represente matemáticamente la forma diferencial e integral de la primera
ley de la termodinámica para un sistema termodinámico simple y cerrado. Formule
un problema o ejercicio de su aplicación, resuélvalo y analice sus resultados.

2.2) Represente matemáticamente la forma diferencial e integral de la segunda
ley de la termodinámica para un sistema termodinámico simple y cerrado. Formule
un problema o ejercicio de su aplicación, resuélvalo y analice sus resultados.

{{< details "Solución" >}}

**2.1)** Con $W$ como el trabajo que hace el sistema,

$$
dU = \delta Q - p\, dV, \qquad
U_2 - U_1 = Q - \int_{V_1}^{V_2} p\, dV.
$$

_Ejercicio._ Dos moles de un gas ideal monoatómico se calientan de 300 K a 400 K
a presión constante. Halle $Q$, $W$ y $\Delta U$.

$$
W = \nu R\,\Delta T = 2(8{,}314)(100)\ \text{J} = 1663\ \text{J},
$$

$$
\Delta U = \tfrac32 \nu R\,\Delta T = 2494\ \text{J}, \qquad
Q = \Delta U + W = 4157\ \text{J}.
$$

_Análisis._ El 60 % del calor aumenta la energía interna y el 40 % sale como
trabajo de expansión. A volumen constante bastarían 2494 J para el mismo cambio
de temperatura. Por eso $C_p > C_V$.

**2.2)** Para un sistema simple y cerrado,

$$
dS \geq \frac{\delta Q}{T}, \qquad
S_2 - S_1 \geq \int_1^2 \frac{\delta Q}{T}.
$$

La igualdad vale para los procesos reversibles. En un proceso irreversible $T$
es la temperatura de la fuente que entrega el calor. Si el sistema está aislado,
$\Delta S \geq 0$.

_Ejercicio._ Un kilogramo de hielo a 0 °C se derrite en una habitación a 20 °C y
queda como agua a 0 °C. El calor de fusión es 334 kJ/kg. Halle el cambio total
de entropía.

$$
\Delta S_{\text{hielo}} = \frac{334\,000}{273{,}15}\ \frac{\text{J}}{\text{K}}
= 1223\ \frac{\text{J}}{\text{K}}, \qquad
\Delta S_{\text{hab}} = -\frac{334\,000}{293{,}15}\ \frac{\text{J}}{\text{K}}
= -1139\ \frac{\text{J}}{\text{K}}.
$$

$$
\Delta S_{\text{total}} \approx 83\ \frac{\text{J}}{\text{K}} > 0.
$$

_Análisis._ El total es positivo, así que el proceso es irreversible y ocurre
por sí solo. Sería reversible solo si la habitación estuviera también a 0 °C.

{{< /details >}}

## Problema 3

3.1) Deduzca la ecuación fundamental de la termodinámica, brevemente explique su
sentido físico y comente acerca de su importancia en el desarrollo de la teoría
clásica del calor.

3.2) Explique acerca de los métodos de investigación de la termodinámica y
enuncie algunas de sus aplicaciones.

{{< details "Solución" >}}

**3.1)** En un proceso reversible la primera ley da $\delta Q = dU + p\, dV$ y
la segunda da $\delta Q = T\, dS$. Al igualarlas:

$$
T\, dS = dU + p\, dV.
$$

Si el sistema es abierto se agrega el término $-\mu\, dN$ a la derecha.

_Sentido físico._ La energía interna cambia por dos vías: una térmica, $T\,dS$,
y una mecánica, $-p\,dV$. Aunque la dedujimos con un proceso reversible, la
ecuación solo contiene funciones de estado. Por eso vale entre dos estados de
equilibrio vecinos cualquiera que sea el proceso que los une.

_Importancia._ Reúne la primera y la segunda ley en una sola expresión. De ella
salen los potenciales $H$, $F$ y $G$, las relaciones de Maxwell, las condiciones
de equilibrio y la relación entre las ecuaciones térmica y calórica de estado.

**3.2)** La termodinámica usa sobre todo dos métodos.

El **método de los ciclos** elige un ciclo reversible adecuado y le aplica las
dos leyes. Con él Carnot y Clausius hallaron el rendimiento máximo de una
máquina y la entropía. También da la ecuación de Clausius-Clapeyron.

El **método de los potenciales** (o de las funciones características), de Gibbs,
parte de la ecuación fundamental. Si se conoce un potencial en sus variables
naturales, por ejemplo $F(T, V, N)$, todas las propiedades del sistema se
obtienen derivando.

Ambos son fenomenológicos: parten de leyes experimentales y no necesitan un
modelo de las moléculas. La física estadística complementa esa descripción,
porque calcula los potenciales a partir de los estados microscópicos.

Entre sus aplicaciones están los motores, las turbinas y los refrigeradores, los
cambios de fase, el equilibrio químico, la licuefacción de gases y la física de
la atmósfera.

{{< /details >}}

## Problema 4

4.1) Explique en qué consiste la tercera ley de la termodinámica, describa sus
principales consecuencias y aplicaciones en la ciencia y tecnología.

4.2) ¿En qué consiste el equilibrio termodinámico? Desarrolle brevemente un
ejemplo de su aplicación.

{{< details "Solución" >}}

**4.1)** La tercera ley, o teorema de Nernst, dice que el cambio de entropía en
un proceso isotérmico entre estados de equilibrio tiende a cero cuando $T \to
0$. En la forma de Planck, la entropía de una sustancia pura en un cristal
perfecto cumple

$$
\lim_{T \to 0} S = 0.
$$

Sus consecuencias principales son:

- La entropía tiene un valor absoluto: $S(T) = \int_0^T C_p\, dT'/T'$, más los
  términos $L/T$ de los cambios de fase.
- Para que esa integral converja, las capacidades caloríficas tienden a cero
  cuando $T \to 0$.
- El coeficiente de dilatación también tiende a cero, porque $(\partial
  V/\partial T)_p = -(\partial S/\partial p)_T \to 0$.
- No se puede llegar al cero absoluto en un número finito de pasos.

El gas ideal clásico, con $C_V$ constante, no cumple esta ley. A temperaturas
muy bajas hace falta la descripción cuántica.

Se aplica al calcular equilibrios químicos con entropías tabuladas y en la
física de bajas temperaturas: desimanación adiabática, superconductividad y
superfluidez.

**4.2)** Un sistema está en equilibrio termodinámico cuando sus variables no
cambian con el tiempo y no hay flujos de energía ni de materia. Incluye tres
equilibrios: térmico (igual $T$), mecánico (igual $p$) y químico (igual $\mu$).
En un sistema aislado corresponde al máximo de la entropía.

_Ejemplo._ Dos cuerpos con capacidades caloríficas $C_1$ y $C_2$ y temperaturas
$T_1$ y $T_2$ se ponen en contacto dentro de una caja aislante. La energía se
conserva, así que la temperatura final cumple

$$
C_1(T_f - T_1) + C_2(T_f - T_2) = 0
\quad \Rightarrow \quad
T_f = \frac{C_1 T_1 + C_2 T_2}{C_1 + C_2}.
$$

El cambio de entropía es

$$
\Delta S = C_1\ln\frac{T_f}{T_1} + C_2\ln\frac{T_f}{T_2} \geq 0,
$$

y es cero solo si $T_1 = T_2$, es decir, si ya había equilibrio.

{{< /details >}}

## Problema 5

5.1) Para el modelo de un sistema termodinámico abierto y monocomponente se pide
construir o deducir las expresiones analíticas de los siguientes dos potenciales
termodinámicos:

a) Función característica energía libre de Helmholtz $F = F(T, V, N)$.

b) Función característica energía de Gibbs $G = G(T, p, N)$.

El original pide elegir entre dos opciones, pero solo trae la 5.1.

{{< details "Solución" >}}

La ecuación fundamental de un sistema abierto con un solo componente es

$$
dU = T\, dS - p\, dV + \mu\, dN.
$$

**a)** Cambiamos la variable $S$ por $T$ con $T\, dS = d(TS) - S\, dT$:

$$
F = U - TS, \qquad dF = -S\, dT - p\, dV + \mu\, dN.
$$

Sus propiedades son las derivadas parciales:

$$
S = -\left(\frac{\partial F}{\partial T}\right)_{V,N}, \quad
p = -\left(\frac{\partial F}{\partial V}\right)_{T,N}, \quad
\mu = \left(\frac{\partial F}{\partial N}\right)_{T,V}.
$$

**b)** En $F$ cambiamos además $V$ por $p$ con $p\, dV = d(pV) - V\, dp$:

$$
G = U - TS + pV, \qquad dG = -S\, dT + V\, dp + \mu\, dN.
$$

Sus propiedades son

$$
S = -\left(\frac{\partial G}{\partial T}\right)_{p,N}, \quad
V = \left(\frac{\partial G}{\partial p}\right)_{T,N}, \quad
\mu = \left(\frac{\partial G}{\partial N}\right)_{T,p}.
$$

$G$ es extensiva y, de sus tres variables, solo $N$ lo es. Entonces $G(T, p,
N) = N\,g(T, p)$, y al derivar respecto a $N$:

$$
G = \mu N.
$$

El potencial químico de una sustancia pura es la energía de Gibbs por partícula.

{{< /details >}}

## Problema 6

6.1) Deduzca dos relaciones termodinámicas de Maxwell.

6.2) Deduzca las expresiones matemáticas del potencial químico para un sistema
termodinámico abierto monocomponente.

{{< details "Solución" >}}

**6.1)** Si $dz = M\, dx + N\, dy$ es una diferencial exacta, entonces
$(\partial M/\partial y)_x = (\partial N/\partial x)_y$. Aplicamos esto a dos
potenciales de un sistema cerrado.

De $dF = -S\, dT - p\, dV$:

$$
\left(\frac{\partial S}{\partial V}\right)_T
= \left(\frac{\partial p}{\partial T}\right)_V.
$$

De $dG = -S\, dT + V\, dp$:

$$
\left(\frac{\partial S}{\partial p}\right)_T
= -\left(\frac{\partial V}{\partial T}\right)_p.
$$

Las dos expresan cambios de entropía, difíciles de medir, con cantidades que
salen de la ecuación térmica de estado.

**6.2)** Partimos de $dU = T\, dS - p\, dV + \mu\, dN$ y de las diferenciales de
los otros potenciales:

$$
\begin{aligned}
dH &= T\, dS + V\, dp + \mu\, dN, \\
dF &= -S\, dT - p\, dV + \mu\, dN, \\
dG &= -S\, dT + V\, dp + \mu\, dN.
\end{aligned}
$$

En cada una, $\mu$ es el coeficiente de $dN$:

$$
\mu = \left(\frac{\partial U}{\partial N}\right)_{S,V}
= \left(\frac{\partial H}{\partial N}\right)_{S,p}
= \left(\frac{\partial F}{\partial N}\right)_{T,V}
= \left(\frac{\partial G}{\partial N}\right)_{T,p}.
$$

De la ecuación fundamental despejada para la entropía sale una más:

$$
\mu = -T\left(\frac{\partial S}{\partial N}\right)_{U,V}.
$$

El potencial químico es la energía que cuesta agregar una partícula cuando las
otras dos variables quedan fijas. Todas las expresiones dan el mismo valor;
cambia solo qué variables se mantienen constantes.

{{< /details >}}

## Problema 7

Haga un resumen de su trabajo de investigación formativa personal.

Esta pregunta depende del trabajo de cada estudiante, así que no lleva solución.
