---
title: "Física Molecular: examen sustitutorio 2021-I"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2021-I"
author: "garin-fedor-janampa-ananos"
original: "https://drive.google.com/file/d/1uRtMIn4zTYQjpHLIqq1oD-rNuPafe62_/view"
date: 2026-12-22
draft: false
math: true
---

Examen sustitutorio del 15 de setiembre de 2021. Tiene un solo problema.

## Problema 1

Un gas experimenta tres procesos termodinámicos: (I) un proceso isobárico
duplicando su volumen; (II) luego, un proceso de expansión adiabática y
finalmente (III) un proceso de compresión isotérmica volviendo a su estado
inicial. Si el gas en cuestión está compuesto por $25{,}0$ moles de un gas
monoatómico que se encuentra inicialmente a una presión de $5{,}00\ \text{atm}$
y una temperatura de $600\ \text{K}$, calcule:

- **a)** El volumen del gas en (I).
- **b)** El volumen y temperatura del gas en (II).
- **c)** La temperatura del gas en (III).
- **d)** El volumen del gas en (III).
- **e)** El trabajo del gas en (I), (II) y (III).
- **f)** El calor absorbido por el gas en (I), (II) y (III).
- **g)** La eficiencia termodinámica del ciclo.

{{< details "Solución" >}}

Se toma el estado del gas al final de cada proceso y $R =
8{,}314\ \text{J/(mol·K)}$. El producto $nRT_1$ vale $1{,}247\times
10^5\ \text{J}$.

{{< svg src="ciclo.typ" alt="Ciclo en el diagrama de presión contra volumen: tramo horizontal de 0,246 a 0,492 m³, curva adiabática hasta 1,39 m³ e isoterma de regreso" >}}

**a)** El volumen inicial es $V_1 = nRT_1/p_1 = 0{,}246\ \text{m}^3$. Al final
del proceso I, $V_2 = 2V_1 = 0{,}492\ \text{m}^3$ y $T_2 = 1200\ \text{K}$.

**b)** El proceso II termina sobre la isoterma de $600\ \text{K}$, así que
$T_3 = 600\ \text{K}$. Como $TV^{2/3}$ es constante,

$$
V_3 = V_2\left(\frac{1200}{600}\right)^{3/2} = 1{,}39\ \text{m}^3
$$

**c)** En el proceso III la temperatura es constante: $600\ \text{K}$.

**d)** El gas vuelve al volumen inicial, $V_1 = 0{,}246\ \text{m}^3$.

**e)** Los trabajos son

$$
W_I = p_1(V_2 - V_1) = nRT_1 = 125\ \text{kJ}
$$

$$
W_{II} = \tfrac{3}{2}nR(T_2 - T_3) = 187\ \text{kJ}
$$

$$
W_{III} = nRT_1\ln\frac{V_1}{V_3} = -216\ \text{kJ}
$$

**f)** Los calores son

$$
Q_I = \tfrac{5}{2}nR(T_2 - T_1) = 312\ \text{kJ}, \qquad Q_{II} = 0, \qquad Q_{III} = W_{III} = -216\ \text{kJ}
$$

En el proceso III el gas cede calor.

**g)** El trabajo neto es $125 + 187 - 216 = 96\ \text{kJ}$ y la eficiencia es

$$
\eta = \frac{W_{\text{neto}}}{Q_I} = \frac{95{,}7}{311{,}8} = 0{,}307
$$

{{< /details >}}
