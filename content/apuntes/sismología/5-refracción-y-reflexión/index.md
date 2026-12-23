---
title: "Refracción y reflexión sísmica"
description:
  "Con una fuente en la superficie y una línea de receptores se miden las
  velocidades y los espesores de las capas."
lead:
  "Con una fuente en la superficie y una línea de receptores se miden las
  velocidades y los espesores de las capas."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 50
types: ["física"]
---

Golpeas el suelo y anotas cuándo tiembla cada receptor de una línea. La gráfica
del tiempo contra la distancia guarda las capas de abajo. Este capítulo sigue
las clases 20 a 24.

## Una capa sobre un medio rápido

Una capa de espesor $h$ y velocidad $v_0$ está sobre un medio con $v_1 > v_0$. A
un receptor a la distancia $x$ llegan tres ondas:

$$
t_D = \frac{x}{v_0}, \qquad t_R = \sqrt{\frac{x^2}{v_0^2} + \frac{4h^2}{v_0^2}}, \qquad t_H = \frac{x}{v_1} + \tau, \tag{1}
$$

$$
\tau = 2h\sqrt{\frac{1}{v_0^2} - \frac{1}{v_1^2}}. \tag{2}
$$

- La **directa** va por la superficie. Es una recta de pendiente $1/v_0$.
- La **reflejada** rebota en el contacto. Es una hipérbola.
- La **onda de cabeza** baja con el ángulo crítico $\text{sen}\,i_c = v_0/v_1$,
  avanza por el medio rápido y sube con el mismo ángulo. Es una recta de
  pendiente $1/v_1$.

{{< svg src="tiempos.typ" alt="Tiempo contra distancia. La directa sale del origen. La reflejada es una hipérbola que empieza en 11,7 segundos. La onda de cabeza toca la hipérbola en 79 kilómetros y cruza a la directa en 185 kilómetros." caption="Tiempos de llegada para una corteza de 35 km con 6 km/s sobre un manto con 8 km/s." >}}

La onda de cabeza aparece desde la distancia crítica $x_c$ y llega primero desde
la distancia de cruce $x_d$:

$$
x_c = 2h\tan i_c, \qquad x_d = 2h\sqrt{\frac{v_1 + v_0}{v_1 - v_0}}. \tag{3}
$$

**Ejemplo.** Para la corteza de la figura, $i_c = 48.6°$, $x_c = 79.4$ km,
$x_d = 185.2$ km y $\tau = 7.72$ s.

Así encontró Mohorovičić la base de la corteza en 1909. Vio dos ondas P en los
registros de un sismo: la $P_g$, directa por la corteza, y la $P_n$, de cabeza
por el manto. Hoy ese contacto se llama **Moho**.

### Varias capas

La onda de cabeza del medio $n$ tiene pendiente $1/v_n$ e intercepto

$$
\tau_n = 2\sum_{j=0}^{n-1}h_j\sqrt{\frac{1}{v_j^2} - \frac{1}{v_n^2}}. \tag{4}
$$

Lee las velocidades de las pendientes y despeja los espesores de arriba hacia
abajo. El método tiene dos puntos ciegos. Una capa más lenta que la de encima no
produce onda de cabeza. Una capa muy delgada la produce, pero nunca llega
primero.

### Contacto inclinado

Si el contacto tiene un buzamiento $\theta$, la pendiente de la onda de cabeza
da una velocidad aparente. Al disparar buzamiento abajo sale $v_d$ y al disparar
buzamiento arriba, $v_u$:

$$
v_d = \frac{v_0}{\text{sen}(i_c + \theta)}, \qquad v_u = \frac{v_0}{\text{sen}(i_c - \theta)}. \tag{5}
$$

Un solo disparo no distingue un contacto inclinado de otro valor de $v_1$. Por
eso se dispara desde los dos extremos.

## Reflexión

La exploración de petróleo y gas usa reflexiones casi verticales. Eleva $t_R$ al
cuadrado:

$$
t^2 = t_0^2 + \frac{x^2}{v_0^2}, \qquad t_0 = \frac{2h}{v_0}. \tag{6}
$$

Con varias capas la forma se conserva para $x$ pequeño, con la velocidad
cuadrática media $\bar V_n$ en lugar de $v_0$:

$$
\bar V_n^2 = \frac{\sum v_j^2\,\Delta t_j}{\sum\Delta t_j}, \tag{7}
$$

donde $\Delta t_j$ es el tiempo vertical en la capa $j$. Si conoces $\bar V$ y
$t_0$ para dos reflectores seguidos, la velocidad entre ellos sale de la
**fórmula de Dix**:

$$
v_n^2 = \frac{\bar V_n^2t_n - \bar V_{n-1}^2t_{n-1}}{t_n - t_{n-1}}. \tag{8}
$$

**Ejemplo.** Un reflector está en $t_0 = 1.0$ s con $\bar V = 2.0$ km/s, y el
siguiente, en 1.8 s con 2.5 km/s. Entre ellos la velocidad es 3.01 km/s. La capa
mide $3.01(0.8)/2 = 1.20$ km.

### Apilar

Una reflexión es débil y el registro tiene ruido. Con muchas fuentes y
receptores se juntan las trazas que comparten el **punto medio**. A cada una se
le resta el retraso por su distancia, $\sqrt{x^2/\bar V^2 + t_0^2} - t_0$, y
luego se suman. Las reflexiones quedan alineadas y crecen. El ruido, la directa
y los rebotes múltiples no se alinean. La $\bar V$ que da la suma más fuerte es
la velocidad buscada.

### Quitar la fuente

Una fuente real no es un pico, sino una onda corta $w(t)$. La traza es su
convolución con los reflectores $r(t)$:

$$
s = w * r, \qquad S(\omega) = W(\omega)R(\omega). \tag{9}
$$

La **deconvolución** divide entre $W$ para recuperar $r$. Hay que cuidar las
frecuencias donde $W$ es casi cero, porque ahí la división amplifica el ruido.

## Tiempo de intersección y parámetro del rayo

La pendiente de $t(x)$ es el parámetro del rayo, $p = dt/dx$. La tangente corta
el eje del tiempo en

$$
\tau(p) = t - px, \qquad \frac{d\tau}{dp} = -x. \tag{10}
$$

En el plano $(p, \tau)$ la hipérbola de una reflexión es un cuarto de elipse, y
la directa y la onda de cabeza son puntos. Arribos que se cruzan en la gráfica
de tiempos quedan separados aquí.

## Preguntas

**1.** La directa tiene una velocidad de 6 km/s y la onda de cabeza, 8 km/s con
un intercepto de 6 s. Halla el espesor de la capa y la distancia de cruce.

{{< details "Solución" >}}

De (2), $h = 6/\left(2\sqrt{1/36 - 1/64}\right) = 27.2$ km. De (3), $x_d = 144$
km.

{{< /details >}}

**2.** Un perfil da $v_0 = 2$, $v_d = 3.6$ y $v_u = 4.8$ km/s. Halla el
buzamiento y $v_1$.

{{< details "Solución" >}}

De (5), $i_c + \theta = \text{sen}^{-1}(2/3.6) = 33.7°$ e $i_c - \theta =
\text{sen}^{-1}(2/4.8) = 24.6°$. Entonces $\theta = 4.6°$, $i_c = 29.2°$ y
$v_1 = 2/\text{sen}\,i_c = 4.10$ km/s. El promedio de $v_d$ y $v_u$ es 4.20
km/s, que solo se aproxima.

{{< /details >}}

**3.** ¿Por qué un rebote múltiple no se alinea al apilar, aunque llegue al
mismo tiempo que una reflexión profunda?

{{< details "Solución" >}}

El múltiple rebota dos veces en las capas de arriba, que son lentas. Su $\bar V$
es menor y su hipérbola se curva más. La corrección que aplana la reflexión
profunda no lo aplana.

{{< /details >}}
