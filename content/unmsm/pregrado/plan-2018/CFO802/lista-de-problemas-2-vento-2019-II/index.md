---
title: "Física del Estado Sólido I: lista de problemas 2, 2019-II (Vento)"
layout: "exam"
exam: "Lista de problemas 2 (Vento)"
semester: "2019-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Los electrones en un metal obedecen la función de distribución de Fermi-Dirac

$$
f(\varepsilon) = \frac{1}{e^{(\varepsilon-\mu)/k_BT}+1}. \qquad (1)
$$

Encuentre la función de distribución de Fermi-Dirac $f^0(\varepsilon)$ en $T =
0$ tomando explícitamente el límite $T\to0$ de $f(\varepsilon)$. Note que
$\mu(T = 0)\equiv\varepsilon_F$.

{{< details "Solución" >}}

El inciso (ii) está vacío en el documento original.

El límite depende del signo de $\varepsilon-\mu$, que tiende a
$\varepsilon-\varepsilon_F$:

- Si $\varepsilon\lt\varepsilon_F$, el exponente tiende a $-\infty$, la
  exponencial a 0 y $f\to1$.
- Si $\varepsilon\gt\varepsilon_F$, el exponente tiende a $+\infty$ y $f\to0$.

El resultado es un escalón:

$$
f^0(\varepsilon) = \begin{cases}1, & \varepsilon\lt\varepsilon_F,\\ 0, & \varepsilon\gt\varepsilon_F.\end{cases}
$$

Todos los estados por debajo de $\varepsilon_F$ están ocupados y los demás,
vacíos. A cualquier temperatura $T\gt0$, $f(\mu) = 1/2$.

{{< /details >}}

## Problema 2

A una temperatura $T$, la energía cinética promedio de un electrón en un metal
está dada, hasta segundo orden en $T$, por

$$
\langle u\rangle\equiv\frac UN = \frac1n\int_{-\infty}^\infty\varepsilon g(\varepsilon)f(\varepsilon)\,d\varepsilon\approx\frac35\varepsilon_F+\frac{\pi^2}{6n}(k_BT)^2g(\varepsilon_F). \qquad (2)
$$

- (a) Calcule, hasta segundo orden en $T$, el promedio del cuadrado de la
  energía cinética de un electrón en el metal,

  $$
  \langle u^2\rangle = \frac1n\int_{-\infty}^\infty\varepsilon^2g(\varepsilon)f(\varepsilon)\,d\varepsilon. \qquad (3)
  $$

- (b) Encuentre la desviación estándar de la energía cinética de un electrón.
- (c) Haciendo uso de la relación de indeterminación energía-tiempo, calcule el
  tiempo promedio $\Delta t$ que un electrón permanece de manera persistente en
  un solo nivel de un electrón.
- (d) Estime numéricamente $\Delta t$ para el Au a temperatura cero. La densidad
  de electrones en el Au es $5{,}9\times10^{28}\ \text{m}^{-3}$. Compare el
  valor estimado de $\Delta t$ con el valor típico del tiempo de relajación
  $\tau$.
- (e) Comente sobre el valor estimado del tiempo de relajación $\tau$ a través
  de $\Delta t$.

{{< details "Solución" >}}

El documento original repite en (3) el resultado de (2),
$\frac35\varepsilon_F+\ldots$, que no tiene unidades de energía al cuadrado. El
valor correcto se calcula en (a).

**(a)** La expansión de Sommerfeld para una función $H(\varepsilon)$ es

$$
\int_{-\infty}^\infty Hf\,d\varepsilon\simeq\int_{-\infty}^{\varepsilon_F}H\,d\varepsilon+(\mu-\varepsilon_F)H(\varepsilon_F)+\frac{\pi^2}{6}(k_BT)^2H'(\varepsilon_F).
$$

Con $H = g$, la condición de que $n$ no cambie da

$$
\mu-\varepsilon_F = -\frac{\pi^2}{6}(k_BT)^2\,\frac{g'(\varepsilon_F)}{g(\varepsilon_F)}.
$$

Con $H = \varepsilon^2g$ se tiene $H' = 2\varepsilon g+\varepsilon^2g'$. El
término con $g'$ se cancela con el de $\mu-\varepsilon_F$, y queda

$$
\langle u^2\rangle\simeq\frac1n\int_0^{\varepsilon_F}\varepsilon^2g\,d\varepsilon+\frac{\pi^2}{3n}(k_BT)^2\,\varepsilon_F\,g(\varepsilon_F).
$$

Para electrones libres, $g(\varepsilon) =
\frac{3n}{2\varepsilon_F}\sqrt{\varepsilon/\varepsilon_F}$. La integral es
$\frac32\cdot\frac27\,n\varepsilon_F^2$, y

$$
\langle u^2\rangle\simeq\frac37\varepsilon_F^2+\frac{\pi^2}{2}(k_BT)^2.
$$

**(b)** Con el mismo $g(\varepsilon_F)$, la ecuación (2) es $\langle u\rangle =
\frac35\varepsilon_F+\frac{\pi^2}{4}(k_BT)^2/\varepsilon_F$. Hasta segundo orden
en $T$,

$$
(\Delta u)^2 = \langle u^2\rangle-\langle u\rangle^2 = \left(\frac37-\frac{9}{25}\right)\varepsilon_F^2+\left(\frac{\pi^2}{2}-\frac{3\pi^2}{10}\right)(k_BT)^2,
$$

$$
\Delta u = \sqrt{\frac{12}{175}\varepsilon_F^2+\frac{\pi^2}{5}(k_BT)^2}.
$$

A temperatura cero, $\Delta u = 0{,}262\,\varepsilon_F$. El término térmico casi
no la cambia, porque $k_BT\ll\varepsilon_F$.

**(c)** De $\Delta u\,\Delta t\sim\hbar/2$,

$$
\Delta t\sim\frac{\hbar}{2\Delta u} = \frac{\hbar}{2(0{,}262)\varepsilon_F} = 1{,}91\,\frac{\hbar}{\varepsilon_F}.
$$

**(d)** Para el oro,

$$
k_F = (3\pi^2n)^{1/3} = 1{,}20\times10^{10}\ \text{m}^{-1}, \qquad \varepsilon_F = \frac{\hbar^2k_F^2}{2m} = 5{,}53\ \text{eV}.
$$

Entonces $\Delta u = 1{,}45\ \text{eV}$ y

$$
\Delta t\sim\frac{6{,}58\times10^{-16}\ \text{eV·s}}{2(1{,}45\ \text{eV})} = 2{,}3\times10^{-16}\ \text{s}.
$$

El tiempo de relajación del oro a 273 K es de unos $2{,}7\times10^{-14}\
\text{s}$, unas 120 veces mayor.

**(e)** El valor de $\Delta t$ no es una buena estimación de $\tau$. La
dispersión $\Delta u$ es la de todo el gas de electrones, no la incertidumbre de
la energía de un electrón en su nivel. Un nivel de un electrón libre es un
estado estacionario y, sin choques, duraría para siempre.

La relación se puede usar al revés. Un nivel que dura $\tau$ tiene un ancho del
orden de $\hbar/\tau = 0{,}024\ \text{eV}$. Es mucho menor que $\varepsilon_F$,
así que tiene sentido hablar de electrones con energía definida cerca del nivel
de Fermi.

{{< /details >}}

## Problema 3

Cuando se aplica presión hidrostática a un metal, su energía de Fermi aumenta
porque aumenta la densidad de electrones.

- (a) Derive una expresión para el cambio en la energía de Fermi dentro del
  modelo de electrones libres.
- (b) Calcule la presión que se requiere para cambiar la energía de Fermi por un
  factor de $1{,}000001$ para el Cu. La densidad de electrones en el Cu es
  $8{,}47\times10^{28}\ \text{m}^{-3}$.
- (c) Evalúe el cambio en la densidad de estados en la superficie de Fermi para
  el Cu cuando su energía de Fermi cambia por un factor de $1{,}000001$.

{{< details "Solución" >}}

**(a)** La energía de Fermi es proporcional a $n^{2/3}$, y con $N$ fijo $dn/n =
-dV/V$:

$$
\frac{d\varepsilon_F}{\varepsilon_F} = \frac23\,\frac{dn}{n} = -\frac23\,\frac{dV}{V}.
$$

El módulo de compresibilidad $B = -V\,dP/dV$ relaciona el volumen con la
presión, $-dV/V = dP/B$. En el gas de electrones libres $B =
\frac23n\varepsilon_F$, como se ve en el
[problema 6 de la práctica dirigida 2](../practica-dirigida-2-landauro-2022-ii/#problema-6).
Resulta

$$
d\varepsilon_F = \frac{2\varepsilon_F}{3B}\,dP = \frac{dP}{n}.
$$

**(b)** Para el cobre,

$$
k_F = 1{,}36\times10^{10}\ \text{m}^{-1}, \qquad \varepsilon_F = 7{,}03\ \text{eV} = 1{,}13\times10^{-18}\ \text{J}.
$$

La presión adicional es

$$
\Delta P = n\,\Delta\varepsilon_F = (8{,}47\times10^{28})(1{,}13\times10^{-18})(10^{-6}) = 9{,}5\times10^4\ \text{Pa},
$$

casi una atmósfera. El cobre real es más rígido que su gas de electrones: su
módulo es de unos $1{,}4\times10^{11}\ \text{Pa}$, frente a
$6{,}4\times10^{10}\ \text{Pa}$ del modelo. Con el valor medido se necesitan
$\frac32B\times10^{-6} = 2{,}1\times10^5\ \text{Pa}$, unas dos atmósferas.

**(c)** La densidad de estados por unidad de volumen es proporcional a
$\sqrt{\varepsilon_F}$, así que

$$
\frac{\Delta g}{g} = \frac12\,\frac{\Delta\varepsilon_F}{\varepsilon_F} = 5\times10^{-7}.
$$

Para el cobre,

$$
g(\varepsilon_F) = \frac{3n}{2\varepsilon_F} = 1{,}81\times10^{28}\ \text{eV}^{-1}\,\text{m}^{-3}, \qquad \Delta g = 9{,}0\times10^{21}\ \text{eV}^{-1}\,\text{m}^{-3}.
$$

La densidad de estados del cristal completo, $3N/(2\varepsilon_F)$, disminuye en
una parte por millón, porque el número de electrones no cambia.

{{< /details >}}
