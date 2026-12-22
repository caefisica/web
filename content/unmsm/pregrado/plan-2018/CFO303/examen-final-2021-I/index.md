---
title: "Física Molecular: examen final 2021-I"
layout: "exam"
exam: "Examen final"
semester: "2021-I"
author: "garin-fedor-janampa-ananos"
original: "https://drive.google.com/file/d/1Bn2GdHuW3qxsYCHAr62s4brngrR5ZhW1/view"
date: 2026-12-22
draft: false
math: true
---

Examen final del 10 de setiembre de 2021.

## Problema 1

Medio litro de agua a $13{,}0\ \text{°C}$ se mezcla con $13{,}0\ \text{kg}$ de
hielo a $-23{,}0\ \text{°C}$ en un recipiente hermético y aislado. Determine el
cambio de entropía. Considere $c_{\text{agua}} = 4186\ \text{J/(kg·°C)}$,
$c_{\text{hielo}} = 2100\ \text{J/(kg·°C)}$ y $L_f = 3{,}33\times
10^5\ \text{J/kg}$.

{{< details "Solución" >}}

Primero se busca el estado final. Para enfriar el agua hasta $0\ \text{°C}$ y
congelarla hay que quitarle

$$
(0{,}500)(4186)(13{,}0) + (0{,}500)(3{,}33\times 10^5) = 1{,}937\times 10^5\ \text{J}
$$

El hielo necesitaría $(13{,}0)(2100)(23{,}0) = 6{,}279\times 10^5\ \text{J}$
para llegar a $0\ \text{°C}$. Por eso toda el agua se congela y queda hielo a
una temperatura $T_f$ bajo cero:

$$
(13{,}0)(2100)(T_f + 23{,}0) = 1{,}937\times 10^5 + (0{,}500)(2100)(0 - T_f)
$$

$$
T_f = -15{,}3\ \text{°C} = 257{,}8\ \text{K}
$$

El cambio de entropía tiene cuatro partes:

$$
\Delta S_1 = (0{,}500)(4186)\ln\frac{273{,}15}{286{,}15} = -97{,}3\ \text{J/K}
$$

$$
\Delta S_2 = -\frac{(0{,}500)(3{,}33\times 10^5)}{273{,}15} = -609{,}6\ \text{J/K}
$$

$$
\Delta S_3 = (0{,}500)(2100)\ln\frac{257{,}83}{273{,}15} = -60{,}6\ \text{J/K}
$$

$$
\Delta S_4 = (13{,}0)(2100)\ln\frac{257{,}83}{250{,}15} = 826{,}0\ \text{J/K}
$$

Las tres primeras son del agua que se enfría, se congela y sigue enfriándose
como hielo. La cuarta es del hielo que se calienta. La suma es

$$
\Delta S = 58{,}6\ \text{J/K}
$$

Es positiva, como corresponde a un proceso irreversible en un sistema aislado.

{{< /details >}}

## Problema 2

Un gas experimenta tres procesos termodinámicos: (I) un proceso isobárico
duplicando su volumen; (II) luego, un proceso de expansión adiabática y
finalmente (III) un proceso de compresión isotérmica volviendo a su estado
inicial. Si el gas en cuestión está compuesto por $25{,}0$ moles de un gas
monoatómico que se encuentra inicialmente a una presión de $5{,}00\ \text{atm}$
y una temperatura de $600\ \text{K}$, calcule la eficiencia térmica del ciclo
termodinámico que experimentan los $25{,}0$ moles de este gas.

{{< details "Solución" >}}

**Proceso I.** Al duplicar el volumen a presión constante, la temperatura pasa
de $T_1 = 600\ \text{K}$ a $2T_1 = 1200\ \text{K}$. El gas absorbe

$$
Q_I = \tfrac{5}{2}nR(2T_1 - T_1) = \tfrac{5}{2}nRT_1
$$

**Proceso II.** Es adiabático y termina en $T_1$, porque el proceso III es
isotérmico y llega al estado inicial. Con $\gamma - 1 = 2/3$,

$$
V_3 = 2V_1\left(\frac{2T_1}{T_1}\right)^{3/2} = 4\sqrt 2\,V_1
$$

**Proceso III.** El gas cede calor a temperatura $T_1$:

$$
|Q_{III}| = nRT_1\ln\frac{V_3}{V_1} = nRT_1\ln(4\sqrt 2)
$$

La eficiencia es

$$
\eta = 1 - \frac{|Q_{III}|}{Q_I} = 1 - \frac{2\ln(4\sqrt 2)}{5} = 0{,}307
$$

El ciclo tiene una eficiencia de $30{,}7\%$, que no depende del número de moles
ni de la presión. Los valores de cada proceso están en el
[examen sustitutorio](../examen-sustitutorio-2021-i/#problema-1).

{{< /details >}}

## Problema 3

Después de una medición minuciosa, un estudiante llega a recolectar una tabla de
valores para determinar la dependencia de una magnitud física $y$ respecto de
una variable $x$:

|   N |     x |     y |   N |    x |   y |
| --: | ----: | ----: | --: | ---: | --: |
|   1 | -10,0 | -50,0 |   9 | 99,0 | 146 |
|   2 | -3,00 | -37,4 |  10 |  122 | 187 |
|   3 |  8,00 | -17,6 |  11 |  201 | 330 |
|   4 |  17,0 | -1,40 |  12 |  235 | 391 |
|   5 |  29,0 |  20,2 |  13 |  345 | 589 |
|   6 |  53,0 |  63,4 |  14 |  388 | 666 |
|   7 |  84,0 |   119 |  15 |  401 | 690 |
|   8 |  93,0 |   135 |  16 |  450 | 778 |

Escriba la ley $y(x) = {?}$

{{< details "Solución" >}}

La razón $\Delta y/\Delta x$ entre puntos vecinos es constante. Por ejemplo,

$$
\frac{-37{,}4 - (-50{,}0)}{-3{,}00 - (-10{,}0)} = \frac{12{,}6}{7{,}00} = 1{,}80, \qquad \frac{778 - 690}{450 - 401} = \frac{88}{49} = 1{,}80
$$

La ley es lineal, con pendiente $1{,}80$. La ordenada en el origen sale del
primer punto: $-50{,}0 - 1{,}80(-10{,}0) = -32{,}0$.

$$
y = 1{,}80x - 32{,}0
$$

Todos los puntos cumplen la ley con el redondeo de la tabla, y el ajuste por
mínimos cuadrados da $y = 1{,}800x - 32{,}1$.

{{< /details >}}
