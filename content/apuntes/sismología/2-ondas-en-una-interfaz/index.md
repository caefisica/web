---
title: "Ondas en una interfaz"
description:
  "La ley de Snell, la conversión entre P y S, y cuánta energía se refleja y se
  transmite en un contacto."
lead:
  "La ley de Snell, la conversión entre P y S, y cuánta energía se refleja y se
  transmite en un contacto."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 20
types: ["física"]
---

La Tierra tiene capas. Cada contacto parte una onda en varias, y de esas ondas
sale casi todo lo que se sabe del interior. Este capítulo sigue las clases 8 a
11 y la analogía de la cuerda de la clase 2.

## Una cuerda con dos partes

Dos cuerdas de densidades lineales $\rho_1$ y $\rho_2$ están unidas y tienen la
misma tensión. Una onda de amplitud $A$ llega por la primera. En la unión, las
dos cuerdas se mueven juntas y las fuerzas se equilibran. De esas dos
condiciones salen la amplitud reflejada $RA$ y la transmitida $TA$:

$$
R = \frac{Z_1 - Z_2}{Z_1 + Z_2}, \qquad T = \frac{2Z_1}{Z_1 + Z_2}, \qquad Z = \rho v. \tag{1}
$$

$Z$ es la **impedancia**. Si $Z_1 > Z_2$, la amplitud transmitida es mayor que
la incidente. La amplitud no se conserva. Se conserva el flujo de energía, que
es $\frac{1}{2}Z\omega^2A^2$:

$$
R^2 + \frac{Z_2}{Z_1}T^2 = 1. \tag{2}
$$

## Ley de Snell

Una onda plana llega a un contacto horizontal con ángulo $i$ medido desde la
vertical. Todas las ondas que salen comparten la frecuencia y la velocidad con
que su frente recorre el contacto. Por eso comparten el **parámetro del rayo**

$$
p = \frac{\text{sen}\,i}{v}. \tag{3}
$$

Una P incidente produce cuatro ondas: P y SV reflejadas, P y SV transmitidas.
Las cuatro cumplen (3), cada una con su velocidad. Como $\beta < \alpha$, la S
sale más cerca de la vertical que la P. Una SH solo produce SH.

{{< svg src="rayos.typ" alt="Un rayo P llega a un contacto horizontal. Salen una P y una SV reflejadas hacia arriba y una P y una SV transmitidas hacia abajo. Cada SV está más cerca de la vertical que su P." caption="Una P incidente y las cuatro ondas que salen del contacto. El medio de abajo es más rápido." >}}

**Ejemplo.** Una P sube con 30° y llega a la superficie de un sólido de Poisson.
La P reflejada sale con 30°. La SV sale con $\text{sen}\,j =
\text{sen}\,30°/\sqrt3$, es decir, $j = 16.8°$.

La ley de Snell también sale del principio de Fermat: el tiempo del rayo es
estacionario frente a pequeños cambios de camino.

## Condiciones en el contacto

| Contacto           | Desplazamiento          | Tracción                       |
| ------------------ | ----------------------- | ------------------------------ |
| Sólido con sólido  | Continuo                | Continua                       |
| Sólido con líquido | Continuo solo el normal | Normal continua, cortante cero |
| Superficie libre   | Sin condición           | Cero                           |

La tracción es continua porque una capa muy delgada casi no tiene masa: una
fuerza neta sobre ella le daría una aceleración enorme.

## Coeficientes para SH

Es el caso más simple, con una onda reflejada y una transmitida. Con $j_1$ y
$j_2$ los ángulos en cada medio,

$$
R = \frac{\rho_1\beta_1\cos j_1 - \rho_2\beta_2\cos j_2}{\rho_1\beta_1\cos j_1 + \rho_2\beta_2\cos j_2}, \qquad T = 1 + R. \tag{4}
$$

Con incidencia vertical queda (1), con $Z = \rho\beta$. En la superficie libre
$R = 1$: la onda que sube y la que baja se suman, y el suelo se mueve el doble.

**Ejemplo.** En la base de la corteza, con $\beta_1 = 3.9$ y $\beta_2 = 4.6$
km/s, y densidades de 2.8 y 3.3 g/cm³, una SH vertical da $R = -0.163$ y $T =
0.837$. Se refleja el 2.7 % de la energía.

Para P y SV hay cuatro ondas y cuatro condiciones. El sistema que resulta son
las **ecuaciones de Zoeppritz**, que se resuelven con la computadora.

## Reflexión total

Si $\beta_2 > \beta_1$, el rayo transmitido se aleja de la vertical y llega a
ser horizontal cuando

$$
\text{sen}\,j_c = \frac{\beta_1}{\beta_2}. \tag{5}
$$

Es el **ángulo crítico**. En el ejemplo, $j_c = 58.0°$. Más allá no hay rayo
transmitido y $|R| = 1$: toda la energía vuelve, y la onda reflejada sale con un
cambio de fase que depende del ángulo.

{{< svg src="coeficiente.typ" alt="Gráfica del módulo de R contra el ángulo de incidencia. Empieza en 0,16, baja a cero cerca de 48 grados, sube hasta 1 en 58 grados y se queda en 1." caption="Módulo del coeficiente de reflexión de SH en la base de la corteza del ejemplo." >}}

Del otro lado queda una onda **evanescente**. Avanza por el contacto y su
amplitud decae con la profundidad:

$$
u \propto e^{-z/\delta}, \qquad \delta = \frac{1}{\omega\sqrt{p^2 - 1/\beta_2^2}}. \tag{6}
$$

No lleva energía hacia abajo. No la confundas con la **onda de cabeza**, que
nace en el ángulo crítico, viaja por el medio rápido y vuelve a la superficie.
Esa onda es la base de la [exploración por
refracción]({{< relref "/apuntes/sismología/5-refracción-y-reflexión" >}}).

## Preguntas

**1.** Dos cuerdas con 50 N de tensión tienen densidades de $3.5\times10^{-3}$ y
$5\times10^{-4}$ kg/m. Por la primera llega una onda de 1 mm de amplitud y 5 cm
de longitud de onda. Halla las amplitudes reflejada y transmitida, la longitud
de onda en la segunda cuerda y la potencia en cada onda.

{{< details "Solución" >}}

Con $v = \sqrt{\tau/\rho}$, las velocidades son 119.5 y 316.2 m/s, y las
impedancias, 0.418 y 0.158 kg/s. De (1), $R = 0.451$ y $T = 1.451$: las
amplitudes son 0.451 y 1.451 mm.

La frecuencia es la misma, así que $\Lambda_2 = 5(316.2/119.5) = 13.2$ cm.

Llegan 47.2 W, se reflejan $47.2R^2 = 9.6$ W y se transmiten 37.6 W. La onda
transmitida es más alta y lleva menos energía que la incidente.

{{< /details >}}

**2.** Una SH llega con 60° a un contacto entre $\beta_1 = 3$ y $\beta_2 = 4$
km/s. ¿A qué profundidad la amplitud en el segundo medio cae a $1/e$, para 1 Hz
y para 0.1 Hz?

{{< details "Solución" >}}

El ángulo crítico es 48.6°, así que hay reflexión total. Con $p =
\text{sen}\,60°/3 = 0.2887$ s/km, (6) da $\delta = 1.10$ km para 1 Hz y 11.0 km
para 0.1 Hz. Una onda de periodo largo siente más abajo.

{{< /details >}}

**3.** En la figura, $R$ pasa por cero cerca de 48°. ¿Qué significa?

{{< details "Solución" >}}

A ese ángulo $\rho_1\beta_1\cos j_1 = \rho_2\beta_2\cos j_2$ y toda la energía
pasa. El medio de abajo tiene más impedancia, pero su rayo está más inclinado, y
los dos efectos se compensan. A los dos lados de ese ángulo $R$ tiene signos
distintos.

{{< /details >}}
