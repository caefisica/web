---
title: "Física Moderna I: segunda práctica 2020-I"
layout: "exam"
exam: "Segunda práctica calificada"
semester: "2020-I"
original: "https://drive.google.com/file/d/1fekUM7vKiiMksscPL8au_aQbPXX7JPTs/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 1 hora y 30 minutos. El número entre paréntesis es el que lleva cada
problema en el _Curso de física moderna_ de Virgilio Acosta. Puntos: 5, 5, 7, 5
y 2, en ese orden.

## Problema 1

**(7-5)** La radiación de un láser helio-cadmio de 5,0 mW ($\lambda=3250$ Å)
expulsa electrones de una superficie de cesio que tiene un potencial de frenado
de 1,91 V.

a) ¿Cuál es la función de trabajo en electrón-volts para el cesio?

b) ¿Cuál será el potencial de frenado cuando la radiación incidente sea de 10
mW?

{{< details "Solución" >}}

a) La energía de cada fotón es

$$
E = \frac{hc}{\lambda} = \frac{12398\ \text{eV·Å}}{3250\ \text{Å}} = 3{,}81\ \text{eV}
$$

La energía cinética máxima es $eV_0 = 1{,}91$ eV. La función de trabajo es la
diferencia:

$$
\phi = 3{,}81 - 1{,}91 = 1{,}90\ \text{eV}
$$

b) El potencial de frenado sigue siendo 1,91 V. Al duplicar la potencia llegan
el doble de fotones por segundo, pero cada fotón tiene la misma energía. Salen
más electrones, no electrones más rápidos.

{{< /details >}}

## Problema 2

**(9-7)** Un electrón y un positrón, cada uno viajando a $0{,}80c$ en
direcciones opuestas, chocan y se aniquilan en forma de radiación. Calcule:

a) la longitud de onda de De Broglie del electrón,

b) la longitud de onda de los fotones formados y

c) el momento de cada uno de los fotones.

{{< details "Solución" >}}

Con $v=0{,}80c$ se tiene $\gamma = 1/\sqrt{1-0{,}64} = 1/0{,}60$.

a) El momento del electrón es $p=\gamma m_e v$, de modo que

$$
\lambda = \frac{h}{\gamma m_e v} = \frac{h}{m_ec}\,\frac{0{,}60}{0{,}80} = 2{,}426\ \text{pm}\times 0{,}75 = 1{,}82\ \text{pm}
$$

b) El momento total es cero, así que salen dos fotones iguales en sentidos
opuestos. Cada uno lleva la energía de una partícula:

$$
E = \gamma m_ec^2 = \frac{0{,}511\ \text{MeV}}{0{,}60} = 0{,}852\ \text{MeV}, \qquad \lambda = \frac{hc}{E} = 1{,}46\ \text{pm}
$$

c) El momento de cada fotón es

$$
p = \frac{E}{c} = 0{,}852\ \text{MeV}/c = 4{,}55\times10^{-22}\ \text{kg·m/s}
$$

{{< /details >}}

## Problema 3

**(10-9)** a) Una red de difracción óptica (ver figura 10-6) fue usada por Rupp
para mostrar la difracción de los electrones. Para ángulos incidentes rasantes,
o sea para $\theta$ muy pequeño, muestre que

$$
n\lambda = d\left(\frac{\alpha^2}{2}+\alpha\theta\right), \qquad n = 1, 2, 3, \dots
$$

donde $d$ es el espaciamiento de la red y $\alpha$ es el ángulo de difracción
(ver sección 10-4).

b) ¿A qué ángulo $\alpha$ electrones de 100 eV incidentes a un ángulo $\theta =
10^{-3}$ radianes sobre una red con un espaciamiento de $5{,}00\times10^{-6}$ m
producirán un máximo de difracción?

**Nota:** la figura 10-6 y la sección 10-4 son del libro y no están en la hoja.
En la figura, el haz incidente forma un ángulo $\theta$ con la red y el
difractado, un ángulo $\alpha+\theta$.

{{< details "Solución" >}}

a) El haz incidente forma un ángulo $\theta$ con la superficie, y el difractado
un ángulo $\theta+\alpha$. La diferencia de camino entre dos rayas vecinas es

$$
d\cos\theta - d\cos(\theta+\alpha) = n\lambda
$$

Los ángulos son pequeños, así que $\cos x\approx 1-x^2/2$:

$$
n\lambda = \frac d2\left[(\theta+\alpha)^2-\theta^2\right] = d\left(\frac{\alpha^2}{2}+\alpha\theta\right)
$$

b) La longitud de onda de un electrón de 100 eV es

$$
\lambda = \frac{h}{\sqrt{2m_eK}} = 0{,}1226\ \text{nm}
$$

De la parte a), con $n=1$, resulta $\alpha^2+2\theta\alpha-2\lambda/d=0$. La
raíz positiva es

$$
\alpha = -\theta+\sqrt{\theta^2+\frac{2\lambda}{d}} = -10^{-3}+\sqrt{10^{-6}+4{,}906\times10^{-5}} = 6{,}08\times10^{-3}\ \text{rad}
$$

Es decir, $\alpha\approx0{,}35^\circ$.

{{< /details >}}

## Problema 4

**(11-5)** Si un blanco de sodio ($Z=11$, $A=23$) dispersa $1{,}00\times10^{4}$
partículas $\alpha$ en una dirección dada:

a) ¿Cuántas serán dispersadas a través de un mismo ángulo si el blanco de sodio
se reemplaza por una hoja de oro ($Z=79$, $A=197$) del mismo espesor?

b) ¿Cuántas serán dispersadas en la misma dirección si el espesor del blanco de
sodio se reduce a la mitad de su valor original?

La densidad del sodio es $0{,}93\times10^{4}$ kg/m³.

**Nota:** la densidad real del sodio es $0{,}97\times10^{3}$ kg/m³, unas diez
veces menor que la impresa en la hoja y en el libro. La solución da el resultado
con las dos.

{{< details "Solución" >}}

En la fórmula de Rutherford, el número de partículas dispersadas a un ángulo
dado es proporcional a $n\,t\,Z^2$. Aquí $t$ es el espesor y $n=\rho N_A/A$ es
el número de núcleos por unidad de volumen.

a) Con el mismo espesor y la densidad del oro, $1{,}93\times10^{4}$ kg/m³:

$$
\frac{N_\text{Au}}{N_\text{Na}} = \left(\frac{79}{11}\right)^2\frac{\rho_\text{Au}}{\rho_\text{Na}}\,\frac{23}{197}
$$

Con la densidad impresa del sodio, el cociente es 12,5 y se dispersan
$1{,}25\times10^{5}$ partículas. Con la densidad real, el cociente es 120 y se
dispersan $1{,}20\times10^{6}$ partículas.

b) El número es proporcional al espesor. Con la mitad del espesor se dispersan
$5{,}0\times10^{3}$ partículas.

{{< /details >}}

## Problema 5

**(14-3)** Para la función de onda en el problema 14-2, la probabilidad de
encontrar a la partícula dentro del rango $(a,b)$, con $0\le a<b\le L$, es

$$
\int_a^b\Psi^\ast\Psi\,dx
$$

a) Determine la probabilidad de encontrar la partícula dentro de las dimensiones
$x=0$ a $x=L/4$.

b) ¿Cuál es el promedio de la probabilidad por unidad de longitud?

**Nota:** la hoja no incluye la función del problema 14-2. En el libro es
$\Psi(x,t)=A_n\operatorname{sen}(n\pi x/L)\,e^{-iE_0t/\hbar}$, definida en $0\le
x\le L$.

{{< details "Solución" >}}

La normalización da $A_n=\sqrt{2/L}$. El factor con el tiempo se cancela en
$\Psi^\ast\Psi$.

a) La probabilidad es

$$
P = \frac2L\int_0^{L/4}\operatorname{sen}^2\frac{n\pi x}{L}\,dx = \frac14-\frac{\operatorname{sen}(n\pi/2)}{2n\pi}
$$

Si $n$ es par, $P=1/4$. Si $n$ es impar, el seno vale $1$ o $-1$. Para el estado
fundamental, $n=1$, resulta $P=0{,}091$.

b) El promedio por unidad de longitud en ese tramo es

$$
\frac{P}{L/4} = \frac{4P}{L}
$$

Para $n=1$ vale $0{,}363/L$. Es menor que $1/L$, el promedio en toda la caja,
porque la función de onda es pequeña cerca de la pared.

{{< /details >}}
