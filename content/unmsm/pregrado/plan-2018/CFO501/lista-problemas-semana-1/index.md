---
title: "Óptica: lista de problemas de la semana 1"
layout: "exam"
exam: "Lista de problemas"
semester: "2023-II"
original: "https://drive.google.com/file/d/1bPA-0JT2Xclt-DGs_dGiPIOcmkXWx2vy/view"
date: 2027-01-01
draft: false
math: true
---

La semana de apertura del curso: el fotón como partícula y la escala de las
ondas electromagnéticas, del ojo humano a las antenas de radio.

## Problema 1

Determine la longitud de onda de De Broglie de una pelota de 50 g de masa que se
mueve a 20 m/s y de un electrón cuya energía cinética es de 10 eV.

{{< details "Solución" >}}

La pelota:
$\lambda=h/mv=6.63\times10^{-34}/(0.05\times20)\approx6.6\times10^{-34}$ m
—inmensamente menor que cualquier átomo: por eso lo macroscópico nunca difracta.
El electrón no relativista:

$$
\lambda=\frac{h}{\sqrt{2mE}}=\frac{1.227\ \text{nm}}{\sqrt{E_{\text{eV}}}}=\frac{1.227}{\sqrt{10}}\approx0.39\ \text{nm}
$$

del tamaño de la distancia entre átomos —exactamente por eso los electrones de
esta energía sirven para difractar cristales.

{{< /details >}}

## Problema 2

El umbral de sensibilidad del ojo humano es de 100 fotones por segundo. El ojo
es más sensible a una longitud de onda cercana a los 550 nm. Para esta longitud
de onda determine el umbral de potencia en watts.

{{< details "Solución" >}}

Cada fotón verde lleva $E=hc/\lambda=3.6\times10^{-19}$ J y cien por segundo dan

$$
P=100\times\frac{hc}{\lambda}\approx3.6\times10^{-17}\ \text{W}
$$

El ojo es un detector que opera a decenas de fotones —en la escala de los
mejores contadores de fotones de laboratorio, construido por evolución.

{{< /details >}}

## Problema 3

¿Cuál es la energía, en eV, de fotones de luz en los extremos del espectro
visible, esto es, a longitudes de onda de 380 y 370 nm?

{{< details "Solución" >}}

_La hoja imprime «380 y 370 nm», pero el segundo extremo del visible es el rojo
cerca de 780 nm —370 nm está en el ultravioleta próximo y no puede ser el otro
extremo. Se resuelve con la corrección._

Con $\lambda(\text{\AA})=12400/E(\text{eV})$:

$$
E_{380}=\frac{12400}{3800}\approx3.3\ \text{eV},
\qquad
E_{780}=\frac{12400}{7800}\approx1.6\ \text{eV}
$$

Todo el arco iris cabe en un factor dos de energía de fotón —del violeta apenas
visible al rojo profundo— y sin embargo la evolución afinó la sensibilidad
exactamente donde el Sol emite más.

{{< /details >}}

## Problema 4

Determine la longitud de onda y el momento de un fotón cuya energía es igual a
la energía de la masa en reposo de un electrón.

{{< details "Solución" >}}

Con $E=m_ec^2=0.511$ MeV:

$$
\lambda=\frac{hc}{E}=\frac{1240\ \text{eV·nm}}{511000\ \text{eV}}\approx2.4\times10^{-3}\ \text{nm},
\qquad
p=\frac{E}{c}=0.511\ \text{MeV}/c
$$

La longitud de onda es la de Compton del electrón —la escala a la que un fotón
«ve» la masa del electrón, y la energía típica de los rayos gamma de
aniquilación.

{{< /details >}}

## Problema 5

Demuestre que la energía de la masa en reposo de un electrón es 0.511 MeV.

{{< details "Solución" >}}

Aritmética directa:

$$
m_ec^2=9.11\times10^{-31}\times(3\times10^8)^2=8.20\times10^{-14}\ \text{J}=\frac{8.20\times10^{-14}}{1.602\times10^{-19}}\ \text{eV}\approx0.511\ \text{MeV}
$$

{{< /details >}}

## Problema 6

Demuestre que el momento relativista de un electrón, acelerado a través de una
diferencia de potencial de 1 millón de volts, puede ser convenientemente
expresado como 1.422 MeV/c, donde c es la rapidez de la luz.

{{< details "Solución" >}}

Atravesar 1 MV le da al electrón energía cinética de exactamente 1 MeV. Su
energía total es entonces $E=K+mc^2=1.511$ MeV y la relación energía-momento:

$$
pc=\sqrt{E^2-(mc^2)^2}=\sqrt{1.511^2-0.511^2}=\sqrt{2.022}\approx1.422\ \text{MeV}
$$

es decir $p=1.422$ MeV/c. La conveniencia de la unidad se ve en la cuenta misma:
todo se hace en MeV sin convertir jamás a kilogramos.

{{< /details >}}

## Problema 7

Demuestre que la longitud de onda de un fotón medida en angstroms puede ser
encontrada a partir de su energía, medida en electrón volts según la siguiente
relación: $\lambda(\text{\AA})=12400/E(\text{eV})$.

{{< details "Solución" >}}

$$
\lambda=\frac{hc}{E}=\frac{(4.136\times10^{-15}\ \text{eV·s})(3\times10^8\ \text{m/s})}{E}=\frac{1.24\times10^{-6}\ \text{eV·m}}{E}=\frac{12400\ \text{eV·\AA}}{E}
$$

con $1\ \text{\AA}=10^{-10}$ m. Vale memorizarla en la forma «1240 eV·nm»: las
cuentas de fotones se hacen de cabeza.

{{< /details >}}

## Problema 8

Demuestre que la energía cinética relativista $E_k=mc^2(\gamma-1)$ se reduce a
la expresión clásica de la energía cinética $\frac12mv^2$ cuando $v\ll c$.

{{< details "Solución" >}}

La expansión binomial de gamma para velocidades bajas:

$$
\gamma=(1-\beta^2)^{-1/2}\approx1+\frac{\beta^2}{2}+\frac{3\beta^4}{8}+\cdots
\quad\Rightarrow\quad
E_k\approx mc^2\left(\frac{v^2}{2c^2}\right)=\frac12mv^2
$$

El primer término es la mecánica de Newton entera; el siguiente, de orden
$(v/c)^4$, es la primera corrección relativista —a un décimo de la velocidad de
la luz apenas vale medio por ciento.

{{< /details >}}

## Problema 9

Un protón es acelerado hasta alcanzar una energía cinética de 2 billones de
electrón volts (2 GeV). Encuentre su momento, su longitud de onda de De Broglie
y la longitud de onda de un fotón con la misma energía total.

{{< details "Solución" >}}

La energía total del protón es $E=2+0.938=2.938$ GeV, así que

$$
pc=\sqrt{E^2-(mc^2)^2}=\sqrt{2.938^2-0.938^2}\approx2.78\ \text{GeV}
$$

De Broglie: $\lambda=hc/pc=1240\ \text{MeV·fm}/2780\approx0.45$ fm —menos que el
radio de un protón: por eso los haces de esta energía resuelven la estructura
interna de los núcleos. El fotón de igual energía total:
$\lambda_\gamma=hc/E=1240/2938\approx0.42$ fm, apenas distinto —a estas energías
el protón es casi una partícula sin masa y las dos longitudes convergen.

{{< /details >}}

## Problema 10

Radiación solar está incidiendo en la superficie de la tierra a razón de 1000
W/m² sobre una superficie normal a los rayos. Para una longitud de onda media
550 nm, calcule el número de fotones que inciden sobre 1 cm² de la superficie
cada segundo.

{{< details "Solución" >}}

Un cm² recibe 0.1 W y cada fotón verde vale $3.6\times10^{-19}$ J:

$$
N=\frac{0.1}{3.6\times10^{-19}}\approx2.8\times10^{17}\ \frac{\text{fotones}}{\text{s}}
$$

La luz del Sol no es un chorro continuo sino una lluvia de unos $10^{17}$ granos
por segundo en cada centímetro de piel —y sin embargo el ojo del problema 2
sentiría apenas cien. El contraste entre la potencia macroscópica y el mundo de
los fotones individuales es toda la óptica cuántica.

{{< /details >}}

## Problema 11

Dos rayos paralelos de radiación electromagnética con diferentes longitudes de
onda dejan la misma potencia en áreas de superficie equivalentes normales a los
rayos. Demuestre que el número de fotones que golpean la superficie por segundo
están en la misma razón que sus longitudes de onda.

{{< details "Solución" >}}

Misma potencia $P$ significa $N_1E_1=N_2E_2$, y como la energía del fotón es
inversa a su longitud de onda:

$$
\frac{N_1}{N_2}=\frac{E_2}{E_1}=\frac{hc/\lambda_2}{hc/\lambda_1}=\frac{\lambda_1}{\lambda_2}
$$

Los fotones rojos, más baratos, deben llegar más seguido para empatar la
potencia de los azules —la razón de fotone conteo es la razón de longitudes de
onda.

{{< /details >}}

## Problema 12

Calcule la banda de frecuencias de la radiación electromagnética capaz de
producir una sensación visual en el ojo normal.

{{< details "Solución" >}}

Con los extremos del visible en 380 y 780 nm:

$$
f=\frac{c}{\lambda}\quad\Rightarrow\quad
\frac{3\times10^8}{780\times10^{-9}}\approx3.8\times10^{14}\ \text{Hz}
\quad\text{hasta}\quad
\frac{3\times10^8}{380\times10^{-9}}\approx7.9\times10^{14}\ \text{Hz}
$$

Menos de una octava de frecuencia —el ojo es una radio que sintoniza una sola
banda estrecha en medio del espectro electromagnético completo.

{{< /details >}}

## Problema 13

¿Cuál es la longitud de una antena de dipolo de media onda diseñada para
transmitir ondas de radio FM a 100 MHz?

{{< details "Solución" >}}

$$
\lambda=\frac{c}{f}=\frac{3\times10^8}{10^8}=3\ \text{m}
\quad\Rightarrow\quad
L=\frac{\lambda}{2}=1.5\ \text{m}
$$

Las antenas de las estaciones de FM son de escala humana porque la banda
comercial vive en metros.

{{< /details >}}

## Problema 14

Una antena de conejo de televisión está hecha de un par de varillas ajustables
que pueden ser separadas a diferentes ángulos. Si las varillas pueden ajustarse
cada una a ¼ de longitud de onda para un canal de televisión que tiene una
frecuencia media de 90 MHz, ¿qué tan grandes son las varillas?

{{< details "Solución" >}}

$$
L=\frac{\lambda}{4}=\frac{c}{4f}=\frac{3\times10^8}{4\times9\times10^7}\approx0.83\ \text{m}
$$

Cada «oreja de conejo» mide unos 83 centímetros ajustada al canal —la antena
doméstica es resonante, no arbitraria: su tamaño es la longitud de onda misma.

{{< /details >}}

## Problema 15

La voz de una soprano es enviada por ondas de radio a un oyente en una ciudad
que está a 90 km de distancia. ¿Cuánto tiempo le tomará a la voz de la soprano
llegar al oyente? En el mismo intervalo de tiempo, ¿cuán lejos de la soprano ha
viajado la onda de sonido en el auditorio? Considere la rapidez del sonido igual
a 340 m/s.

{{< details "Solución" >}}

La radio va a la velocidad de la luz:

$$
t=\frac{9\times10^4}{3\times10^8}=3\times10^{-4}\ \text{s}
$$

Un tercio de milisegundo —el oyente a 90 km escucha la voz esencialmente en
vivo. En ese mismo tiempo el sonido original del auditorio ha recorrido

$$
d=340\times3\times10^{-4}\approx0.10\ \text{m}
$$

apenas diez centímetros: el radioescucha lejano oye a la soprano antes que el
espectador de la fila treinta. Es la demostración doméstica de la asimetría
entre las dos ondas del problema.

{{< /details >}}
