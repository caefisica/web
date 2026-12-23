---
title: "Física Molecular: práctica 4, 2021-I"
layout: "exam"
exam: "Práctica 4"
semester: "2021-I"
author: "garin-fedor-janampa-ananos"
original: "https://drive.google.com/file/d/1_P6PvI9vD0AxcemzKMO5jx2hyCdrex9R/view"
date: 2026-12-22
draft: false
math: true
---

Práctica calificada sobre calor y termodinámica.

## Problema 1

(3 puntos) A un cilindro, conteniendo aire a una presión de $3{,}00\times
10^6\ \text{Pa}$, se transfiere calor $Q$. Cuando el volumen del cilindro se
mantiene fijo mientras se agrega calor $Q$, su temperatura aumenta en
$170\ \text{K}$. ¿Cuál sería la variación de la temperatura del aire si, al
transferir calor $Q$, se permite que el volumen del cilindro aumente mientras la
presión se mantiene constante? Considérese el aire como un gas ideal cuyo $C_V =
22{,}0\ \text{J/(mol·K)}$. Datos: $Q = 638\ \text{J}$, $R =
8{,}31\ \text{J/(mol·K)}$.

{{< details "Solución" >}}

El mismo calor entra en los dos procesos:

$$
Q = nC_V\Delta T_V = nC_P\Delta T_P, \qquad C_P = C_V + R = 30{,}31\ \text{J/(mol·K)}
$$

$$
\Delta T_P = \frac{C_V}{C_P}\Delta T_V = \frac{22{,}0}{30{,}31}(170) = 123\ \text{K}
$$

No hace falta el valor de $Q$. Con él se obtiene además $n =
0{,}171\ \text{mol}$.

{{< /details >}}

## Problema 2

(3 puntos) Cuando una cantidad de gas ideal monoatómico se expande a una presión
constante de $4{,}00\times 10^4\ \text{Pa}$, el volumen del gas aumenta de dos a
ocho litros. Calcule la cantidad de energía térmica que ha sido inyectada al gas
para este proceso termodinámico.

{{< details "Solución" >}}

Para un gas monoatómico, $C_P = \tfrac{5}{2}R$. A presión constante $nR\Delta
T = p\Delta V$, de modo que

$$
Q = \tfrac{5}{2}p\Delta V = \tfrac{5}{2}(4{,}00\times 10^4)(6{,}00\times 10^{-3}) = 600\ \text{J}
$$

De ese calor, $240\ \text{J}$ salen como trabajo y $360\ \text{J}$ aumentan la
energía interna.

{{< /details >}}

## Problema 3

(4 puntos) Un cilindro contiene $5{,}00\ \text{g}$ de un gas monoatómico ($M =
40{,}0\ \text{g/mol}$, $\gamma = 5/3$) con comportamiento ideal a una presión
inicial de $1{,}00\ \text{atm}$, en un volumen de $2{,}50\ \text{L}$. Considere
$R = 8{,}31\ \text{J/(mol·K)}$. Se permite que el gas se expanda al doble de su
volumen inicial. Calcule la temperatura y la presión del gas al final del
proceso, si la expansión es adiabática.

{{< details "Solución" >}}

Hay $n = 5{,}00/40{,}0 = 0{,}125\ \text{mol}$. La temperatura inicial es

$$
T_0 = \frac{p_0V_0}{nR} = \frac{(1{,}013\times 10^5)(2{,}50\times 10^{-3})}{(0{,}125)(8{,}31)} = 244\ \text{K}
$$

En la expansión adiabática $TV^{\gamma - 1}$ y $pV^\gamma$ son constantes:

$$
T = T_0\left(\tfrac{1}{2}\right)^{2/3} = 154\ \text{K}, \qquad p = p_0\left(\tfrac{1}{2}\right)^{5/3} = 0{,}315\ \text{atm}
$$

{{< /details >}}

## Problema 4

(3 puntos) En la figura se muestra un proceso isotérmico de $0{,}693$ moles de
un gas ideal, a una temperatura de $24{,}0\ \text{°C}$. Marque las afirmaciones
correctas.

{{< svg src="isoterma.typ" alt="Diagrama de presión contra volumen: una curva que baja de V = 0,01 m³ a V = 0,02 m³" >}}

**Nota:** la práctica no incluye las afirmaciones. La solución calcula las
cantidades del proceso.

{{< details "Solución" >}}

La temperatura es $T = 297{,}15\ \text{K}$ y $nRT = 1711\ \text{J}$.

- Presión inicial: $p_1 = nRT/V_1 = 1{,}71\times 10^5\ \text{Pa}$.
- Presión final: $p_2 = nRT/V_2 = 8{,}56\times 10^4\ \text{Pa}$.
- Cambio de energía interna: $\Delta U = 0$, porque la temperatura no cambia.
- Trabajo del gas y calor que recibe: $W = Q = nRT\ln 2 = 1{,}19\times
  10^3\ \text{J}$.

{{< /details >}}

## Problema 5

(3 puntos) Dos barras, una de aluminio y otra de acero, están unidas extremo con
extremo. Las longitudes de la barra de aluminio y acero son $42{,}0\ \text{cm}$
y $58{,}0\ \text{cm}$ respectivamente. Cada barra tiene un área de sección
transversal de $50{,}0\ \text{cm}^2$. El extremo libre de la barra de aluminio
está en contacto con una fuente caliente a $100\ \text{°C}$ y el otro extremo de
la barra de acero está en contacto con una fuente fría a $0{,}00\ \text{°C}$.
Los lados de las barras están aislados, por lo que se excluye pérdida de calor
hacia el exterior. Calcule la masa de hielo que se podría fundir en $12{,}0$
minutos por el calor conducido por la barra compuesta. Considere
$k_{\text{Al}} = 205\ \text{W/(m·K)}$, $k_{\text{acero}} =
50{,}2\ \text{W/(m·K)}$, $L_f = 3{,}33\times 10^5\ \text{J/kg}$.

{{< details "Solución" >}}

Las barras están en serie y sus resistencias térmicas se suman:

$$
R = \frac{0{,}420}{(205)(5{,}00\times 10^{-3})} + \frac{0{,}580}{(50{,}2)(5{,}00\times 10^{-3})} = 2{,}72\ \text{K/W}
$$

La potencia conducida es $P = 100/2{,}72 = 36{,}8\ \text{W}$. En $720\ \text{s}$
pasan $Q = 2{,}65\times 10^4\ \text{J}$:

$$
m = \frac{Q}{L_f} = \frac{2{,}65\times 10^4}{3{,}33\times 10^5} = 0{,}0795\ \text{kg}
$$

Se funden unos $79{,}5\ \text{g}$ de hielo.

{{< /details >}}

## Problema 6

(4 puntos) Se sueldan tres varillas 1, 2 y 3 para formar una Y (ver figura). El
área de sección transversal de cada varilla es de $2{,}00\ \text{cm}^2$. El
extremo libre de 1 se mantiene a $100\ \text{°C}$ y los extremos de 2 y 3 a
$0\ \text{°C}$. Suponiendo que no existe pérdida por los costados de las
varillas, cuyas longitudes guardan la siguiente relación $(4/3)L_2 = L_1$ y
$(5/3)L_3 = L_1$, determine la suma de los flujos de calor por las varillas 3
y 2. Considere que $k_2 = (4/3)k_1$ y $k_3 = (5/3)k_1$, siendo $k_1/L_1 =
1000\ \text{J/(kg·K·m)}$.

{{< svg src="varillas.typ" alt="Tres varillas soldadas en un punto: la 1 a la izquierda, la 2 hacia arriba a la derecha y la 3 hacia abajo a la derecha" >}}

**Nota:** la unidad de $k_1/L_1$ debe ser $\text{W/(m}^2\text{·K)}$.

{{< details "Solución" >}}

Las conductancias por unidad de área son

$$
\frac{k_2}{L_2} = \frac{16}{9}\,\frac{k_1}{L_1}, \qquad \frac{k_3}{L_3} = \frac{25}{9}\,\frac{k_1}{L_1}
$$

En la unión, a temperatura $T$, el flujo que llega por 1 es igual a la suma de
los que salen por 2 y 3:

$$
100 - T = \left(\frac{16}{9} + \frac{25}{9}\right)T, \qquad T = \frac{900}{50} = 18\ \text{°C}
$$

La suma de los flujos es el flujo por la varilla 1:

$$
\Phi_2 + \Phi_3 = \frac{k_1}{L_1}A(100 - 18) = (1000)(2{,}00\times 10^{-4})(82) = 16{,}4\ \text{W}
$$

{{< /details >}}
