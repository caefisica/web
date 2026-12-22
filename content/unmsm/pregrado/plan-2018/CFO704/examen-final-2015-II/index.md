---
title: "Física Estadística: examen final 2015-II"
layout: "exam"
exam: "Examen final"
semester: "2015-II"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/1HuCNdSJRPImF-hq2nULXQtz86JE39H36/view"
date: 2026-12-22
draft: false
math: true
---

Segundo examen, 14 de diciembre de 2015.

## Problema 1

Considere dos partículas distinguibles que pueden estar en dos estados, como en
el problema anterior. ¿Cuáles son los posibles estados? Calcule la función de
partición del sistema. Demuestre que la función de partición del sistema es
igual a $Q_2=(Q_1)^2$, donde $Q_1$ es la función de partición de una partícula.
Generalice para el caso de $N$ partículas. Calcule la función si las partículas
son indistinguibles.

El "problema anterior" no aparece en el examen. En la solución, los dos estados
tienen energías $\varepsilon_1$ y $\varepsilon_2$.

{{< details "Solución" >}}

Los estados del sistema son cuatro. En cada par, el primer número es el estado
de la partícula A y el segundo el de la partícula B:

| Estado  | Energía                       |
| ------- | ----------------------------- |
| $(1,1)$ | $2\varepsilon_1$              |
| $(1,2)$ | $\varepsilon_1+\varepsilon_2$ |
| $(2,1)$ | $\varepsilon_1+\varepsilon_2$ |
| $(2,2)$ | $2\varepsilon_2$              |

La función de partición es

$$
Q_2=e^{-2\beta\varepsilon_1}+2e^{-\beta(\varepsilon_1+\varepsilon_2)}+e^{-2\beta\varepsilon_2}
=\left(e^{-\beta\varepsilon_1}+e^{-\beta\varepsilon_2}\right)^2=(Q_1)^2,
$$

con $Q_1=e^{-\beta\varepsilon_1}+e^{-\beta\varepsilon_2}$.

**$N$ partículas.** La energía es una suma de energías independientes y la suma
sobre los estados se separa en factores:

$$
Q_N=\sum_{i_1}\cdots\sum_{i_N}e^{-\beta(\varepsilon_{i_1}+\cdots+\varepsilon_{i_N})}
=\prod_{k=1}^N\sum_{i_k}e^{-\beta\varepsilon_{i_k}}=(Q_1)^N.
$$

**Partículas indistinguibles.** En la aproximación clásica se divide entre las
permutaciones:

$$Q_N\approx\frac{(Q_1)^N}{N!}.$$

Esta fórmula vale cuando hay muchos más estados que partículas. Con solo dos
estados no se cumple, y conviene contar directamente. Un estado queda definido
por el número $n$ de partículas en el estado 1:

$$Q_N=\sum_{n=0}^Ne^{-\beta\,[n\varepsilon_1+(N-n)\varepsilon_2]}\qquad\text{(bosones)}.$$

Para dos bosones son tres estados:
$Q_2=e^{-2\beta\varepsilon_1}+e^{-\beta(\varepsilon_1+\varepsilon_2)}+e^{-2\beta\varepsilon_2}$.
Para dos fermiones solo hay uno, con una partícula en cada estado:
$Q_2=e^{-\beta(\varepsilon_1+\varepsilon_2)}$.

{{< /details >}}

## Problema 2

Un átomo en un sólido tiene dos niveles de energía: el estado fundamental, de
energía 0, y un estado excitado, de energía $\Delta$.

1. Demuestre que la función de partición del átomo es
   $Q_{\text{átomo}}=1+e^{-\beta\Delta}$, con $\beta=1/(k_BT)$.
2. Demuestre que la capacidad calorífica es

   $$C=\frac{k_B\,\beta^2\Delta^2\,e^{-\beta\Delta}}{\left(1+e^{-\beta\Delta}\right)^2}.$$

{{< details "Solución" >}}

**1.** Se suma sobre los dos estados:
$Q_{\text{átomo}}=e^{-\beta\cdot0}+e^{-\beta\Delta}=1+e^{-\beta\Delta}$.

**2.** La energía media es

$$
U=-\frac{\partial\ln Q_{\text{átomo}}}{\partial\beta}
=\frac{\Delta\,e^{-\beta\Delta}}{1+e^{-\beta\Delta}}=\frac\Delta{e^{\beta\Delta}+1}.
$$

Como $d\beta/dT=-k_B\beta^2$,

$$
C=\frac{dU}{dT}=-k_B\beta^2\,\frac{\partial U}{\partial\beta}
=k_B\beta^2\,\frac{\Delta^2e^{\beta\Delta}}{\left(e^{\beta\Delta}+1\right)^2}.
$$

Al multiplicar numerador y denominador por $e^{-2\beta\Delta}$ queda

$$C=\frac{k_B\,\beta^2\Delta^2\,e^{-\beta\Delta}}{\left(1+e^{-\beta\Delta}\right)^2}.$$

Tiende a cero a baja y a alta temperatura y tiene un máximo en medio, conocido
como anomalía de Schottky.

{{< /details >}}

## Problema 3

Un gas monoatómico está formado por $N$ átomos como los del problema 2. Su
función de partición es $Q=Q_{\text{átomo}}\,Q_N$, con

$$
Q_N=\frac1{N!}\left[\frac V{\lambda^3}\right]^N,\qquad
\lambda=\frac h{\sqrt{2\pi mk_BT}}.
$$

Demuestre que la capacidad calorífica del gas es

$$C=N\left[\frac32k_B+\frac{k_B\,\beta^2\Delta^2\,e^{-\beta\Delta}}{\left(1+e^{-\beta\Delta}\right)^2}\right].$$

{{< details "Solución" >}}

Cada uno de los $N$ átomos aporta un factor interno, así que la función de
partición que lleva al resultado pedido es

$$Q=(Q_{\text{átomo}})^N\,Q_N.$$

El exponente $N$ falta en el enunciado.

El logaritmo separa la energía interna y la de traslación:

$$\ln Q=N\ln\left(1+e^{-\beta\Delta}\right)+N\ln\frac V{\lambda^3}-\ln N!.$$

Como $\lambda^{-3}\propto\beta^{-3/2}$,

$$
U=-\frac{\partial\ln Q}{\partial\beta}
=N\left[\frac\Delta{e^{\beta\Delta}+1}+\frac3{2\beta}\right].
$$

El segundo término es $\frac32Nk_BT$ y aporta $\frac32Nk_B$. La derivada del
primero es la del problema 2. La suma es

$$C=N\left[\frac32k_B+\frac{k_B\,\beta^2\Delta^2\,e^{-\beta\Delta}}{\left(1+e^{-\beta\Delta}\right)^2}\right].$$

{{< /details >}}

## Problema 4

Demuestre que la energía interna es $U=-\dfrac{\partial\ln Q}{\partial\beta}$.

{{< details "Solución" >}}

La energía interna es el promedio de la energía con las probabilidades
$P_r=e^{-\beta E_r}/Q$, donde $Q=\sum_re^{-\beta E_r}$:

$$U=\sum_rE_rP_r=\frac1Q\sum_rE_r\,e^{-\beta E_r}.$$

A volumen y número de partículas constantes, los niveles $E_r$ no dependen de
$\beta$, y

$$\frac{\partial Q}{\partial\beta}=-\sum_rE_r\,e^{-\beta E_r}.$$

Por lo tanto,

$$U=-\frac1Q\frac{\partial Q}{\partial\beta}=-\frac{\partial\ln Q}{\partial\beta}.$$

{{< /details >}}
