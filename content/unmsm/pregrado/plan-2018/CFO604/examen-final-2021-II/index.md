---
title: "Termodinámica: examen final 2021-II (Félix)"
layout: "exam"
exam: "Examen final (Félix)"
semester: "2021-II"
author: "jesus-felix-sanchez-ortiz"
original: "https://drive.google.com/file/d/1nAnbEKfKH5X8n2DQqnE8zsuPT6oPkDYA/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Describa los fundamentos teóricos, resultados y conclusiones correspondientes a
los dos siguientes trabajos de investigación formativa desarrollados por usted
en el presente semestre académico.

a) Trabajo individual.

b) Trabajo grupal.

Esta pregunta depende del trabajo de cada estudiante, así que no lleva solución.

## Problema 2

Para el modelo matemático de un sistema termodinámico abierto monocomponente,
con un número variable $N$ de sus componentes, con ayuda de la ecuación
fundamental de la termodinámica se pide deducir y describir cada uno de los dos
siguientes potenciales termodinámicos o funciones características:

a) Energía libre de Helmholtz $F$ y representar cada una de sus propiedades.

b) Energía de Gibbs $G$ y representar cada una de sus propiedades.

Este problema es igual al 5 del
[examen parcial 2021-II](../examen-parcial-2021-ii/), donde está su solución.

## Problema 3

Con ayuda de la ecuación fundamental de la termodinámica para un sistema
abierto, se pide deducir las tres condiciones de equilibrio termodinámico en la
interfase líquido-vapor del sistema físico llamado agua.

Este problema es igual al 7 de la
[práctica calificada 1 2021-II](../practica-1-2021-ii/), donde está su solución.

## Problema 4

Explique brevemente el método de ciclos en el modelo del ciclo de Carnot y
analice sus etapas. Calcule el coeficiente de máximo rendimiento.

{{< details "Solución" >}}

El método de los ciclos aplica las dos leyes a un ciclo reversible elegido a
conveniencia. En un ciclo las funciones de estado vuelven a su valor inicial,
así que $\oint dU = 0$ y $\oint dS = 0$.

El ciclo de Carnot trabaja entre una fuente caliente a $T_1$ y una fría a $T_2$,
y tiene cuatro etapas reversibles. Para $\nu$ moles de gas ideal:

1. **Expansión isotérmica** a $T_1$, de $V_1$ a $V_2$. El gas absorbe $Q_1 = \nu
   R T_1\ln(V_2/V_1)$ y lo entrega como trabajo.
2. **Expansión adiabática**, de $V_2$ a $V_3$. No hay calor. El gas se enfría de
   $T_1$ a $T_2$ y hace trabajo a costa de su energía interna.
3. **Compresión isotérmica** a $T_2$, de $V_3$ a $V_4$. El gas cede $Q_2 = \nu R
   T_2\ln(V_3/V_4)$ a la fuente fría.
4. **Compresión adiabática**, de $V_4$ a $V_1$. El gas se calienta de $T_2$ a
   $T_1$ y vuelve al estado inicial.

En las adiabáticas $TV^{\gamma-1}$ es constante:

$$
T_1 V_2^{\gamma-1} = T_2 V_3^{\gamma-1}, \qquad
T_1 V_1^{\gamma-1} = T_2 V_4^{\gamma-1}.
$$

Al dividirlas resulta $V_2/V_1 = V_3/V_4$, y por lo tanto

$$
\frac{Q_2}{Q_1} = \frac{T_2}{T_1}.
$$

Como $\Delta U = 0$ en el ciclo, el trabajo neto es $W = Q_1 - Q_2$. El
rendimiento es

$$
\eta = \frac{W}{Q_1} = 1 - \frac{Q_2}{Q_1} = 1 - \frac{T_2}{T_1}.
$$

El resultado no depende del gas. Para cualquier máquina que trabaje entre las
mismas fuentes, la segunda ley exige

$$
\frac{Q_1}{T_1} - \frac{Q_2}{T_2} \leq 0
\quad \Rightarrow \quad
\eta \leq 1 - \frac{T_2}{T_1},
$$

de modo que el de Carnot es el rendimiento máximo. Solo sería 1 si $T_2 = 0$.
Por ejemplo, entre 500 K y 300 K el máximo es $\eta = 0{,}40$.

{{< /details >}}

## Problema 5

¿Cuál es el aporte científico de Nernst en relación al cero absoluto?

{{< details "Solución" >}}

Walther Nernst propuso en 1906 el teorema del calor, que hoy es la tercera ley
de la termodinámica. Estudiaba reacciones químicas a bajas temperaturas y
observó que $\Delta G$ y $\Delta H$ se acercan entre sí, con la misma tangente
horizontal, cuando $T \to 0$. Como $\Delta G = \Delta H - T\Delta S$ y $\Delta
S = -(\partial \Delta G/\partial T)_p$, eso significa que

$$
\lim_{T \to 0} \Delta S = 0
$$

para todo proceso isotérmico entre estados de equilibrio.

En 1912 dedujo de ahí que el cero absoluto es inalcanzable: ningún proceso puede
llevar un sistema a $T = 0$ en un número finito de pasos. La razón es que las
curvas $S(T)$ de dos valores distintos de un parámetro, como la presión, se
juntan en $T = 0$. Cada enfriamiento reduce entonces la temperatura menos que el
anterior.

El teorema permitió calcular equilibrios químicos solo con datos caloríficos.
Nernst recibió el Premio Nobel de Química de 1920 por su trabajo en
termoquímica.

{{< /details >}}

## Problema 6

Formule y explique algunas aplicaciones de la termodinámica clásica.

{{< details "Solución" >}}

Una respuesta posible, con tres aplicaciones:

**Máquinas térmicas.** Una central térmica toma calor $Q_1$ de una fuente
caliente y entrega trabajo $W$. La segunda ley fija el límite $W \leq Q_1(1 -
T_2/T_1)$. Por eso se busca que el vapor entre a la turbina a la mayor
temperatura posible.

**Refrigeradores y bombas de calor.** Son ciclos recorridos al revés: con un
trabajo $W$ se extrae calor $Q_2$ de la fuente fría. El coeficiente de desempeño
máximo es

$$
\frac{Q_2}{W} \leq \frac{T_2}{T_1 - T_2}.
$$

Entre 275 K y 300 K el máximo es 11.

**Cambios de fase.** De la igualdad de los potenciales químicos de dos fases
sale la ecuación de Clausius-Clapeyron:

$$
\frac{dp}{dT} = \frac{L}{T\,\Delta V}.
$$

Explica por qué el agua hierve a menor temperatura en la altura, donde la
presión es menor, y por qué una olla a presión cocina más rápido.

{{< /details >}}
