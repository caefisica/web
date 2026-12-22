---
title: "Óptica: primera práctica 2020-I"
layout: "exam"
exam: "Práctica calificada"
semester: "2020-I"
original: "https://drive.google.com/file/d/1QJZHXsbr6XPFKmNVLVzb7cg948vx3mw_/view"
date: 2026-12-22
draft: false
math: true
---

Práctica para resolver en casa, con entrega el 23 de julio a las 10:00.

## Problema 1

**Espejo solar.** Un espejo de $1{,}00$ m de diámetro enfoca los rayos solares
sobre una placa absorbente de $2{,}00$ cm de radio, la cual sostiene una lata
que contiene $1{,}00$ L de agua a $20{,}0\ ^\circ$C.

a) Si la intensidad solar es de $1{,}00$ kW/m², ¿cuál es la intensidad sobre la
placa absorbente?

b) Si se absorbe $40{,}0\,\%$ de la energía, ¿cuánto tardará el agua en alcanzar
el punto de ebullición? ($c = 4186$ J/kg·°C)

{{< details "Solución" >}}

a) Toda la potencia que recoge el espejo llega a la placa. La intensidad crece
como el cociente de las áreas:

$$
I = I_0\left(\frac{R_e}{R_p}\right)^2 = 10^3\left(\frac{0{,}500}{0{,}0200}\right)^2 = 6{,}25\times10^5\ \text{W/m}^2
$$

b) El espejo recoge $P = I_0\pi R_e^2 = 785$ W y se absorben $0{,}400P = 314$ W.
El agua necesita

$$
Q = mc\,\Delta T = (1{,}00)(4186)(80{,}0) = 3{,}35\times10^5\ \text{J}
$$

$$
t = \frac{Q}{0{,}400P} = 1{,}07\times10^3\ \text{s} \approx 17{,}8\ \text{min}
$$

{{< /details >}}

## Problema 2

**Índice de un vidrio.** Una capa de aceite ($n = 1{,}45$) se extiende de manera
suave y uniforme sobre la superficie de un trozo de vidrio. Un rayo de luz
brilla desde el aceite hacia el material en un ángulo incidente de $60^\circ$.
Si el ángulo de refracción es $53^\circ$, ¿cuál es el índice de refracción del
material desconocido?

{{< details "Solución" >}}

Por la ley de Snell,

$$
n = \frac{1{,}45\operatorname{sen}60^\circ}{\operatorname{sen}53^\circ} = 1{,}57
$$

{{< /details >}}

## Problema 3

**Espejo de dentista.** El espejo de un dentista se coloca a $1{,}5$ cm de un
diente. La imagen ampliada se encuentra a $4{,}3$ cm detrás del espejo. ¿Qué
tipo de espejo (plano, convexo, cóncavo) se está utilizando? Determine la
longitud focal del espejo, la ampliación y la orientación de la imagen en
relación con el objeto.

{{< details "Solución" >}}

La imagen está detrás del espejo, así que es virtual, y es más grande que el
objeto. Solo un espejo **cóncavo** con el objeto dentro de la distancia focal da
ese resultado: el plano no amplía y el convexo reduce.

Con $s = 1{,}5$ cm y $s' = -4{,}3$ cm,

$$
\frac{1}{f} = \frac{1}{1{,}5} - \frac{1}{4{,}3} \quad\Rightarrow\quad f = 2{,}3\ \text{cm}
$$

$$
M = -\frac{s'}{s} = +2{,}9
$$

El signo positivo indica que la imagen está derecha.

{{< /details >}}

## Problema 4

**Sistema de dos lentes.** Se colocan dos lentes de distancia focal de 20 cm en
un banco óptico con una separación de 70 cm. Se coloca un objeto de $1{,}0$ cm
de altura a 40 cm a la izquierda de la primera lente. Encuentre la ubicación de
las imágenes de la primera lente y la segunda lente. Encuentre la ampliación
general del sistema de dos lentes.

{{< details "Solución" >}}

Primera lente, con $s_1 = 40$ cm:

$$
\frac{1}{s_1'} = \frac{1}{20} - \frac{1}{40} \quad\Rightarrow\quad s_1' = 40\ \text{cm}, \qquad M_1 = -1
$$

Esa imagen queda a $70 - 40 = 30$ cm a la izquierda de la segunda lente y es su
objeto:

$$
\frac{1}{s_2'} = \frac{1}{20} - \frac{1}{30} \quad\Rightarrow\quad s_2' = 60\ \text{cm}, \qquad M_2 = -2
$$

La imagen final está a 60 cm a la derecha de la segunda lente. La ampliación
total es $M = M_1M_2 = +2$: la imagen es real, derecha y de $2{,}0$ cm de
altura.

{{< /details >}}

## Problema 5

**Rejilla de difracción.** ¿Cuál es la separación de líneas en una rejilla de
difracción que produce un máximo de segundo orden en un ángulo de $35^\circ$
cuando se usa con luz de 589 nm?

{{< details "Solución" >}}

De $d\operatorname{sen}\theta = m\lambda$ con $m = 2$,

$$
d = \frac{2(589\ \text{nm})}{\operatorname{sen}35^\circ} = 2{,}05\times10^3\ \text{nm} = 2{,}05\ \text{μm}
$$

Son unas 487 líneas por milímetro.

{{< /details >}}

## Problema 6

**Coherencia espacial.** Se utiliza una ranura con un diámetro de $0{,}5$ mm
junto a una lámpara de sodio (589 nm) como fuente para un experimento de doble
rendija de Young. ¿Cuál es la coherencia espacial de la luz a una distancia de
$1{,}0$ m de la ranura? Si la doble rendija se coloca a $1{,}0$ m de la rendija
circular, ¿cuál es el espacio máximo entre las rendijas para garantizar que las
franjas de interferencia sean visibles?

{{< details "Solución" >}}

Una fuente circular de diámetro $b$, vista desde una distancia $r$, produce
franjas cuya visibilidad cae a cero cuando las rendijas se separan

$$
\ell_t = \frac{1{,}22\,\lambda r}{b} = \frac{1{,}22(589\times10^{-9})(1{,}0)}{0{,}5\times10^{-3}} = 1{,}4\times10^{-3}\ \text{m}
$$

Ese ancho de coherencia, $1{,}4$ mm, es también la separación máxima. Cerca de
ese límite las franjas casi no se distinguen. Para verlas con buen contraste
(visibilidad de $0{,}88$) la separación debe ser menor que $0{,}32\,\lambda r/b
\approx 0{,}4$ mm.

{{< /details >}}

## Problema 7

**Orden ausente.** Cuando se realiza un experimento de doble rendija, el segundo
mínimo del patrón de difracción de una sola rendija cae en el quinto máximo del
patrón de la doble rendija. Si las ranuras están separadas por 100 µm, ¿qué
ancho tienen?

{{< details "Solución" >}}

En la misma dirección se cumplen $a\operatorname{sen}\theta = 2\lambda$ y
$d\operatorname{sen}\theta = 5\lambda$. Al dividir,

$$
a = \frac{2}{5}\,d = 40\ \text{μm}
$$

{{< /details >}}

## Problema 8

**Longitud de coherencia.** Un filtro de banda estrecha transmite longitudes de
onda en la región de $500 \pm 0{,}05$ nm. Si este filtro se usa con luz blanca,
¿cuál es la longitud de coherencia de la luz transmitida?

{{< details "Solución" >}}

El ancho de la banda es $\Delta\lambda = 0{,}10$ nm:

$$
\ell_c = \frac{\lambda^2}{\Delta\lambda} = \frac{(500\ \text{nm})^2}{0{,}10\ \text{nm}} = 2{,}5\times10^6\ \text{nm} = 2{,}5\ \text{mm}
$$

{{< /details >}}

## Problema 9

**Resolución del ojo.** Suponga que el diámetro de la pupila del ojo humano es
de $3{,}0$ mm. Determine qué tan lejos debe estar un automóvil que conduce de
noche con los faros encendidos para que los faros puedan ser resueltos. Suponga
que los faros están separados por $1{,}5$ m y usan 500 nm de longitud de onda.

{{< details "Solución" >}}

El criterio de Rayleigh da el ángulo mínimo:

$$
\theta_{\min} = \frac{1{,}22\,\lambda}{D} = \frac{1{,}22(500\times10^{-9})}{3{,}0\times10^{-3}} = 2{,}03\times10^{-4}\ \text{rad}
$$

$$
L = \frac{1{,}5\ \text{m}}{\theta_{\min}} = 7{,}4\ \text{km}
$$

Los faros se resuelven si el automóvil está a menos de $7{,}4$ km. Es un límite
ideal: solo cuenta la difracción en la pupila.

{{< /details >}}

## Problema 10

**Ángulo crítico y ángulo de Brewster.** El ángulo crítico para la reflexión
interna total en la interfase entre dos materiales es $52^\circ$. ¿Cuál es el
ángulo de Brewster en este límite?

{{< details "Solución" >}}

Si la luz viaja del medio más denso (1) al menos denso (2),

$$
\operatorname{sen}\theta_c = \frac{n_2}{n_1} = \operatorname{sen}52^\circ = 0{,}788
$$

$$
\tan\theta_B = \frac{n_2}{n_1} \quad\Rightarrow\quad \theta_B = \arctan(0{,}788) = 38{,}2^\circ
$$

Si la luz incide desde el medio menos denso, el ángulo de Brewster es el
complemento, $51{,}8^\circ$.

{{< /details >}}
