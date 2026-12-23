---
title: "Anisotropía y atenuación"
description:
  "La velocidad puede depender de la dirección, y la roca convierte en calor
  parte de la onda."
lead:
  "La velocidad puede depender de la dirección, y la roca convierte en calor
  parte de la onda."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 100
types: ["física"]
---

Hasta aquí la roca respondía igual en todas las direcciones y devolvía toda la
energía. No hace ninguna de las dos cosas, y las diferencias informan. La
anisotropía muestra hacia dónde fluye el manto. La atenuación muestra dónde está
caliente. Este capítulo sigue las clases 30 a 34.

## De dónde sale la anisotropía

La madera se raja más fácil a lo largo de la fibra que a través. Una roca
también puede tener una dirección preferida. En un material **anisótropo** la
velocidad depende de hacia dónde viaja la onda y de hacia dónde mueve la roca.
No es lo mismo que **heterogéneo**, que significa distinto de un lugar a otro.

- **Por los cristales.** El olivino es rápido a lo largo de un eje. Si los
  granos apuntan al azar, el efecto se cancela. Cuando el manto fluye, los
  granos se orientan, y sus ejes rápidos suelen apuntar en la dirección del
  flujo.
- **Por la forma.** Capas delgadas o grietas alineadas hacen que la onda vaya
  distinto a lo largo y a través. Para notarlo como anisotropía, la longitud de
  onda debe ser mucho mayor que las capas.

**Ejemplo.** En un cristal de olivino la P va de 7.72 a 9.89 km/s según la
dirección. La diferencia es el 24.6 % del promedio. En una roca los granos no
están del todo alineados y el efecto es de pocos por ciento.

¿Cuántas constantes hacen falta? El esfuerzo y la deformación tienen seis
componentes distintos cada uno. La ley de Hooke general es una tabla de
$6\times6$, y es simétrica porque la energía elástica no distingue el orden.
Quedan 21 constantes. Un material isótropo solo necesita dos.

### Capas horizontales

Con un eje de simetría vertical bastan cinco constantes. Dos son rigideces: $N$
para una S que viaja en horizontal y mueve la roca en horizontal, y $L$ para una
que la mueve en vertical:

$$
v_{SH} = \sqrt{\frac{N}{\rho}}, \qquad v_{SV} = \sqrt{\frac{L}{\rho}}. \tag{1}
$$

Toma capas alternas, delgadas y del mismo espesor, con rigideces $\mu_1$ y
$\mu_2$.

- La SH corta todas las capas por igual, una al lado de otra. Los esfuerzos se
  promedian, y $N = (\mu_1 + \mu_2)/2$.
- La SV las corta una encima de otra. El esfuerzo es el mismo en todas, y la
  capa blanda se deforma más. Se promedian las deformaciones, y $1/L =
  (1/\mu_1 + 1/\mu_2)/2$.

Son como resortes en paralelo y en serie. Al restar,

$$
N - L = \frac{(\mu_1 - \mu_2)^2}{2(\mu_1 + \mu_2)}\geq0.
$$

La SH gana siempre, salvo que las capas sean iguales.

**Ejemplo.** Arena con $\mu = 5.40$ GPa y roca con 16.25 GPa, en capas iguales.
La densidad media es 2500 kg/m³. Entonces $N = 10.8$ y $L = 8.1$ GPa. La SH va a
2.08 km/s y la SV, a 1.80 km/s. Dos materiales isótropos en capas dan una pila
anisótropa.

Las ondas de Love sienten $N$ y las de Rayleigh, sobre todo $L$. En muchas zonas
ningún modelo isótropo explica las dos a la vez.

## Una S se parte en dos

Una S que sube en vertical por esas capas no se parte: sus dos polarizaciones
son horizontales y usan la misma $L$. Otra cosa pasa si el eje rápido está
acostado, como en el olivino que fluye en horizontal. La S se separa en dos
ondas perpendiculares, una rápida y una lenta. Al salir, la lenta lleva un
retraso $\delta t$ que ya no pierde.

La mejor onda para verlo es SKS. Cruza el núcleo como P, así que sale de él solo
con movimiento radial. Si algo aparece en el componente transversal, lo puso el
manto.

{{< svg src="proyección.typ" alt="Dos pares de ejes. El movimiento s apunta en la dirección radial. El eje rápido está girado un ángulo fi. Sobre el eje rápido, s se proyecta como s coseno de fi. Sobre el lento, como menos s seno de fi." caption="El movimiento radial se reparte entre el eje rápido y el lento." >}}

**Paso 1: reparte.** El movimiento radial es $s(t)$ y el eje rápido hace un
ángulo $\varphi$ con él. La parte rápida es $s\cos\varphi$ y la lenta,
$-s\,\text{sen}\,\varphi$.

**Paso 2: retrasa.** La parte lenta llega $\delta t$ después: es $-s(t - \delta
t)\,\text{sen}\,\varphi$.

**Paso 3: vuelve a proyectar** cada parte sobre las direcciones radial y
transversal, y suma:

$$
\begin{aligned}
R(t) &= s(t)\cos^2\varphi + s(t - \delta t)\,\text{sen}^2\varphi,\\
T(t) &= \tfrac{1}{2}\left[s(t) - s(t - \delta t)\right]\text{sen}\,2\varphi.
\end{aligned} \tag{2}
$$

Comprueba: con $\delta t = 0$ queda $R = s$ y $T = 0$. Con un retraso corto, el
corchete es casi $\delta t\,\dot s$. Por eso $T$ se parece a la derivada de $R$.

{{< svg src="partición.typ" alt="Dos trazas. La radial tiene un pulso grande. La transversal tiene una señal más pequeña con forma de derivada del pulso." caption="Componentes radial y transversal de SKS con $\varphi = 30°$ y un retraso de 1 s, sobre un pulso de unos 8 s." >}}

No se ven dos pulsos, porque el retraso es mucho menor que el pulso. Para medir
se prueban pares $(\varphi, \delta t)$, se deshace la partición con cada uno y
se elige el que deja menos energía en $T$.

El retraso es la diferencia de tiempos en una capa de espesor $h$. Si $k$ es la
diferencia de velocidades entre la media,

$$
\delta t\approx\frac{h}{\bar v}\,k.
$$

**Ejemplo.** Una capa de 100 km con 4 % de anisotropía y 4.5 km/s da $\delta t =
0.89$ s. Se suelen medir retrasos cercanos a 1 s. Una capa de 50 km con 8 %
daría lo mismo. El dato no separa el espesor de la intensidad, y tampoco dice a
qué profundidad está.

## Por qué baja la amplitud

| Causa                   | ¿Se pierde energía elástica? |
| ----------------------- | ---------------------------- |
| Reflexión y transmisión | No                           |
| Expansión del frente    | No                           |
| Enfoque y desenfoque    | No                           |
| Esparcimiento           | No, se reparte en el tiempo  |
| Atenuación intrínseca   | Sí, pasa a calor             |

El **esparcimiento** ocurre cuando la onda choca con obstáculos de un tamaño
parecido a su longitud de onda y sale en todas direcciones. Alarga el registro:
la **coda** son ondas que llegaron por caminos indirectos. En la Luna hay mucho
esparcimiento y casi nada de atenuación intrínseca, y un sismo se registra por
más de una hora.

## El factor de calidad

Un columpio que dejas de empujar pierde altura en cada vaivén. Es un oscilador
con rozamiento:

$$
\ddot u + \frac{\omega_0}{Q}\dot u + \omega_0^2u = 0.
$$

Prueba $u = e^{st}$. Queda $s^2 + (\omega_0/Q)s + \omega_0^2 = 0$, una ecuación
de segundo grado. Su solución tiene una parte real, que apaga, y una imaginaria,
que oscila:

$$
u = A_0e^{-\omega_0t/2Q}\cos\omega t, \qquad \omega = \omega_0\sqrt{1 - \frac{1}{4Q^2}}. \tag{3}
$$

En la roca $Q$ es de decenas o cientos, y $\omega\approx\omega_0$. Un $Q$
**alto** significa **poca** pérdida. En un ciclo pasa un tiempo $2\pi/\omega_0$
y la amplitud queda multiplicada por $e^{-\pi/Q}$. La energía va como la
amplitud al cuadrado y decae el doble de rápido.

**Ejemplo.** Dos picos seguidos están en razón 0.97. Entonces $Q =
\pi/\ln(1/0.97) = 103$.

Ahora sigue una cresta que viaja. Cuando está en $x$ lleva un tiempo $x/c$
viajando. Pon ese tiempo en (3), con $\omega = 2\pi f$:

$$
A(x) = A_0e^{-\pi fx/cQ}. \tag{4}
$$

La pérdida es por ciclo. Una frecuencia alta da más ciclos en el mismo camino y
pierde más.

**Ejemplo.** Una P recorre 1000 km a 8 km/s con $Q = 500$. A 1 Hz queda el 45.6
% de la amplitud y a 5 Hz, el 2.0 %. Aparte está la expansión del frente, que
afecta igual a todas las frecuencias.

### Cuando la roca cambia en el camino

En cada tramo la amplitud se multiplica por $e^{-\pi f\Delta t_i/Q_i}$. Al
multiplicar exponenciales se suman los exponentes. Lo que se suma es

$$
t^\ast = \sum\frac{\Delta t_i}{Q_i}\to\int\frac{dt}{Q}, \qquad A = A_0e^{-\pi ft^\ast}. \tag{5}
$$

$t^\ast$ tiene unidades de segundos, pero no es un tiempo de viaje. Es el tiempo
que pasa en cada zona, dividido entre su $Q$. En sismos lejanos, con periodos
largos, es cerca de 1 s para la P y 4 s para la S.

{{< svg src="atenuación.typ" alt="Fracción de la amplitud que queda contra la frecuencia, de 0 a 1 hertz. Con t estrella de 1 segundo baja despacio hasta 0.04. Con 4 segundos es casi cero desde 0.4 hertz." caption="Amplitud que queda después del viaje. La S lejana pierde casi todo lo que pasa de 0.3 Hz." >}}

¿Por qué pierde más la S? La pérdida viene casi toda del corte y casi nada de la
compresión. La S es puro corte. En la P, el corte aporta $\frac{4}{3}\mu$ de un
total de $K + \frac{4}{3}\mu$. En un sólido de Poisson esa parte es
$\frac{4}{9}$, y $Q_\alpha\approx\frac{9}{4}Q_\beta$. Si $Q_\beta = 200$,
$Q_\alpha = 450$.

### La velocidad también cambia

La atenuación quita las frecuencias altas y ensancha el pulso. Si todas las
frecuencias viajaran igual, se ensancharía hacia los dos lados. Una parte
llegaría antes de lo que permite la velocidad de la onda, y eso es imposible.
Para evitarlo, las frecuencias bajas tienen que ir más lento. Cuando $Q$ no
depende de la frecuencia,

$$
c(\omega) = c_0\left[1 + \frac{1}{\pi Q}\ln\frac{\omega}{\omega_0}\right], \tag{6}
$$

con $c_0$ la velocidad a la frecuencia $\omega_0$. Aquí no la deducimos.
Comprueba dos cosas: si $Q$ es enorme no hay dispersión, y si $\omega <
\omega_0$ la velocidad es menor.

**Ejemplo.** Con $Q = 200$, una onda de 100 s va 0.73 % más lento que una de 1
s. Por eso los modos normales dan velocidades algo menores que las ondas P y S
de periodo corto.

## La atenuación en la Tierra

$Q$ cae rápido cuando la temperatura se acerca a la de fusión. Es más sensible
al calor que la velocidad.

- **Corteza.** La parte superior, con grietas y fluidos, atenúa más. Una corteza
  vieja y fría atenúa poco.
- **Astenosfera.** Tiene el $Q$ más bajo del manto. Una placa fría que la cruza
  tiene un $Q$ mucho más alto.
- **Manto inferior.** $Q$ sube a varios cientos.
- **Núcleo externo.** Casi no atenúa. La pérdida viene del corte, y un líquido
  no resiste el corte.
- **Núcleo interno.** Es sólido y atenúa bastante, porque está cerca de su punto
  de fusión.

## Preguntas

**1.** En (2), ¿para qué ángulos $T(t) = 0$ aunque haya anisotropía?

{{< details "Solución" >}}

Para $\varphi = 0$ y $90°$. La onda ya vibra a lo largo de uno de los dos ejes y
no se parte. Para no confundirlo con un medio isótropo se usan sismos de varias
direcciones.

{{< /details >}}

**2.** Para la S con $t^\ast = 4$ s, compara la amplitud que queda a 1 Hz y a
0.05 Hz.

{{< details "Solución" >}}

$e^{-4\pi} = 3.5\times10^{-6}$ a 1 Hz y $e^{-0.2\pi} = 0.53$ a 0.05 Hz. Por eso
las S lejanas se estudian con periodos largos.

{{< /details >}}

**3.** ¿Cómo separas el efecto de $Q$ del tamaño del sismo?

{{< details "Solución" >}}

Compara dos estaciones en la misma dirección, con el mismo instrumento y sobre
un suelo parecido. El espectro de la fuente es el mismo y se cancela en el
cociente:

$$
\ln\frac{A_1}{A_2} = \text{constante} - \pi f(t_1^\ast - t_2^\ast).
$$

Si $Q$ no depende de la frecuencia sale una recta. Su pendiente da la diferencia
de $t^\ast$.

{{< /details >}}

**4.** Un columpio baja de 30 a 15 cm de amplitud en 12 vaivenes. Halla su $Q$.

{{< details "Solución" >}}

En 12 ciclos la amplitud se multiplica por $e^{-12\pi/Q} = 1/2$. Entonces $Q =
12\pi/\ln2 = 54$.

{{< /details >}}

**5.** Una S va de Lima a Arequipa, 765 km, por una corteza de 3.5 km/s y $Q =
400$. ¿Qué fracción queda a 0.1 y a 1 Hz?

{{< details "Solución" >}}

Tarda 219 s, así que $t^\ast = 219/400 = 0.55$ s. De (5) queda el 84 % a 0.1 Hz
y el 18 % a 1 Hz. Lejos del sismo el movimiento se siente lento.

{{< /details >}}
