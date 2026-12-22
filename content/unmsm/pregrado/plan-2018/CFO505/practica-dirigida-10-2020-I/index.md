---
title: "Física Moderna I: práctica dirigida 10, 2020-I"
layout: "exam"
exam: "Práctica dirigida 10"
semester: "2020-I"
original: "https://drive.google.com/file/d/1cE5SPjqnVpSqGaOT5N0kSICgIgM1biY3/view"
date: 2026-12-22
draft: false
math: true
---

Ecuación de Schrödinger y el hamiltoniano. Práctica del 18 de septiembre
de 2020. El número entre paréntesis es el que lleva cada problema en el _Curso
de física moderna_ de Virgilio Acosta.

## Problema 1

**(14-1)** Una función de onda, $\psi(x)=A_n\operatorname{sen}(2n\pi x/L)$, es
definida solamente dentro de la región $0\le x\le L$. Use la condición de
normalización para evaluar la constante $A_n$.

{{< details "Solución" >}}

La probabilidad total debe ser 1:

$$
A_n^2\int_0^L\operatorname{sen}^2\frac{2n\pi x}{L}\,dx = A_n^2\,\frac L2 = 1 \quad\Rightarrow\quad A_n = \sqrt{\frac2L}
$$

La integral vale $L/2$ porque en la región cabe un número entero de periodos de
la función.

{{< /details >}}

## Problema 2

**(14-3)** Para la función de onda en el problema 14-2, la probabilidad de
encontrar a la partícula dentro del rango $(a,b)$ ($0\le a<b\le L$) es

$$
\int_a^b\Psi^\ast\Psi\,dx
$$

(a) Determine la probabilidad de encontrar la partícula dentro de las
dimensiones $x=0$ a $x=L/4$. (b) ¿Cuál es el promedio de la probabilidad por
unidad de longitud?

{{< details "Solución" >}}

Es el mismo
[problema 5 de la segunda práctica](../practica-2-2020-i/#problema-5), donde
está la función del problema 14-2. La probabilidad es

$$
P = \frac14-\frac{\operatorname{sen}(n\pi/2)}{2n\pi}
$$

y el promedio por unidad de longitud es $4P/L$. Para $n=1$ valen 0,091 y
$0{,}363/L$.

{{< /details >}}

## Problema 3

**(14-5)** Muestre si $\Psi(x,t)=a\operatorname{sen}(kx-\omega t)$ es o no una
solución de la ecuación de Schrödinger.

{{< details "Solución" >}}

La ecuación para una partícula libre es

$$
i\hbar\,\frac{\partial\Psi}{\partial t} = -\frac{\hbar^2}{2m}\,\frac{\partial^2\Psi}{\partial x^2}
$$

Se calcula cada lado:

$$
i\hbar\,\frac{\partial\Psi}{\partial t} = -i\hbar\omega\,a\cos(kx-\omega t), \qquad -\frac{\hbar^2}{2m}\,\frac{\partial^2\Psi}{\partial x^2} = \frac{\hbar^2k^2}{2m}\,a\operatorname{sen}(kx-\omega t)
$$

Un coseno imaginario no puede ser igual a un seno real en todo $x$ y todo $t$.
La función no es una solución.

{{< /details >}}

## Problema 4

**(14-6)** ¿Son $\Psi_1(x,t)=A_1e^{-i\omega_1t}\cos k_1x$ y
$\Psi_2(x,t)=A_2e^{-i\omega_2t}\operatorname{sen}k_2x$ cada una soluciones de la
ecuación de Schrödinger?

{{< details "Solución" >}}

Se toma una partícula libre. Para $\Psi_1$, la derivada en $t$ multiplica por
$-i\omega_1$ y la segunda derivada en $x$ multiplica por $-k_1^2$:

$$
i\hbar\,\frac{\partial\Psi_1}{\partial t} = \hbar\omega_1\Psi_1, \qquad -\frac{\hbar^2}{2m}\,\frac{\partial^2\Psi_1}{\partial x^2} = \frac{\hbar^2k_1^2}{2m}\,\Psi_1
$$

Los dos lados son iguales si

$$
\hbar\omega_1 = \frac{\hbar^2k_1^2}{2m}
$$

Con $\Psi_2$ el cálculo es el mismo. Cada función es solución si su frecuencia y
su número de onda cumplen esa relación, que es $E=p^2/2m$.

{{< /details >}}

## Problema 5

**(14-7)** Muestre que para una partícula libre

$$
\psi(x,t) = A\cos\left(kx-\frac{Et}{\hbar}\right)+iA\operatorname{sen}\left(kx-\frac{Et}{\hbar}\right)
$$

donde $k=\sqrt{2mE}/\hbar$, es una solución de la ecuación de Schrödinger.

{{< details "Solución" >}}

Con la fórmula de Euler, la función es una sola exponencial:

$$
\psi(x,t) = A\,e^{i(kx-Et/\hbar)}
$$

Las derivadas dan

$$
i\hbar\,\frac{\partial\psi}{\partial t} = E\,\psi, \qquad -\frac{\hbar^2}{2m}\,\frac{\partial^2\psi}{\partial x^2} = \frac{\hbar^2k^2}{2m}\,\psi
$$

Como $\hbar^2k^2=2mE$, el segundo resultado también es $E\,\psi$. Los dos lados
son iguales.

{{< /details >}}

## Problema 6

**(14-8)** Para un electrón con una longitud de onda de De Broglie de 1,0 Å,
determine (a) la velocidad de grupo, (b) la velocidad de fase (De Broglie) y (c)
la velocidad de fase de Schrödinger.

{{< details "Solución" >}}

a) La velocidad de grupo es la velocidad del electrón:

$$
v_g = \frac{h}{m_e\lambda} = \frac{6{,}626\times10^{-34}}{9{,}11\times10^{-31}\times1{,}0\times10^{-10}} = 7{,}3\times10^{6}\ \text{m/s}
$$

b) De Broglie usa la energía total relativista, $E=mc^2$:

$$
v_f = \frac Ep = \frac{c^2}{v_g} = 1{,}2\times10^{10}\ \text{m/s}
$$

Es mayor que $c$, pero esta velocidad no transporta energía ni información.

c) En la ecuación de Schrödinger la energía es solo la cinética:

$$
v_f = \frac{p^2/2m_e}{p} = \frac{v_g}{2} = 3{,}6\times10^{6}\ \text{m/s}
$$

{{< /details >}}

## Problema 7

**(15-1)** Para el problema del pozo de potencial en la sección 15-3, suponga
que la partícula es un electrón confinado dentro de una dimensión $L=2{,}0$ Å.
Determine para esta partícula (a) la más pequeña energía posible $E_1$ que puede
tomar en electrón-volts, (b) la diferencia de energía entre la más pequeña,
$E_1$, y la siguiente energía más elevada, $E_2$, $\Delta E=E_2-E_1$, y (c) la
longitud de onda de un fotón con energía $\Delta E$.

{{< details "Solución" >}}

Las energías de un pozo infinito son $E_n=n^2h^2/8mL^2$.

a) Para $n=1$:

$$
E_1 = \frac{h^2}{8m_eL^2} = 1{,}51\times10^{-18}\ \text{J} = 9{,}4\ \text{eV}
$$

b) $\Delta E=(4-1)E_1=28{,}2$ eV.

c) El fotón tiene

$$
\lambda = \frac{hc}{\Delta E} = \frac{1239{,}8\ \text{eV·nm}}{28{,}2\ \text{eV}} = 44\ \text{nm}
$$

{{< /details >}}

## Problema 8

**(15-2)** Para un electrón confinado dentro de una dimensión de $L=2{,}0$ Å,
calcule (a) el valor más pequeño del momento angular y (b) el porcentaje de
incertidumbre en el momento de un electrón dentro de la caja.

**Nota:** la hoja y el libro dicen «momento angular», pero se trata del momento
lineal. Un electrón en una caja de una dimensión no tiene momento angular.

{{< details "Solución" >}}

a) En la caja, la magnitud del momento es $p_n=n\pi\hbar/L=nh/2L$. El valor más
pequeño corresponde a $n=1$:

$$
p_1 = \frac{h}{2L} = \frac{6{,}626\times10^{-34}}{2\times2{,}0\times10^{-10}} = 1{,}7\times10^{-24}\ \text{kg·m/s}
$$

b) El electrón puede estar en cualquier punto de la caja, así que $\Delta
x\approx L$. Con la relación $\Delta x\,\Delta p\ge\hbar$, que es la que usa el
libro:

$$
\Delta p \approx \frac{\hbar}{L} = 5{,}3\times10^{-25}\ \text{kg·m/s}, \qquad \frac{\Delta p}{p_1} = \frac{\hbar/L}{\pi\hbar/L} = \frac1\pi \approx 32\,\%
$$

El porcentaje no depende de la longitud de la caja.

{{< /details >}}

## Problema 9

**(15-3)** Si la partícula en el pozo es un grano de arena, con una masa de
$1{,}0\times10^{-7}$ kg, confinada dentro de una dimensión $L=1{,}0$ mm,
determine (a) la energía más pequeña $E_1$ en electrón-volts y (b) la diferencia
de energía entre $E_1$ y la siguiente energía más elevada $E_2$ ($\Delta
E=E_2-E_1$). Compare este valor con el del problema 15-1.

**Nota:** la hoja dice «un gramo de arena». Por la masa, se trata de un grano.

{{< details "Solución" >}}

a) La energía mínima es

$$
E_1 = \frac{h^2}{8mL^2} = \frac{(6{,}626\times10^{-34})^2}{8\times1{,}0\times10^{-7}\times(1{,}0\times10^{-3})^2} = 5{,}5\times10^{-55}\ \text{J} = 3{,}4\times10^{-36}\ \text{eV}
$$

b) $\Delta E=3E_1=1{,}0\times10^{-35}$ eV. Es unas $3\times10^{36}$ veces menor
que los 28,2 eV del electrón del [problema 7](#problema-7). En un objeto
cotidiano, los niveles están tan juntos que la energía parece continua.

{{< /details >}}

## Problema 10

**(15-4)** Encuentre el valor aproximado de $n$ para (a) un electrón que se
mueve a una velocidad de $7{,}3\times10^{6}$ m/s dentro de una caja de longitud
$L=5{,}0$ Å, (b) una molécula de oxígeno ($m=5{,}3\times10^{-26}$ kg) que se
mueve a la velocidad de 460 m/s dentro de una caja de 10 000 Å de longitud.

{{< details "Solución" >}}

En la caja caben $n$ medias longitudes de onda, $L=n\lambda/2$. Con
$\lambda=h/mv$:

$$
n = \frac{2Lmv}{h}
$$

a) Para el electrón:

$$
n = \frac{2\times5{,}0\times10^{-10}\times9{,}11\times10^{-31}\times7{,}3\times10^{6}}{6{,}626\times10^{-34}} \approx 10
$$

b) Para la molécula de oxígeno, con $L=1{,}0\times10^{-6}$ m:

$$
n = \frac{2\times1{,}0\times10^{-6}\times5{,}3\times10^{-26}\times460}{6{,}626\times10^{-34}} \approx 7{,}4\times10^{4}
$$

{{< /details >}}

## Problema 11

**(15-7)** El valor esperado del momento de una partícula que se halla dentro de
una caja de longitud $L$, si su función de onda es

$$
\psi_n(x) = i\sqrt{\frac2L}\,\operatorname{sen}\frac{n\pi x}{L}
$$

**Nota:** en la hoja el enunciado termina en «es». La función de onda se tomó
del libro.

{{< details "Solución" >}}

El operador del momento es $-i\hbar\,d/dx$. Como $\psi_n^\ast=-i\sqrt{2/L}
\operatorname{sen}(n\pi x/L)$, el factor $i$ se cancela, $(-i)(i)=1$:

$$
\langle p\rangle = \int_0^L\psi_n^\ast\left(-i\hbar\frac{d\psi_n}{dx}\right)dx = -i\hbar\,\frac{2n\pi}{L^2}\int_0^L\operatorname{sen}\frac{n\pi x}{L}\cos\frac{n\pi x}{L}\,dx
$$

La integral es

$$
\left[\frac{L}{2n\pi}\operatorname{sen}^2\frac{n\pi x}{L}\right]_0^L = 0
$$

Por lo tanto, $\langle p\rangle=0$ para todo $n$. La partícula se mueve en los
dos sentidos con la misma probabilidad, con momentos $+n\pi\hbar/L$ y
$-n\pi\hbar/L$, y el promedio se anula.

{{< /details >}}

## Problema 12

**(15-5)** Use el programa BASIC del ejemplo 15-1 para evaluar la probabilidad y
la probabilidad por unidad de longitud de encontrar una partícula de energía
$E_3$ en intervalos de $0{,}10L$, desde $x=0$ a $x=L$. Compare ahora los
resultados de la probabilidad y de la probabilidad por unidad de longitud para
los intervalos $X_A=0{,}30L$ a $X_B=0{,}36L$ y de $X_A=0{,}499L$ a
$X_B=0{,}501L$. ¿Por qué es mayor en el último caso la probabilidad por unidad
de longitud?

**Nota:** la hoja no incluye el programa. La solución usa la integral exacta.

{{< details "Solución" >}}

Para $E_3$ la función es $\psi_3=\sqrt{2/L}\,\operatorname{sen}(3\pi x/L)$. La
probabilidad entre $x_A$ y $x_B$ es

$$
P = \frac{x_B-x_A}{L}-\frac{1}{6\pi}\left(\operatorname{sen}\frac{6\pi x_B}{L}-\operatorname{sen}\frac{6\pi x_A}{L}\right)
$$

La probabilidad por unidad de longitud es $P/(x_B-x_A)$.

| Intervalo               | $P$    | $P/(x_B-x_A)$ |
| ----------------------- | ------ | ------------- |
| 0 a $0{,}1L$            | 0,050  | $0{,}50/L$    |
| $0{,}1L$ a $0{,}2L$     | 0,182  | $1{,}82/L$    |
| $0{,}2L$ a $0{,}3L$     | 0,100  | $1{,}00/L$    |
| $0{,}3L$ a $0{,}4L$     | 0,018  | $0{,}18/L$    |
| $0{,}4L$ a $0{,}5L$     | 0,150  | $1{,}50/L$    |
| $0{,}30L$ a $0{,}36L$   | 0,0033 | $0{,}05/L$    |
| $0{,}499L$ a $0{,}501L$ | 0,0040 | $2{,}00/L$    |

De $0{,}5L$ a $L$ los valores se repiten en orden inverso, porque $\psi_3^2$ es
simétrica respecto al centro. Los diez intervalos suman 1.

La función $\psi_3$ se anula en $x=L/3$, dentro del intervalo de $0{,}30L$ a
$0{,}36L$. Allí casi no hay probabilidad. En $x=L/2$ tiene un máximo, y la
densidad toma su mayor valor, $2/L$. Por eso la probabilidad por unidad de
longitud es unas 37 veces mayor en el último intervalo.

{{< /details >}}
