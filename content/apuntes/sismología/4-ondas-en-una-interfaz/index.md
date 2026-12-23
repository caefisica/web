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
weight: 40
types: ["física"]
---

La Tierra tiene capas. Cada contacto parte una onda en varias, y de esas ondas
sale casi todo lo que se sabe del interior. En la cuerda solo importaba cuánto
se refleja. Aquí la onda además llega inclinada, y hay que averiguar hacia dónde
sale. Este capítulo sigue las clases 8 a 11.

## Frentes, rayos y velocidad aparente

Un **frente de onda** une los puntos que se mueven a la vez. Un **rayo** es la
línea perpendicular a los frentes: dice hacia dónde avanza la onda.

Una onda plana de velocidad $v$ llega a una superficie horizontal. Su rayo forma
un ángulo $i$ con la vertical, el **ángulo de incidencia**.

{{< svg src="frente.typ" alt="Dos frentes paralelos e inclinados llegan desde abajo a una línea horizontal. La distancia entre ellos a lo largo del rayo es v por delta t. La distancia entre los puntos donde tocan la línea es delta x, que es mayor." caption="El mismo frente en dos instantes. Mientras avanza vΔt por el rayo, recorre Δx por la superficie." >}}

En un tiempo $\Delta t$ el frente avanza $v\,\Delta t$ a lo largo del rayo. El
punto donde toca la superficie recorre más, una distancia $\Delta x$. Las dos
forman un triángulo rectángulo con el ángulo $i$, y $v\,\Delta t = \Delta
x\,\text{sen}\,i$. Por eso

$$
c_x = \frac{\Delta x}{\Delta t} = \frac{v}{\text{sen}\,i}, \qquad p = \frac{1}{c_x} = \frac{\text{sen}\,i}{v}. \tag{1}
$$

$c_x$ es la **velocidad aparente**, la que miden dos estaciones en la
superficie. Nunca es menor que $v$. Si la onda llega vertical, toca todo el
suelo a la vez y $c_x$ es infinita. Eso no viola nada: ningún objeto recorre la
superficie.

$p$ es el **parámetro del rayo**. Es la parte horizontal de la lentitud. La
parte vertical es $\eta = \cos i/v$, y por Pitágoras

$$
p^2 + \eta^2 = \frac{1}{v^2}. \tag{2}
$$

**Ejemplo.** Dos estaciones a 10 km una de otra registran la misma P con 0.8 s
de diferencia. $c_x = 12.5$ km/s. Si bajo ellas $\alpha = 6$ km/s, entonces
$\text{sen}\,i = 6/12.5 = 0.48$ y la onda sube con $i = 28.7°$.

## La ley de Snell

Una onda llega a un contacto y salen otras. En cada punto del contacto las dos
rocas se mueven juntas en todo momento. Para eso, todas las ondas tienen que
oscilar al mismo ritmo y recorrer el contacto a la misma velocidad $c_x$. Si una
se adelantara, el acuerdo se rompería unos metros más allá.

Todas comparten, entonces, la frecuencia y el parámetro del rayo:

$$
\frac{\text{sen}\,i_1}{v_1} = \frac{\text{sen}\,i_2}{v_2} = p. \tag{3}
$$

Es la **ley de Snell**. En el medio más rápido el rayo se aleja de la vertical,
y en el más lento se acerca.

Con muchas capas horizontales, $p$ pasa intacto de una a la siguiente. Basta
conocerlo en una para tener el ángulo en todas.

**Ejemplo.** Un rayo baja por capas de 3, 4 y 5 km/s y entra en la primera con
30°. $p = 0.5/3 = 0.1667$ s/km. En la segunda, $\text{sen}\,i = 4p = 0.667$ e
$i = 41.8°$. En la tercera, $\text{sen}\,i = 5p = 0.833$ e $i = 56.4°$. Como la
velocidad crece hacia abajo, el rayo se acuesta cada vez más.

### El camino más rápido

La misma ley sale de una pregunta distinta: ¿por dónde tarda menos la onda? Une
un punto a una altura $a$ sobre el contacto con otro a una profundidad $c$,
separados una distancia horizontal $b$. El rayo cruza en $x$.

{{< svg src="fermat.typ" alt="Un camino quebrado entre un punto arriba a la izquierda y otro abajo a la derecha. Cruza el contacto horizontal a una distancia x. Se marcan la altura a, la profundidad c, la distancia b y los dos ángulos con la vertical." caption="El camino depende de dónde cruza el contacto. El más rápido cumple la ley de Snell." >}}

El tiempo es la suma de dos hipotenusas, cada una entre su velocidad:

$$
t(x) = \frac{\sqrt{a^2 + x^2}}{v_1} + \frac{\sqrt{c^2 + (b - x)^2}}{v_2}.
$$

En el mínimo la derivada es cero:

$$
\frac{1}{v_1}\frac{x}{\sqrt{a^2 + x^2}} - \frac{1}{v_2}\frac{b - x}{\sqrt{c^2 + (b - x)^2}} = 0.
$$

Cada fracción es el cateto opuesto entre la hipotenusa, es decir,
$\text{sen}\,i_1$ y $\text{sen}\,i_2$. Vuelve a salir (3). Este es el
**principio de Fermat**. Como un salvavidas que corre más de lo que nada, la
onda alarga el tramo rápido y acorta el lento.

Que el camino más rápido es el que cumple (3), y ningún otro, tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/SnellLaw.lean),
revisada por computadora.

## Una onda entra y salen cuatro

Una P inclinada aprieta el contacto y también lo arrastra de lado. Ese arrastre
genera ondas S. En total salen cuatro: P y SV reflejadas, P y SV transmitidas.
Las cuatro cumplen (3), cada una con su velocidad. Como $\beta < \alpha$, la S
sale más cerca de la vertical que la P.

{{< svg src="rayos.typ" alt="Un rayo P llega a un contacto horizontal. Salen una P y una SV reflejadas hacia arriba y una P y una SV transmitidas hacia abajo. Cada SV está más cerca de la vertical que su P." caption="Una P incidente y las cuatro ondas que salen del contacto. El medio de abajo es más rápido." >}}

La SH se mueve en horizontal, a lo largo del contacto. No lo aprieta ni lo abre,
y por eso solo produce SH.

**Ejemplo.** Una P sube con 30° y llega a la superficie de un sólido de Poisson.
La P reflejada baja con 30°. La SV cumple $\text{sen}\,j/\beta =
\text{sen}\,30°/\alpha$, así que $\text{sen}\,j = 0.5/\sqrt3$ y $j = 16.8°$.

## Las condiciones en el contacto

La ley de Snell da los ángulos. Para las amplitudes hacen falta las mismas dos
ideas que en la cuerda.

**El desplazamiento es continuo.** Dos sólidos soldados no se separan ni
resbalan.

**La tracción es continua.** Toma una lámina delgada que contenga el contacto.
Si las tracciones de sus dos caras no se equilibraran, quedaría una fuerza neta.
Al adelgazar la lámina su masa va a cero y su aceleración crecería sin límite.

| Contacto           | Desplazamiento          | Tracción                       |
| ------------------ | ----------------------- | ------------------------------ |
| Sólido con sólido  | Continuo                | Continua                       |
| Sólido con líquido | Continuo solo el normal | Normal continua, cortante cero |
| Superficie libre   | Sin condición           | Cero                           |

Un líquido resbala sobre el sólido y no transmite cortante. En la superficie
libre no hay nada que empuje, y el suelo se mueve cuanto quiere.

## Los coeficientes para SH

Es el caso más simple, con una onda reflejada y una transmitida. El contacto
está en $z = 0$, con el medio 1 arriba y el 2 abajo.

**Paso 1: escribe las ondas.** Todas llevan el factor común $e^{i\omega(t -
px)}$. Solo cambia la parte vertical:

$$
\begin{aligned}
u_1 &= A\,e^{-i\omega\eta_1z} + B\,e^{i\omega\eta_1z}, \\
u_2 &= C\,e^{-i\omega\eta_2z}, \qquad \eta = \frac{\cos j}{\beta}.
\end{aligned}
$$

La de amplitud $A$ baja, la de $B$ sube y la de $C$ sigue hacia abajo.

**Paso 2: desplazamiento continuo.** En $z = 0$ las exponenciales valen 1:

$$
A + B = C.
$$

**Paso 3: tracción continua.** El movimiento es en $y$ y el contacto es
perpendicular a $z$. El único esfuerzo que cuenta es $\sigma_{yz} =
\mu\,\partial u/\partial z$. La derivada baja los factores $-i\omega\eta_1$,
$+i\omega\eta_1$ y $-i\omega\eta_2$. Quita lo común:

$$
\mu_1\eta_1(A - B) = \mu_2\eta_2C.
$$

**Paso 4: resuelve.** Como $\mu = \rho\beta^2$, el producto es $\mu\eta =
\rho\beta\cos j$. Es el mismo sistema de la cuerda, con $\rho\beta\cos j$ en el
lugar de $Z$:

$$
R = \frac{\rho_1\beta_1\cos j_1 - \rho_2\beta_2\cos j_2}{\rho_1\beta_1\cos j_1 + \rho_2\beta_2\cos j_2}, \qquad T = 1 + R. \tag{4}
$$

Con incidencia vertical los cosenos valen 1 y queda la fórmula de la cuerda, con
$Z = \rho\beta$. En la superficie libre $R = 1$: la onda que sube y la que baja
se suman, y el suelo se mueve el doble.

**Ejemplo.** En la base de la corteza, con $\beta_1 = 3.9$ y $\beta_2 = 4.6$
km/s, y densidades de 2.8 y 3.3 g/cm³, las impedancias son 10.92 y 15.18. Una SH
vertical da $R = -0.163$ y $T = 0.837$. Se refleja el 2.7 % de la energía.

### La energía de un haz inclinado

Al refractarse, un haz cambia de ancho. Si ilumina un área $S$ del contacto, su
sección es $S\cos j$. La energía que llega cada segundo es el flujo por esa
sección, y al igualar lo que llega con lo que sale resulta

$$
R^2 + \frac{\rho_2\beta_2\cos j_2}{\rho_1\beta_1\cos j_1}T^2 = 1. \tag{5}
$$

**Ejemplo.** En el mismo contacto, con $j_1 = 30°$, (3) da $j_2 = 36.1°$. Los
productos $\rho\beta\cos j$ son 9.46 y 12.26. Entonces $R = -0.129$ y $T =
0.871$. Se refleja el 1.7 % y pasa el 98.3 %.

### P y SV

Aquí hay cuatro ondas y cuatro condiciones: dos desplazamientos y dos
tracciones. El sistema se llama **ecuaciones de Zoeppritz** y se resuelve con la
computadora. Con incidencia vertical se simplifica: una P vertical no arrastra
el contacto de lado, no produce S y cumple (4) con $Z = \rho\alpha$.

**Ejemplo.** En el fondo del mar, el agua tiene $\alpha = 1.5$ km/s y densidad
1.0 g/cm³. La roca, 5.0 km/s y 3.0 g/cm³. Las impedancias son 1.5 y 15, y $R =
-0.82$. Se refleja el 67 % de la energía. El fondo del mar es un espejo mucho
mejor que la base de la corteza.

## Reflexión total

Si $\beta_2 > \beta_1$, el rayo transmitido se aleja de la vertical. Al aumentar
$j_1$, llega un momento en que sale horizontal, con $\text{sen}\,j_2 = 1$. De
(3),

$$
\text{sen}\,j_c = \frac{\beta_1}{\beta_2}. \tag{6}
$$

Es el **ángulo crítico**. En la base de la corteza del ejemplo, $j_c = 58.0°$.

{{< svg src="coeficiente.typ" alt="Gráfica del módulo de R contra el ángulo de incidencia. Empieza en 0.16, baja a cero cerca de 48 grados, sube hasta 1 en 58 grados y se queda en 1." caption="Módulo del coeficiente de reflexión de SH en la base de la corteza del ejemplo." >}}

¿Y más allá? La ley de Snell pediría un seno mayor que 1. Ningún ángulo lo
tiene, pero las ecuaciones siguen valiendo. Mira la lentitud vertical en el
segundo medio. De (2), $\eta_2^2 = 1/\beta_2^2 - p^2$, que ahora es negativo. Su
raíz es imaginaria:

$$
\eta_2 = -i\gamma, \qquad \gamma = \sqrt{p^2 - \frac{1}{\beta_2^2}}.
$$

Se elige el signo menos para que la onda no crezca sin límite hacia abajo. Al
ponerlo en la onda transmitida, el exponente deja de oscilar y decae:

$$
e^{-i\omega\eta_2z} = e^{-\omega\gamma z} = e^{-z/\delta}, \qquad \delta = \frac{1}{\omega\sqrt{p^2 - 1/\beta_2^2}}. \tag{7}
$$

Es una onda **evanescente**. Avanza a lo largo del contacto y se apaga a una
profundidad del orden de $\delta$. No lleva energía hacia abajo.

El coeficiente también se vuelve complejo. Con $a = \mu_1\eta_1$ y $b =
\mu_2\gamma$,

$$
R = \frac{a + ib}{a - ib} = e^{2i\varepsilon}, \qquad \tan\varepsilon = \frac{b}{a}. \tag{8}
$$

El número de arriba y el de abajo tienen el mismo módulo, así que $|R| = 1$ y
vuelve toda la energía. Pero la onda reflejada sale con un adelanto de fase
$2\varepsilon$, que depende del ángulo. El pulso cambia de forma. Este adelanto
volverá en las [ondas de
Love]({{< relref "/apuntes/sismología/5-ondas-superficiales" >}}).

La energía de (5) y la reflexión total tienen una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/WaveReflection.lean),
revisada por computadora.

No confundas la onda evanescente con la **onda de cabeza**. Esta nace en el
ángulo crítico, viaja por el medio rápido y vuelve a la superficie. Es la base
de la [exploración por
refracción]({{< relref "/apuntes/sismología/7-refracción-y-reflexión" >}}).

### Una capa lenta guarda la onda

Si una capa lenta está entre dos rápidas, los rayos muy inclinados se reflejan
por completo arriba y abajo, y no salen. La capa es una **guía de ondas**. En el
océano, el sonido va más lento a cerca de 1 km de profundidad. Por ese canal, el
ruido de un sismo submarino cruza miles de kilómetros. Los sismólogos llaman
**onda T** a esa llegada.

## Hasta dónde sirven los rayos

Un rayo no tiene grosor. Una onda sí: siente la roca en una zona de un ancho
comparable a su longitud. Los rayos funcionan cuando las capas y los objetos son
mucho más grandes que $\Lambda$.

El **principio de Huygens** explica qué pasa si no. Cada punto de un frente
emite una onda pequeña, y el frente siguiente es la envolvente de todas. Si un
obstáculo tapa parte del frente, los puntos del borde siguen emitiendo y la onda
entra en la sombra. Eso es la **difracción**.

Por lo mismo, un cuerpo pequeño y lento es difícil de ver. La onda que lo rodea
llega antes que la que lo cruza, y el frente se cierra detrás. Uno rápido
adelanta la llegada y se nota más.

**Ejemplo.** Una P de 1 Hz a 8 km/s tiene $\Lambda = 8$ km. Con ella no se
distingue bien un cuerpo de 2 km. Con ondas de 20 Hz, $\Lambda = 0.4$ km y sí.

## Preguntas

**1.** Una SH llega con 60° a un contacto entre $\beta_1 = 3$ y $\beta_2 = 4$
km/s. ¿A qué profundidad la amplitud en el segundo medio cae a $1/e$, para 1 Hz
y para 0.1 Hz?

{{< details "Solución" >}}

El ángulo crítico es 48.6°, así que hay reflexión total. Con $p =
\text{sen}\,60°/3 = 0.2887$ s/km, (7) da $\delta = 1.10$ km para 1 Hz y 11.0 km
para 0.1 Hz. Una onda de periodo largo siente más abajo.

{{< /details >}}

**2.** En la figura, $R$ pasa por cero cerca de 48°. ¿Qué significa?

{{< details "Solución" >}}

A ese ángulo $\rho_1\beta_1\cos j_1 = \rho_2\beta_2\cos j_2$ y toda la energía
pasa. El medio de abajo tiene más impedancia, pero su rayo está más inclinado, y
los dos efectos se compensan. A los dos lados de ese ángulo $R$ tiene signos
distintos.

{{< /details >}}

**3.** Un rayo S baja por una capa de 3 km/s con 40° y llega a otra de 5 km/s.
¿Pasa? ¿Y si entre las dos hay una capa de 4 km/s?

{{< details "Solución" >}}

No pasa. $p = \text{sen}\,40°/3 = 0.2143$ s/km y $5p = 1.07$, mayor que 1. Con
la capa intermedia, $4p = 0.857$: el rayo entra en ella con 59.0°. Pero $p$ no
cambió, así que en la de 5 km/s sigue sin pasar. Lo que hay en medio no importa.

{{< /details >}}

**4.** Una onda sube desde roca dura hacia capas cada vez más lentas. ¿Con qué
ángulo llega a la superficie? ¿En qué componentes esperas ver la P y la S?

{{< details "Solución" >}}

Cada capa más lenta acerca el rayo a la vertical, y llega casi vertical. La P
mueve el suelo a lo largo del rayo y se ve sobre todo en el vertical. La S lo
mueve de lado y se ve en los dos horizontales.

{{< /details >}}
