---
title: "Física Molecular: práctica dirigida 3, 2021-I"
layout: "exam"
exam: "Práctica dirigida 3"
semester: "2021-I"
original: "https://drive.google.com/file/d/1Vi60Op8XG0k8lUQVPOTReRiZ0tz1iOfk/view"
date: 2026-12-22
draft: false
math: true
---

Discusión de problemas n.º 3, sobre tensión superficial y capilaridad.

En las soluciones se usa $g = 9{,}8\ \text{m/s}^2$ y, a unos $20\ \text{°C}$,
una tensión superficial de $0{,}073\ \text{N/m}$ para el agua.

## Problema 1

Se tiene un anillo circular de $26\ \text{mm}$ de diámetro exterior y
$25\ \text{mm}$ de diámetro interior colgado verticalmente de un resorte de
constante elástica $2\pi(r_1 + r_2)\,9{,}81\times10^{-1}\ \text{kg/mm}$, el cual
se encuentra en contacto con la superficie de un líquido. Al descender la
superficie del líquido, en el momento en que el resorte está alargado
$5{,}3\ \text{mm}$ el anillo se desprende. Halle el coeficiente de tensión
superficial del líquido.

**Nota:** las unidades de la constante elástica no son las de una fuerza entre
una longitud, y el factor $r_1 + r_2$ tampoco se aclara. La solución queda en
función de $k$.

{{< details "Solución" >}}

El líquido tira del anillo a lo largo de sus dos bordes, el interior y el
exterior. Al desprenderse, esa fuerza es igual a la del resorte:

$$
k\,\Delta x = \sigma\,(2\pi r_1 + 2\pi r_2)
$$

$$
\sigma = \frac{k\,\Delta x}{2\pi(r_1 + r_2)}
$$

Aquí $\Delta x = 5{,}3\ \text{mm}$ es el alargamiento que produce solo el
líquido, sin contar el que produce el peso del anillo. El denominador vale
$2\pi(13{,}0 + 12{,}5)\ \text{mm} = 0{,}160\ \text{m}$.

{{< /details >}}

## Problema 2

Sea un bastidor rectangular vertical (alambre en U y un alambre transversal de
cobre móvil que toca dos puntos del otro) que después de sacarlo de una solución
jabonosa presenta una película delgada de esta solución.

- **a)** ¿Qué diámetro debe tener el alambre móvil cuando alcance el equilibrio?
- **b)** ¿Qué longitud debe tener el travesaño si para desplazarlo hacia abajo
  $1\ \text{cm}$ se debe realizar un trabajo de $W =
  4{,}5\times10^{-5}\ \text{J}$?

{{< details "Solución" >}}

Se usa $\sigma = 0{,}043\ \text{N/m}$ para la solución jabonosa, el valor de los
problemas 4 y 5, y $\rho = 8900\ \text{kg/m}^3$ para el cobre.

**a)** La película tiene dos caras, así que tira del travesaño con una fuerza
$2\sigma l$. En equilibrio es igual al peso:

$$
2\sigma l = \rho g\,\frac{\pi d^2}{4}\,l
$$

$$
d = \sqrt{\frac{8\sigma}{\pi\rho g}} = \sqrt{\frac{8(0{,}043)}{\pi(8900)(9{,}8)}} = 1{,}1\times10^{-3}\ \text{m} = 1{,}1\ \text{mm}
$$

El diámetro no depende de la longitud $l$.

**b)** El trabajo contra la tensión superficial crea área nueva en las dos
caras, $W = 2\sigma l\,h$:

$$
l = \frac{W}{2\sigma h} = \frac{4{,}5\times10^{-5}}{2(0{,}043)(0{,}01)} = 0{,}052\ \text{m} = 5{,}2\ \text{cm}
$$

{{< /details >}}

## Problema 3

Un tubo tiene un radio interior de $1\ \text{mm}$ y gotea agua. ¿Cuál es el
radio de la gota en el momento de desprenderse? Considere que el diámetro del
cuello de la gota al desprenderse es el mismo que el diámetro del tubo y que la
gota toma forma esférica.

{{< details "Solución" >}}

En el momento de desprenderse, el peso de la gota es igual a la fuerza de
tensión superficial en el cuello, de radio $r = 1\ \text{mm}$:

$$
\frac{4}{3}\pi R^3\rho g = 2\pi r\sigma
$$

$$
R = \left(\frac{3r\sigma}{2\rho g}\right)^{1/3} = \left(\frac{3(1\times10^{-3})(0{,}073)}{2(1000)(9{,}8)}\right)^{1/3} = 2{,}2\times10^{-3}\ \text{m} = 2{,}2\ \text{mm}
$$

{{< /details >}}

## Problema 4

¿Qué trabajo se debe realizar contra las fuerzas de tensión superficial para
inflar una pompa de jabón de $4\ \text{cm}$ de diámetro? ($\sigma =
0{,}043\ \text{N/m}$).

{{< details "Solución" >}}

La pompa tiene una superficie interior y otra exterior, casi del mismo radio
$R = 2\ \text{cm}$:

$$
W = \sigma\,(2)(4\pi R^2) = (0{,}043)(8\pi)(0{,}02)^2 = 4{,}3\times10^{-4}\ \text{J}
$$

{{< /details >}}

## Problema 5

La presión del aire dentro de una pompa de jabón es de $1\ \text{mm Hg}$ mayor
que la atmosférica. ¿Cuál será el diámetro de la pompa? ($\sigma =
0{,}043\ \text{N/m}$).

{{< details "Solución" >}}

Por las dos superficies, la diferencia de presión es $\Delta p = 4\sigma/R =
8\sigma/d$. Con $1\ \text{mm Hg} = 133{,}3\ \text{Pa}$:

$$
d = \frac{8\sigma}{\Delta p} = \frac{8(0{,}043)}{133{,}3} = 2{,}6\times10^{-3}\ \text{m} = 2{,}6\ \text{mm}
$$

{{< /details >}}

## Problema 6

¿A qué altura se elevará el benzol en un tubo capilar de diámetro interior
$1\ \text{mm}$? Considere que el benzol moja perfectamente las paredes del
capilar.

{{< details "Solución" >}}

Para el benzol a $20\ \text{°C}$, $\sigma = 0{,}029\ \text{N/m}$ y $\rho =
880\ \text{kg/m}^3$. Si moja perfectamente, el ángulo de contacto es cero:

$$
h = \frac{2\sigma}{\rho g r} = \frac{2(0{,}029)}{(880)(9{,}8)(0{,}5\times10^{-3})} = 1{,}35\times10^{-2}\ \text{m} = 13{,}5\ \text{mm}
$$

{{< /details >}}

## Problema 7

Encuentre la diferencia de alturas entre los niveles de mercurio dentro de un
tubo capilar en U de diámetros $D_1 = 1\ \text{mm}$, $D_2 = 2\ \text{mm}$. Se
sabe que el mercurio no moja en absoluto las paredes.

**Nota:** la hoja dice "no mojará completamente". Se entiende que no moja nada,
con ángulo de contacto de $180°$.

{{< details "Solución" >}}

En cada rama el menisco es convexo y la presión del mercurio debajo de él supera
a la atmosférica en $2\sigma/r$. En la rama angosta ese exceso es mayor, así que
el nivel queda más bajo:

$$
\rho g\,\Delta h = 2\sigma\left(\frac{1}{r_1} - \frac{1}{r_2}\right)
$$

Con $\sigma = 0{,}465\ \text{N/m}$ y $\rho = 13\,600\ \text{kg/m}^3$:

$$
\Delta h = \frac{2(0{,}465)}{(13\,600)(9{,}8)}\left(\frac{1}{0{,}5\times10^{-3}} - \frac{1}{1\times10^{-3}}\right) = 7{,}0\times10^{-3}\ \text{m} = 7{,}0\ \text{mm}
$$

{{< /details >}}

## Problema 8

Un tubo capilar de radio interior $0{,}16\ \text{mm}$ se introduce verticalmente
en un recipiente con agua. ¿Cuál es la presión que debe ejercer el aire sobre el
líquido en el interior del capilar para que este se encuentre al mismo nivel del
agua en el recipiente ancho? El agua moja perfectamente. La presión exterior es
de $P_0 = 760\ \text{mm Hg}$.

{{< details "Solución" >}}

El aire debe compensar la caída de presión en el menisco:

$$
P - P_0 = \frac{2\sigma}{r} = \frac{2(0{,}073)}{0{,}16\times10^{-3}} = 912\ \text{Pa} = 6{,}8\ \text{mm Hg}
$$

La presión del aire en el capilar es $P = 766{,}8\ \text{mm Hg}$.

{{< /details >}}
