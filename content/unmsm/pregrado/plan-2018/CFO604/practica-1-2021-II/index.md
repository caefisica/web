---
title: "Termodinámica: práctica calificada 1 2021-II"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2021-II"
author: "jesus-felix-sanchez-ortiz"
original: "https://drive.google.com/file/d/1K8p_gAuT4encMuyIqrDJwywzy8DZyUsJ/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

En base a la ecuación térmica de estado de un gas ideal (ecuación de
Clapeyron-Mendeleiev) se pide obtener las ecuaciones matemáticas (hacer las
gráficas de las isotermas, isóbaras e isócoras y analizar los resultados) en
cada uno de los siguientes tres casos:

a) Para un proceso isotérmico.

b) Para un proceso isobárico.

c) Para un proceso isócoro.

{{< details "Solución" >}}

La ecuación de estado para $\nu$ moles es

$$
pV = \nu R T.
$$

En cada proceso una de las tres variables queda fija y la ecuación relaciona las
otras dos.

**a)** Con $T$ constante el producto $pV$ no cambia:

$$
p = \frac{\nu R T}{V}, \qquad p_1 V_1 = p_2 V_2.
$$

Es la ley de Boyle-Mariotte. Las isotermas son hipérbolas en el plano $(V, p)$.
A mayor temperatura, la hipérbola queda más lejos del origen.

**b)** Con $p$ constante el volumen es proporcional a la temperatura:

$$
V = \frac{\nu R}{p}\, T, \qquad \frac{V_1}{T_1} = \frac{V_2}{T_2}.
$$

Es la ley de Gay-Lussac. Las isóbaras son rectas que pasan por el origen del
plano $(T, V)$. Su pendiente $\nu R/p$ es menor cuando la presión es mayor.

**c)** Con $V$ constante la presión es proporcional a la temperatura:

$$
p = \frac{\nu R}{V}\, T, \qquad \frac{p_1}{T_1} = \frac{p_2}{T_2}.
$$

Es la ley de Charles. Las isócoras son rectas que pasan por el origen del plano
$(T, p)$. Su pendiente $\nu R/V$ es menor cuando el volumen es mayor.

{{< svg src="gas-ideal.typ" alt="Isotermas en el plano V-p, isóbaras en el plano T-V e isócoras en el plano T-p de un gas ideal, con tres curvas en cada gráfica." >}}

En las gráficas $T_1 < T_2 < T_3$, $p_1 > p_2 > p_3$ y $V_1 > V_2 > V_3$. Cerca
de $T = 0$ las rectas dejan de describir un gas real, porque todo gas se
condensa antes de llegar ahí.

{{< /details >}}

## Problema 2

Calcule el trabajo calorífico total $W$ de expansión volumétrica de un sistema
físico en el modelo del gas ideal para los siguientes tres casos:

a) Para un proceso isotérmico.

b) Para un proceso isobárico.

c) Para un proceso isócoro.

{{< details "Solución" >}}

El trabajo que hace el gas al pasar del volumen $V_1$ al $V_2$ en un proceso
cuasiestático es

$$
W = \int_{V_1}^{V_2} p\, dV.
$$

**a)** Con $T$ constante, $p = \nu R T/V$:

$$
W = \nu R T \int_{V_1}^{V_2} \frac{dV}{V}
= \nu R T \ln\frac{V_2}{V_1} = \nu R T \ln\frac{p_1}{p_2}.
$$

La energía interna del gas ideal depende solo de $T$, así que $\Delta U = 0$ y
todo el calor recibido se convierte en trabajo: $Q = W$.

**b)** Con $p$ constante:

$$
W = p\,(V_2 - V_1) = \nu R\,(T_2 - T_1).
$$

**c)** Con $V$ constante, $dV = 0$ y por lo tanto

$$
W = 0.
$$

Todo el calor cambia la energía interna: $Q = \Delta U$.

{{< /details >}}

## Problema 3

En base a la primera ley de la termodinámica para un sistema termodinámico
simple y cerrado en general se pide deducir las siguientes fórmulas:

a) La fórmula general de la capacidad calorífica a volumen constante $C_V$.

b) La fórmula general para la capacidad calorífica a presión constante $C_p$.

{{< details "Solución" >}}

La primera ley para un sistema simple y cerrado es

$$
\delta Q = dU + p\, dV.
$$

Tomamos $U = U(T, V)$ y reemplazamos su diferencial:

$$
\delta Q = \left(\frac{\partial U}{\partial T}\right)_V dT + \left[\left(\frac{\partial U}{\partial V}\right)_T + p\right] dV.
$$

**a)** A volumen constante $dV = 0$, y entonces

$$
C_V = \left(\frac{\delta Q}{dT}\right)_V
= \left(\frac{\partial U}{\partial T}\right)_V.
$$

**b)** A presión constante $dV = (\partial V/\partial T)_p\, dT$, y entonces

$$
C_p = \left(\frac{\delta Q}{dT}\right)_p
= C_V + \left[\left(\frac{\partial U}{\partial V}\right)_T + p\right]
\left(\frac{\partial V}{\partial T}\right)_p.
$$

Otra forma de escribirla usa la entalpía $H = U + pV$. Como $\delta Q = dH - V\,
dp$, a presión constante queda

$$
C_p = \left(\frac{\partial H}{\partial T}\right)_p.
$$

Para el gas ideal $(\partial U/\partial V)_T = 0$ y $(\partial V/\partial T)_p =
\nu R/p$. La fórmula general se reduce a la relación de Mayer, $C_p - C_V = \nu
R$.

{{< /details >}}

## Problema 4

En base a la ecuación fundamental de la termodinámica para un sistema simple y
cerrado en el modelo del gas ideal se pide obtener analíticamente la expresión
matemática de la función de estado entropía $S = S(T, V)$.

{{< details "Solución" >}}

La ecuación fundamental para un sistema simple y cerrado es

$$
T\, dS = dU + p\, dV.
$$

Para el gas ideal $dU = C_V\, dT$ y $p = \nu R T/V$. Al dividir entre $T$:

$$
dS = C_V \frac{dT}{T} + \nu R \frac{dV}{V}.
$$

Integramos desde un estado de referencia $(T_0, V_0)$ y suponemos que $C_V$ es
constante:

$$
S(T, V) = S(T_0, V_0) + C_V \ln\frac{T}{T_0} + \nu R \ln\frac{V}{V_0}.
$$

La entropía aumenta con la temperatura y con el volumen. Si $C_V$ depende de la
temperatura, el segundo término es $\int_{T_0}^{T} C_V(T')\, dT'/T'$.

{{< /details >}}

## Problema 5

Con ayuda de la ecuación fundamental de la termodinámica, para un sistema físico
simple y cerrado, se pide deducir la siguiente función característica o
potencial termodinámico: energía libre de Helmholtz $F = F(V, T)$.

{{< details "Solución" >}}

La ecuación fundamental da la energía interna en sus variables naturales $S$ y
$V$:

$$
dU = T\, dS - p\, dV.
$$

Para cambiar la variable $S$ por $T$ usamos $T\, dS = d(TS) - S\, dT$:

$$
d(U - TS) = -S\, dT - p\, dV.
$$

La función que aparece a la izquierda es la energía libre de Helmholtz:

$$
F(V, T) = U - TS, \qquad dF = -S\, dT - p\, dV.
$$

Como $dF$ es una diferencial exacta en $T$ y $V$, sus derivadas dan la entropía
y la presión:

$$
S = -\left(\frac{\partial F}{\partial T}\right)_V, \qquad
p = -\left(\frac{\partial F}{\partial V}\right)_T.
$$

A temperatura constante $-dF = p\, dV$: la disminución de $F$ es el trabajo
máximo que el sistema puede entregar.

{{< /details >}}

## Problema 6

Usando las propiedades energéticas de la energía libre de Helmholtz se pide
deducir la relación termodinámica correspondiente de Maxwell.

{{< details "Solución" >}}

Del problema anterior,

$$
S = -\left(\frac{\partial F}{\partial T}\right)_V, \qquad
p = -\left(\frac{\partial F}{\partial V}\right)_T.
$$

Derivamos la primera respecto a $V$ y la segunda respecto a $T$:

$$
\left(\frac{\partial S}{\partial V}\right)_T
= -\frac{\partial^2 F}{\partial V\, \partial T}, \qquad
\left(\frac{\partial p}{\partial T}\right)_V
= -\frac{\partial^2 F}{\partial T\, \partial V}.
$$

$F$ es función de estado, así que el orden de las derivadas no importa y

$$
\left(\frac{\partial S}{\partial V}\right)_T
= \left(\frac{\partial p}{\partial T}\right)_V.
$$

La relación permite conocer cómo cambia la entropía con el volumen a partir de
la ecuación térmica de estado. Para el gas ideal ambos lados valen $\nu R/V$, lo
que coincide con el problema 4.

{{< /details >}}

## Problema 7

Deducir las expresiones matemáticas de las condiciones de equilibrio
termodinámico para la interfase líquido-vapor en el modelo de la interacción
calórica de un subsistema abierto agua en fase líquida con un subsistema abierto
vapor de agua y que en conjunto ambos subsistemas forman parte de un sistema
termodinámico total aislado y monocomponente de la sustancia agua.

{{< details "Solución" >}}

Usamos el índice 1 para el líquido y el 2 para el vapor. Cada fase es un sistema
abierto, y su ecuación fundamental es

$$
dS_i = \frac{1}{T_i}\, dU_i + \frac{p_i}{T_i}\, dV_i - \frac{\mu_i}{T_i}\, dN_i,
\qquad i = 1, 2.
$$

El sistema total está aislado, así que $U$, $V$ y $N$ totales son constantes:

$$
dU_2 = -dU_1, \qquad dV_2 = -dV_1, \qquad dN_2 = -dN_1.
$$

La entropía total es $S = S_1 + S_2$ y su cambio es

$$
dS = \left(\frac{1}{T_1} - \frac{1}{T_2}\right) dU_1 + \left(\frac{p_1}{T_1} - \frac{p_2}{T_2}\right) dV_1 - \left(\frac{\mu_1}{T_1} - \frac{\mu_2}{T_2}\right) dN_1.
$$

En el equilibrio la entropía de un sistema aislado es máxima y $dS = 0$. Los
cambios $dU_1$, $dV_1$ y $dN_1$ son independientes, de modo que cada paréntesis
debe anularse:

$$
T_1 = T_2, \qquad p_1 = p_2, \qquad \mu_1 = \mu_2.
$$

Son las condiciones de equilibrio térmico, mecánico y químico (o de fases). Las
dos primeras permiten escribir la tercera como

$$
\mu_1(T, p) = \mu_2(T, p),
$$

que es la ecuación de la curva de coexistencia $p = p(T)$ del agua y su vapor.

Fuera del equilibrio $dS > 0$. Si solo difieren las temperaturas, con $T_1 <
T_2$, entonces $dU_1 > 0$: la energía pasa de la fase caliente a la fría. Si
solo difieren los potenciales químicos, con $\mu_1 > \mu_2$, entonces $dN_1 <
0$: el agua pasa de la fase de mayor potencial químico a la de menor, es decir,
se evapora.

{{< /details >}}
