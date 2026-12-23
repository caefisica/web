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
weight: 70
types: ["física"]
---

Golpeas el suelo y anotas cuándo tiembla cada receptor de una línea. Con esos
tiempos haces una gráfica: la distancia $x$ en un eje y el tiempo $t$ en el
otro. La gráfica no es un dibujo del subsuelo, pero guarda sus capas. Este
capítulo sigue las clases 20 a 24.

## Una capa sobre un medio rápido

Una capa de espesor $h$ y velocidad $v_0$ está sobre un medio con $v_1 > v_0$.
Hay tres caminos hasta un receptor.

{{< svg src="caminos.typ" alt="Una capa de espesor h sobre un medio más rápido. La onda directa va por la superficie. La reflejada baja, rebota a mitad de camino y sube. La de cabeza baja con el ángulo crítico, avanza por el contacto y sube con el mismo ángulo." caption="Los tres caminos entre la fuente y un receptor." >}}

**La directa** va por la superficie:

$$
t_D = \frac{x}{v_0}.
$$

**La reflejada** rebota en el contacto. El ángulo de ida es igual al de vuelta,
así que rebota a la mitad, en $x/2$. Cada tramo es la hipotenusa de un triángulo
de catetos $x/2$ y $h$:

$$
t_R = \frac{2}{v_0}\sqrt{\frac{x^2}{4} + h^2} \quad\Rightarrow\quad t_R^2 = \frac{x^2}{v_0^2} + \frac{4h^2}{v_0^2}. \tag{1}
$$

Es una hipérbola. En $x = 0$ vale $2h/v_0$, el tiempo de bajar y subir.

**La onda de cabeza** baja, avanza por el medio rápido y vuelve a subir. Recorre
más camino que la directa, pero una parte la hace a mayor velocidad. Es como dar
un rodeo para tomar una autopista.

### ¿Con qué ángulo baja?

Supón que toca el contacto a una distancia horizontal $y$ de la fuente, y que
sube de forma simétrica. El tiempo es

$$
T(y) = \frac{2\sqrt{h^2 + y^2}}{v_0} + \frac{x - 2y}{v_1}.
$$

Por el principio de Fermat, el rayo real tiene $dT/dy = 0$:

$$
\frac{y}{\sqrt{h^2 + y^2}} = \frac{v_0}{v_1}.
$$

El lado izquierdo es el seno del ángulo con la vertical. Es el **ángulo
crítico**, $\text{sen}\,i_c = v_0/v_1$.

### ¿Cuánto tarda?

**Paso 1.** Cada tramo inclinado mide $h/\cos i_c$ y avanza $h\tan i_c$ en
horizontal. Al tramo rápido le queda $x - 2h\tan i_c$:

$$
t_H = \frac{2h}{v_0\cos i_c} + \frac{x - 2h\tan i_c}{v_1}.
$$

**Paso 2.** Separa $x$ y usa $1/v_1 = \text{sen}\,i_c/v_0$ en lo demás:

$$
t_H = \frac{x}{v_1} + \frac{2h}{v_0}\,\frac{1 - \text{sen}^2i_c}{\cos i_c} = \frac{x}{v_1} + \frac{2h\cos i_c}{v_0}.
$$

**Paso 3.** Escribe el coseno con las velocidades, $\cos i_c = \sqrt{1 -
v_0^2/v_1^2}$:

$$
t_H = \frac{x}{v_1} + \tau, \qquad \tau = 2h\sqrt{\frac{1}{v_0^2} - \frac{1}{v_1^2}}. \tag{2}
$$

Es una recta de pendiente $1/v_1$. El **intercepto** $\tau$ es el punto donde
esa recta, prolongada, corta el eje del tiempo. Ninguna onda llega ahí: es solo
una lectura de la gráfica. Con las dos pendientes y $\tau$ tienes $v_0$, $v_1$ y
$h$.

### ¿Cuándo aparece y cuándo gana?

El tramo rápido no puede medir menos que cero. Por eso la onda de cabeza solo
existe desde la **distancia crítica** $x_c = 2h\tan i_c$. Más cerca llegan dos
ondas, no tres.

Gana a la directa desde la **distancia de cruce** $x_d$. Iguala $t_D$ y $t_H$:

$$
x_d\left(\frac{1}{v_0} - \frac{1}{v_1}\right) = 2h\sqrt{\left(\frac{1}{v_0} - \frac{1}{v_1}\right)\left(\frac{1}{v_0} + \frac{1}{v_1}\right)}.
$$

Al despejar,

$$
x_c = 2h\tan i_c, \qquad x_d = 2h\sqrt{\frac{v_1 + v_0}{v_1 - v_0}}. \tag{3}
$$

La razón entre las dos es $x_d/x_c = 1 + v_1/v_0$, siempre mayor que 2. Entre
$x_c$ y $x_d$ la onda de cabeza existe, pero llega después de la directa.

Las fórmulas (2) y (3) tienen una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/HeadWave.lean),
revisada por computadora.

{{< svg src="tiempos.typ" alt="Tiempo contra distancia. La directa sale del origen. La reflejada es una hipérbola que empieza en 11.7 segundos. La onda de cabeza toca la hipérbola en 79 kilómetros y cruza a la directa en 185 kilómetros." caption="Tiempos de llegada para una corteza de 35 km con 6 km/s sobre un manto con 8 km/s." >}}

**Ejemplo.** Para la corteza de la figura, $i_c = 48.6°$, $x_c = 79.4$ km,
$x_d = 185.2$ km y $\tau = 7.72$ s.

Así encontró Mohorovičić la base de la corteza en 1909. Vio dos ondas P en los
registros de un sismo: la $P_g$, directa por la corteza, y la $P_n$, de cabeza
por el manto. Hoy ese contacto se llama **Moho**.

**Ejemplo.** Buscas agua bajo un desierto de la costa con un martillo. La arena
seca va a 400 m/s y la arena con agua, a 1600 m/s. El intercepto es de 29.0 ms.
De (2), $h = 0.0290/\left(2\sqrt{1/400^2 - 1/1600^2}\right) = 6.0$ m. De (3), la
onda de cabeza llega primero desde 15.5 m. Con una línea de 15 m no verías el
agua. Usa una de 40 m.

### Varias capas

Si hay más capas, $p = 1/v_n$ es el mismo en todas, y el paso 2 se repite en
cada una. La onda de cabeza del medio $n$ tiene pendiente $1/v_n$ e intercepto

$$
\tau_n = 2\sum_{j=0}^{n-1}h_j\sqrt{\frac{1}{v_j^2} - \frac{1}{v_n^2}}. \tag{4}
$$

Lee las velocidades de las pendientes. Con $\tau_1$ halla $h_0$. Con $\tau_2$ y
$h_0$ halla $h_1$, y así hacia abajo.

El método tiene dos puntos ciegos, y los dos dañan lo que calculas más abajo:

- **Una capa más lenta que la de encima.** En su techo no hay ángulo crítico y
  no nace ninguna onda de cabeza. No la ves, y las profundidades siguientes
  salen mal.
- **Una capa delgada.** Su onda de cabeza existe, pero puede que nunca llegue
  primero.

**Ejemplo.** Tres medios de 0.5, 1.5 y 3.0 km/s, con $h_0 = 10$ m. La capa del
medio solo llega primero en algún tramo si mide más de 6.7 m. Si mide 3 m y no
la notas, pondrás la roca de 3 km/s a 10.9 m. Está a 13 m.

### Contacto inclinado

El contacto baja con un ángulo $\theta$, su **buzamiento**. Llama $h_d$ a la
distancia de la fuente al contacto, medida perpendicular a él. Un receptor a la
distancia $x$, buzamiento abajo, está a $h_d + x\,\text{sen}\,\theta$ del
contacto.

{{< svg src="buzamiento.typ" alt="Un contacto que baja hacia la derecha con un ángulo theta. La fuente está a la izquierda, cerca del contacto. El receptor está a la derecha, más lejos del contacto. El rayo baja, corre por el contacto y sube." caption="Onda de cabeza en un contacto inclinado. Al ir buzamiento abajo, el tramo de subida se alarga." >}}

Cada metro que te alejas alarga el tramo lento de subida. La onda se atrasa más
de lo que se atrasaría sobre un contacto plano, y parece más lenta. Con el mismo
cálculo de antes, y usando el seno de una suma,

$$
T_d = \frac{x\,\text{sen}(i_c + \theta)}{v_0} + \frac{2h_d\cos i_c}{v_0}.
$$

Al disparar desde el otro extremo $\theta$ cambia de signo. Las pendientes dan
dos velocidades aparentes:

$$
v_d = \frac{v_0}{\text{sen}(i_c + \theta)}, \qquad v_u = \frac{v_0}{\text{sen}(i_c - \theta)}. \tag{5}
$$

$v_u$ es mayor que $v_1$, y ninguna roca del lugar tiene esa velocidad. Con un
solo disparo no sabes si el contacto está inclinado o si $v_1$ es otro. Por eso
se dispara desde los dos extremos.

## Reflexión

La exploración de petróleo y gas usa reflexiones con ángulos menores que el
crítico. De (1), con $t_0 = 2h/v_0$,

$$
t^2 = t_0^2 + \frac{x^2}{v_0^2}. \tag{6}
$$

Si dibujas $t^2$ contra $x^2$ sale una recta. Su pendiente da $v_0$ y su
intercepto, $t_0$. Un receptor justo encima da $t_0$ pero no puede separar $h$
de $v_0$. Para eso hacen falta receptores alejados.

### Varias capas

Un rayo cruza varias capas y rebota en la base de la capa $n$. Llama $\Delta
t_j$ al tiempo de ida en vertical por la capa $j$. Busquemos la curva para $x$
pequeño.

**Paso 1.** En la capa $j$, $\text{sen}\,i_j = pv_j$. Si el ángulo es pequeño,
la tangente es casi igual al seno, y $1/\cos i_j\approx1 + \frac{1}{2}p^2v_j^2$.

**Paso 2.** Suma la distancia y el tiempo de todas las capas, de ida y vuelta.
Con $S = \sum v_j^2\Delta t_j$,

$$
x\approx2pS, \qquad t\approx t_n + p^2S, \qquad t_n = 2\sum\Delta t_j.
$$

**Paso 3.** Eleva $t$ al cuadrado, deja fuera $p^4$ y cambia $p$ por $x/2S$:

$$
t^2\approx t_n^2 + \frac{x^2}{\bar V_n^2}, \qquad \bar V_n^2 = \frac{\sum v_j^2\,\Delta t_j}{\sum\Delta t_j}. \tag{7}
$$

Es la misma forma que (6). $\bar V_n$ es la **velocidad cuadrática media**. Es
un promedio de todo lo que hay encima, no la velocidad de una capa.

Para hallar la de una capa, escribe (7) como $\bar V_n^2t_n = 2\sum v_j^2\Delta
t_j$. Resta lo mismo para el reflector anterior. Solo queda la capa $n$. Es la
**fórmula de Dix**:

$$
v_n^2 = \frac{\bar V_n^2t_n - \bar V_{n-1}^2t_{n-1}}{t_n - t_{n-1}}. \tag{8}
$$

**Ejemplo.** Un reflector está en $t = 1.0$ s con $\bar V = 2.0$ km/s, y el
siguiente, en 1.8 s con 2.5 km/s. Entre ellos la velocidad es 3.01 km/s. Los 0.8
s son de ida y vuelta, así que la capa mide $3.01(0.8)/2 = 1.20$ km.

### Apilar

Una reflexión es débil y el registro tiene ruido. El registro de un receptor se
llama **traza**. Con muchas fuentes y receptores se juntan las trazas que
comparten el **punto medio**, porque rebotan casi en el mismo lugar.

1. Elige una velocidad $V$.
2. A cada traza réstale el retraso por su distancia, $\sqrt{x^2/V^2 + t_0^2} -
   t_0$.
3. Suma las trazas.
4. Repite con otras $V$ y quédate con la que da la suma más fuerte.

Las reflexiones quedan alineadas: con $N$ trazas crecen $N$ veces. El ruido al
azar crece solo $\sqrt N$ veces. Con 100 trazas la señal mejora 10 veces frente
al ruido. La $V$ elegida se aproxima a $\bar V$ y sirve para usar la fórmula de
Dix.

### Quitar la fuente

Una fuente real no es un pico, sino una onda corta. Cada reflector devuelve una
copia de ella, y la traza es la suma de las copias.

**Ejemplo.** La fuente es $(1, -0.5)$. Hay un reflector de tamaño 1 y otro de
0.4, dos muestras después. Las copias son $(1, -0.5, 0, 0)$ y $(0, 0, 0.4,
-0.2)$, y la traza es $(1, -0.5, 0.4, -0.2)$. Parece que hubiera cuatro
reflectores.

Esa suma de copias se llama **convolución**. Con $w(t)$ la fuente y $r(t)$ los
reflectores,

$$
s = w * r, \qquad S(\omega) = W(\omega)R(\omega). \tag{9}
$$

En frecuencias la convolución es un producto. La **deconvolución** divide entre
$W$ para recuperar $r$. Donde $W$ es casi cero, la división amplifica el ruido.
Y no puede devolver frecuencias que la fuente nunca emitió.

## Leer la pendiente

La pendiente de $t(x)$ es el parámetro del rayo, $p = dt/dx$. Cada punto de la
curva es un rayo distinto, con su propio $p$. La recta tangente corta el eje del
tiempo en

$$
\tau(p) = t - px, \qquad \frac{d\tau}{dp} = -x. \tag{10}
$$

Una recta tiene una sola pendiente y un solo intercepto. Por eso, en el plano
$(p, \tau)$, la directa y la onda de cabeza son puntos. La hipérbola de una
reflexión es un cuarto de elipse. Arribos que se cruzan en la gráfica de tiempos
quedan separados aquí.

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
\text{sen}^{-1}(2/4.8) = 24.6°$. La mitad de la suma es $i_c = 29.2°$ y la mitad
de la diferencia, $\theta = 4.6°$. Entonces $v_1 = 2/\text{sen}\,i_c = 4.10$
km/s. El promedio de $v_d$ y $v_u$ da 4.20 km/s y no es exacto.

{{< /details >}}

**3.** ¿Por qué un rebote múltiple no se alinea al apilar, aunque llegue al
mismo tiempo que una reflexión profunda?

{{< details "Solución" >}}

El múltiple rebota dos veces en las capas de arriba, que son lentas. Su $\bar V$
es menor y su hipérbola se curva más. La corrección que aplana la reflexión
profunda no lo aplana.

{{< /details >}}

**4.** ¿Qué tan larga debe ser una línea para que la $P_n$ llegue primero? Usa
6.2 y 8.1 km/s, con una corteza de 30 km en la costa y de 65 km en el Altiplano.

{{< details "Solución" >}}

De (3), $x_d$ es 165 km en la costa y 357 km en el Altiplano. Una corteza gruesa
necesita una línea mucho más larga.

{{< /details >}}

**5.** En el ejemplo de Dix, el segundo $\bar V$ puede tener un error de 2 %.
¿Cuánto cambia la velocidad de la capa?

{{< details "Solución" >}}

Con 2.55 km/s en vez de 2.50, (8) da 3.10 km/s: un 3 % más. La fórmula resta dos
números parecidos, y al restar los errores crecen.

{{< /details >}}
