---
title: "Física Nuclear I: asignación 1 2019-II (Bravo)"
layout: "exam"
exam: "Asignación 1 (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/105kjkX7xABzEk6GXfAVplJIxXDjdFTMx/view"
date: 2027-01-01
draft: false
math: true
---

La escala de la materia nuclear: su densidad, la energía que la gravedad y la
masa encierran, y la primera reacción exótica.

## Problema 1

Teniendo en cuenta que el radio de un nucleón es $R=1.2\times10^{-13}$ cm,
calcule la densidad de la materia nuclear. Usando este dato, calcule el radio
del Sol (masa $=1.989\times10^{30}$ kg) si es que tuviera la misma densidad de
la materia nuclear sin perder nada de su masa actual.

{{< details "Solución" >}}

La densidad es la masa de un nucleón sobre su volumen:

$$
\rho=\frac{m_n}{\frac43\pi R^3}=\frac{1.67\times10^{-27}\ \text{kg}}{\frac43\pi(1.2\times10^{-15}\ \text{m})^3}\approx2.3\times10^{17}\ \frac{\text{kg}}{\text{m}^3}=2.3\times10^{14}\ \frac{\text{g}}{\text{cm}^3}
$$

Doscientos millones de toneladas por centímetro cúbico —una cucharadita de
materia nuclear pesa como una montaña. El Sol comprimido a esa densidad:

$$
R_\odot=\left(\frac{3M_\odot}{4\pi\rho}\right)^{1/3}\approx1.27\times10^4\ \text{m}\approx13\ \text{km}
$$

La estrella entera cabría en una ciudad. No es una casualidad del ejercicio: es
exactamente la escala de una estrella de neutrones, que es materia nuclear de
verdad sostenida por la presión de degeneración.

{{< /details >}}

## Problema 2

**(a)** Calcule la energía gravitacional del Sol en su estado actual
considerando una distribución uniforme de masa y un radio de $6.959\times10^5$
km.

**(b)** Suponiendo que el Sol alcance un radio de $8.0\times10^8$ km en su fase
de estrella roja, calcule la energía gravitacional que habrá almacenado
suponiendo una densidad uniforme de masa en ese momento.

{{< details "Solución" >}}

Para una esfera uniforme la energía de enlace gravitacional es $U=-3GM^2/5R$.
Con los datos actuales:

$$
U_\odot=-\frac{3(6.674\times10^{-11})(1.989\times10^{30})^2}{5(6.959\times10^8)}\approx-2.28\times10^{41}\ \text{J}
$$

**(b)** En la fase de gigante roja, mil veces más ancha:

$$
U_{\text{rg}}\approx-1.98\times10^{38}\ \text{J}
$$

La energía almacenada cae por el factor mil del radio: la expansión consume casi
toda la reserva gravitacional —la diferencia, esencialmente los
$2.27\times10^{41}$ J, es la que la estrella ha irradiado y empleado en inflarse
a lo largo de su vida.

{{< /details >}}

## Problema 3

El poder de un artefacto nuclear se expresa en términos de un equivalente a la
energía que libera un explosivo químico, TNT. El factor de conversión es que 1
kg de TNT libera $4.184\times10^9$ J de energía.

**(a)** Calcule la cantidad de masa que debe convertirse en energía en una
explosión nuclear para que se libere energía equivalente a 12 mil toneladas de
TNT.

**(b)** Considerando que la ciudad de Lima consume $3\times10^6$ kW de energía
eléctrica en promedio, calcule el equivalente en masa que debe convertirse en
energía por día, suponiendo un factor de eficiencia de 0.4 al convertir energía
térmica en energía eléctrica.

{{< details "Solución" >}}

**(a)** Con las cifras impresas, la energía es
$E=1.2\times10^7\ \text{kg}\times4.184\times10^9\ \text{J/kg}=5.02\times10^{16}$
J y la masa que desaparece es la de Einstein:

$$
m=\frac{E}{c^2}=\frac{5.02\times10^{16}}{9\times10^{16}}\approx0.56\ \text{kg}
$$

Poco más de medio kilogramo de masa convertida íntegramente —en una bomba real
solo una fracción del combustible fisiona, y de esa fracción solo el 0.1% de la
masa se convierte.

**(b)** Lima consume por día
$3\times10^6\ \text{kW}\times86400\ \text{s}=2.6\times10^{14}$ J eléctricos. Con
eficiencia 0.4 la energía térmica requerida es $6.5\times10^{14}$ J y la masa
equivalente:

$$
m=\frac{6.5\times10^{14}}{9\times10^{16}}\approx7.2\times10^{-3}\ \text{kg}\approx7\ \text{gramos por día}
$$

La demanda eléctrica de una ciudad de diez millones de personas es, en masa
pura, unas pocas uvas al día. Es la mejor demostración de lo apretada que está
la energía en la masa.

{{< /details >}}

## Problema 4

Considere dos haces de protones que se mueven con igual energía total pero en
sentidos opuestos. ¿Cuál debe ser su energía total mínima necesaria para que se
dé la siguiente reacción para producir antiprotones:

$$
p+p\to p+p+p+\bar p
$$

Exprese su resultado en unidades de la masa de reposo del protón. Verifique si
la reacción está bien dada.

{{< details "Solución" >}}

En haces colisionadores de igual energía el centro de masa es el laboratorio: no
hay momento que arrastrar y **toda** la energía puede volverse masa. En el
umbral los cuatro productos salen en reposo relativo, así que la energía total
disponible debe ser cuatro masas de protón:

$$
2E=4mc^2\quad\Rightarrow\quad\boxed{E=2mc^2}
$$

La energía total mínima de cada protón es exactamente el doble de su masa de
reposo —es decir, energía cinética de apenas $mc^2$, 938 MeV. El contraste
espectacular es con el blanco fijo, donde la conservación del momento obliga a
arrastrar la masa y el umbral sube a $7mc^2$ de energía total: por eso se
construyen colisionadores.

La verificación: carga eléctrica $2e=(3-1)e$ ✓, número bariónico $2=3-1$ ✓,
leptones cero a ambos lados ✓. La reacción está bien dada —y el protón extra de
la derecha no es capricho: sin él el número bariónico no se conservaría.

{{< /details >}}

## Problema 5

Deduzca todos los estados de isoespín que se pueden generar para un sistema de
dos nucleones. ¿Cuáles de estos estados se encuentran en la naturaleza?

{{< details "Solución" >}}

El nucleón es un doblete de isoespín $T=1/2$: protón con $T_3=+1/2$ y neutrón
con $T_3=-1/2$. Dos dobletes se combinan como los espines:

$$
\tfrac12\otimes\tfrac12=1\oplus0
$$

El triplete $T=1$, simétrico en la carga:

$$
|1,+1\rangle=|pp\rangle,\qquad
|1,0\rangle=\frac{|pn\rangle+|np\rangle}{\sqrt2},\qquad
|1,-1\rangle=|nn\rangle
$$

y el singlete $T=0$, antisimétrico:

$$
|0,0\rangle=\frac{|pn\rangle-|np\rangle}{\sqrt2}
$$

En la naturaleza el único estado ligado de dos nucleones es el deuterón, y es el
singlete $|0,0\rangle$ —simétrico en espín y simétrico en el espacio,
antisimétrico en isoespín como pide la antisimetría total. Ni el diprotón ni el
dineutrón ni el estado simétrico de isoespín ligan: la fuerza nuclear es más
intensa en el canal $T=0$, un hecho que decide toda la estructura nuclear —sin
él no habría deuterón, y sin deuterón la cadena de fusión solar no arrancaría.

{{< /details >}}
