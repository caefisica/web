---
title: "Física Estadística: práctica calificada 1, 2019-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2019-I"
author: "robert-marino-espinoza-bernardo"
original: "https://drive.google.com/file/d/1NBml8NNFHkHdoXntNqr7FRMmZbQn9Z4H/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Un mol de un gas ideal es expandido adiabáticamente desde $(p_1,V_1)$ a $T_1$
hasta $(p_2,V_2)$ a $T_2$. Luego es comprimido isobáricamente hasta $(p_2,V_1)$
a $T_3$. Finalmente, cuando el gas absorbe calor, la presión se incrementa hasta
$p_1$ a volumen constante $V_1$. Muestre que la eficiencia del ciclo está dada
por

$$
\eta=1-\gamma\left\{\frac{\left(\frac{V_2}{V_1}-1\right)}{\left(\frac{p_1}{p_2}-1\right)}\right\}
$$

donde $\gamma=C_P/C_V$. La eficiencia se determina como la razón entre el
trabajo producido por el sistema y el calor entregado al mismo.

{{< details "Solución" >}}

{{< img src="ciclo.png" alt="Ciclo en el plano p V: expansión adiabática de (V1, p1) a (V2, p2), compresión isobárica hasta (V1, p2) y calentamiento a volumen constante hasta el estado inicial" >}}

El gas absorbe calor en el proceso a volumen constante y lo cede en el
isobárico. En el adiabático no hay calor:

$$
Q_{\text{abs}}=C_V(T_1-T_3),\qquad Q_{\text{ced}}=C_P(T_2-T_3)
$$

En un ciclo, $W=Q_{\text{abs}}-Q_{\text{ced}}$. La eficiencia es

$$
\eta=1-\frac{Q_{\text{ced}}}{Q_{\text{abs}}}=1-\gamma\,\frac{T_2-T_3}{T_1-T_3}=1-\gamma\,\frac{\dfrac{T_2}{T_3}-1}{\dfrac{T_1}{T_3}-1}
$$

La ecuación del gas ideal da los cocientes de temperaturas. A presión $p_2$
constante, $T_2/T_3=V_2/V_1$. A volumen $V_1$ constante, $T_1/T_3=p_1/p_2$. Por
tanto,

$$
\eta=1-\gamma\,\frac{\dfrac{V_2}{V_1}-1}{\dfrac{p_1}{p_2}-1}
$$

{{< /details >}}

## Problema 2

Muestre que el calor específico a presión constante puede expresarse como

$$
c_p=\frac{TV\alpha^2}{\kappa_T-\kappa_S}
$$

donde el coeficiente de expansión térmica $\alpha$, la compresibilidad
isotérmica $\kappa_T$ y la compresibilidad adiabática $\kappa_S$ están dados por

$$
\alpha=\frac1V\left(\frac{\partial V}{\partial T}\right)_P,\qquad\kappa_T=-\frac1V\left(\frac{\partial V}{\partial P}\right)_T,\qquad\kappa_S=-\frac1V\left(\frac{\partial V}{\partial P}\right)_S
$$

respectivamente.

{{< details "Solución" >}}

Se toma $V$ como función de $T$ y $P$, y se deriva respecto de $P$ a entropía
constante:

$$
\left(\frac{\partial V}{\partial P}\right)_S=\left(\frac{\partial V}{\partial P}\right)_T+\left(\frac{\partial V}{\partial T}\right)_P\left(\frac{\partial T}{\partial P}\right)_S
$$

Con las definiciones,

$$
\;-V\kappa_S=-V\kappa_T+V\alpha\left(\frac{\partial T}{\partial P}\right)_S
$$

La última derivada se obtiene con la regla cíclica entre $T$, $P$ y $S$:

$$
\left(\frac{\partial T}{\partial P}\right)_S=-\frac{(\partial S/\partial P)_T}{(\partial S/\partial T)_P}
$$

La relación de Maxwell que sale de $dG=-S\,dT+V\,dP$ es $(\partial S/\partial
P)_T=-(\partial V/\partial T)_P=-V\alpha$. El denominador es $c_p/T$. Entonces

$$
\left(\frac{\partial T}{\partial P}\right)_S=\frac{TV\alpha}{c_p}
$$

Al reemplazar,

$$
\kappa_T-\kappa_S=\frac{TV\alpha^2}{c_p}\quad\Longrightarrow\quad c_p=\frac{TV\alpha^2}{\kappa_T-\kappa_S}
$$

Aquí $c_p$ es la capacidad calorífica de la cantidad de sustancia que ocupa el
volumen $V$.

{{< /details >}}

## Problema 3

El ciclo de Otto consta de un proceso $1\to2$ de compresión y $3\to4$ de
expansión adiabática, y dos procesos $2\to3$ y $4\to1$ isócoros. Considere que
el sistema es un gas ideal con $\gamma=c_p/c_v$.

{{< img src="otto.png" alt="Ciclo de Otto en el plano P V: compresión adiabática de 1 a 2, calentamiento a volumen constante de 2 a 3, expansión adiabática de 3 a 4 y enfriamiento a volumen constante de 4 a 1" >}}

- (a) Determine la eficiencia de este ciclo para $\gamma=1{,}4$ y razón de
  compresión $r=V_i/V_f=10$.
- (b) Calcule el trabajo desarrollado sobre el gas en el proceso de compresión
  $1\to2$, asumiendo que $V_i=2\ \text{L}$ y $p_i=1\ \text{atm}$.

{{< details "Solución" >}}

**(a) Eficiencia.** El gas absorbe calor en $2\to3$ y lo cede en $4\to1$:

$$
\eta=1-\frac{T_4-T_1}{T_3-T_2}
$$

En los procesos adiabáticos $TV^{\gamma-1}$ es constante, así que
$T_2=T_1r^{\gamma-1}$ y $T_3=T_4r^{\gamma-1}$. Entonces

$$
\eta=1-\frac{1}{r^{\gamma-1}}=1-10^{-0{,}4}\approx0{,}60
$$

**(b) Trabajo de compresión.** Con $pV^\gamma=p_iV_i^\gamma$, el trabajo sobre
el gas es

$$
W=-\int_{V_i}^{V_f}p\,dV=\frac{p_iV_i}{\gamma-1}\left(r^{\gamma-1}-1\right)
$$

$$
W=\frac{(1{,}013\times10^5)(2\times10^{-3})}{0{,}4}\left(10^{0{,}4}-1\right)\ \text{J}\approx7{,}7\times10^2\ \text{J}
$$

En otras unidades, $W\approx7{,}6\ \text{atm}\cdot\text{L}$.

{{< /details >}}

## Problema 4

Considere $n$ moles de un gas ideal monoatómico puesto en un cilindro vertical.
La tapa del cilindro está cerrada por un pistón de masa $M$ y sección
transversal $A$. Inicialmente el pistón se encuentra fijo, el gas ocupa un
volumen $V_0$ y está a una temperatura $T_0$. Luego, el pistón es liberado y
después de algunas oscilaciones se detiene. Adicionalmente, el sistema está
térmicamente aislado y la presión fuera del cilindro es $P_a$. Despreciando la
fricción y la capacidad calorífica del pistón y cilindro, encuentre la
temperatura y el volumen del gas en el equilibrio.

{{< details "Solución" >}}

**Presión final.** Con el pistón en reposo, el gas sostiene su peso y la fuerza
del aire exterior:

$$
P=P_a+\frac{Mg}{A}
$$

**Energía.** El proceso no es cuasiestático, y $pV^\gamma$ no es constante. Se
usa la primera ley. El sistema está aislado, así que la energía interna sólo
cambia por el trabajo de la atmósfera y del peso del pistón. Si el volumen pasa
de $V_0$ a $V$, ese trabajo es

$$
W=P_a(V_0-V)+Mg\,\frac{V_0-V}{A}=P(V_0-V)
$$

El pistón empieza y termina en reposo. Con $U=\frac32nRT$,

$$
\frac32nR(T-T_0)=P(V_0-V)
$$

**Estado final.** En el equilibrio $PV=nRT$. Al reemplazar,

$$
\frac52nRT=\frac32nRT_0+PV_0
$$

$$
T=\frac35T_0+\frac{2}{5}\,\frac{V_0}{nR}\left(P_a+\frac{Mg}{A}\right)
$$

$$
V=\frac{nRT}{P}=\frac25V_0+\frac35\,\frac{nRT_0}{P_a+Mg/A}
$$

**Comprobación.** Si la presión inicial ya era $P$, se cumple $PV_0=nRT_0$, y
las fórmulas dan $T=T_0$ y $V=V_0$.

{{< /details >}}
