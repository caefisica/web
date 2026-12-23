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
weight: 80
types: ["física"]
---

Hasta aquí la Tierra era isótropa y elástica. No es ninguna de las dos, y las
diferencias informan: la anisotropía muestra hacia dónde fluye el manto y la
atenuación, dónde está caliente. Este capítulo sigue las clases 30 a 34.

## De dónde sale la anisotropía

En un material **anisótropo** la velocidad depende de la dirección en que viaja
la onda y de la dirección en que mueve la roca. Anisótropo no es lo mismo que
heterogéneo, que significa distinto de un lugar a otro.

- **Por los cristales.** El olivino es rápido a lo largo de un eje. Cuando el
  manto fluye, los granos se orientan y sus ejes rápidos apuntan más o menos en
  la dirección del flujo.
- **Por la forma.** Capas delgadas o grietas alineadas hacen que la onda vaya
  distinto a lo largo y a través.

**Ejemplo.** En un cristal de olivino la P va de 7.72 a 9.89 km/s según la
dirección. La diferencia es el 24.6 % del promedio. En una roca los granos no
están del todo alineados y el efecto es de pocos por ciento.

La ley de Hooke general, $\sigma_{ij} = c_{ijkl}e_{kl}$, tiene hasta 21
constantes independientes. Con un eje de simetría vertical quedan cinco, y las
SH horizontales van a distinta velocidad que las SV. Las ondas de Love sienten
las primeras y las de Rayleigh, sobre todo las segundas. En muchas zonas ningún
modelo isótropo explica las dos a la vez.

## Una S se parte en dos

Una S que entra a un medio anisótropo se separa en dos ondas perpendiculares,
una rápida y una lenta. Al salir, la lenta lleva un retraso $\delta t$ que ya no
se pierde.

La mejor onda para verlo es SKS. Cruza el núcleo como P, así que sale de él solo
con movimiento radial $s(t)$. Si el eje rápido hace un ángulo $\varphi$ con el
radial, la estación registra

$$
\begin{aligned}
R(t) &= s(t)\cos^2\varphi + s(t - \delta t)\,\text{sen}^2\varphi,\\
T(t) &= \tfrac{1}{2}\left[s(t) - s(t - \delta t)\right]\text{sen}\,2\varphi.
\end{aligned} \tag{1}
$$

Energía en $T$ delata la anisotropía. Para medirla se prueban pares $(\varphi,
\delta t)$ y se elige el que, al deshacer la partición, deja $T$ en cero.

{{< svg src="partición.typ" alt="Dos trazas. La radial tiene un pulso grande. La transversal tiene una señal más pequeña con forma de derivada del pulso." caption="Componentes radial y transversal de SKS con $\varphi = 30°$ y un retraso de 1 s, sobre un pulso de unos 8 s." >}}

**Ejemplo.** Una capa de 100 km con 4 % de anisotropía y 4.5 km/s da $\delta t =
0.89$ s. Se suelen medir retrasos cercanos a 1 s, que piden una capa de ese
orden en el manto superior. El dato no dice a qué profundidad está.

## Por qué baja la amplitud

| Causa                    | ¿Se pierde energía elástica? |
| ------------------------ | ---------------------------- |
| Reflexión y transmisión  | No                           |
| Expansión del frente     | No                           |
| Enfoque y desenfoque     | No                           |
| Dispersión en obstáculos | No, se reparte en el tiempo  |
| Atenuación intrínseca    | Sí, pasa a calor             |

La dispersión en obstáculos alarga el registro: la **coda** son ondas que
llegaron por caminos indirectos. En la Luna hay mucha y casi nada de atenuación
intrínseca, y un sismo vibra por más de una hora.

## El factor de calidad

Un oscilador con rozamiento cumple

$$
\ddot u + \frac{\omega_0}{Q}\dot u + \omega_0^2u = 0, \qquad u = A_0e^{-\omega_0t/2Q}\cos\omega t. \tag{2}
$$

Un $Q$ alto significa poca pérdida. En cada ciclo la amplitud baja por el factor
$e^{-\pi/Q}$. La energía va como la amplitud al cuadrado y decae el doble de
rápido.

**Ejemplo.** Dos picos seguidos están en razón 0.97. Entonces $Q =
\pi/\ln(1/0.97) = 103$.

Para una onda que viaja, el tiempo es $x/c$:

$$
A(x) = A_0e^{-\pi fx/cQ}. \tag{3}
$$

**Ejemplo.** Una P recorre 1000 km a 8 km/s con $Q = 500$. A 1 Hz queda el 45.6
% de la amplitud y a 5 Hz, el 2.0 %. La Tierra filtra las frecuencias altas.

Cuando $Q$ cambia en el camino se suma $t^\ast = \int dt/Q$, y la amplitud queda
multiplicada por $e^{-\pi ft^\ast}$. En sismos lejanos $t^\ast$ es cerca de 1 s
para la P y 4 s para la S.

{{< svg src="atenuación.typ" alt="Fracción de la amplitud que queda contra la frecuencia, de 0 a 1 hertz. Con t estrella de 1 segundo baja despacio hasta 0,04. Con 4 segundos es casi cero desde 0,4 hertz." caption="Amplitud que queda después del viaje. La S lejana pierde casi todo lo que pasa de 0.3 Hz." >}}

La pérdida viene casi toda del corte y casi nada de la compresión. En un sólido
de Poisson, $Q_\alpha\approx\frac{9}{4}Q_\beta$: si $Q_\beta = 200$, $Q_\alpha =
450$.

### La velocidad también cambia

Una onda que se atenúa tiene que dispersarse. Si no, parte de ella llegaría
antes de lo posible. Para $Q$ constante,

$$
c(\omega) = c_0\left[1 + \frac{1}{\pi Q}\ln\frac{\omega}{\omega_0}\right]. \tag{4}
$$

**Ejemplo.** Con $Q = 200$, una onda de 100 s va 0.73 % más lento que una de 1
s. Por eso los modos normales dan velocidades algo menores que las ondas P y S
de periodo corto.

## La atenuación en la Tierra

$Q$ cae rápido cuando la temperatura se acerca a la de fusión. Es más sensible
al calor que la velocidad.

- **Corteza.** La parte superior, con grietas y fluidos, atenúa más. Una corteza
  vieja y fría atenúa poco.
- **Astenosfera.** Tiene el $Q$ más bajo del manto.
- **Manto inferior.** $Q$ sube a varios cientos.
- **Núcleo externo.** Casi no atenúa.
- **Núcleo interno.** Atenúa bastante, aunque es sólido.

## Preguntas

**1.** En (1), ¿para qué ángulos $T(t) = 0$ aunque haya anisotropía?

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

Compara dos estaciones en la misma dirección. El espectro de la fuente es el
mismo y se cancela en el cociente:

$$
\ln\frac{A_1}{A_2} = \text{constante} - \pi f(t_1^\ast - t_2^\ast).
$$

La pendiente contra $f$ da la diferencia de $t^\ast$.

{{< /details >}}
