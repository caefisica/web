---
title: "Modos normales de la Tierra"
description:
  "Un sismo grande hace vibrar a toda la Tierra. Los periodos de esa vibración
  dicen de qué está hecha."
lead:
  "Un sismo grande hace vibrar a toda la Tierra. Los periodos de esa vibración
  dicen de qué está hecha."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 60
types: ["física"]
---

Dos campanas de la misma forma, una de bronce y otra de acero, suenan distinto.
El tono revela el material sin tocar la campana. Un gran sismo hace sonar a la
Tierra durante días, y con sus tonos se hace lo mismo. Este capítulo sigue las
clases 17 a 19.

## De la cuerda a la esfera

Una [cuerda]({{< relref "/apuntes/sismología/1-ondas-en-una-cuerda" >}}) de
longitud $L$ con los extremos fijos solo vibra con ciertas frecuencias:

$$
u(x, t) = \sum_n A_n\,\text{sen}\frac{n\pi x}{L}\cos\omega_nt, \qquad \omega_n = \frac{n\pi v}{L}. \tag{1}
$$

Tres ideas pasan de la cuerda a la Tierra:

- Las frecuencias dependen solo de la cuerda: de su largo y de $v$.
- Los pesos $A_n$ dependen de dónde y cómo la pulsas. Si la pulsas en un nodo
  del modo $n$, ese modo no suena.
- La suma de modos da la misma onda viajera que rebota en los extremos.

La Tierra no tiene extremos. ¿Qué elige entonces las frecuencias? En la cuerda,
la onda tenía que coincidir consigo misma después de rebotar. En la esfera da la
vuelta completa, y también tiene que coincidir. En profundidad, la condición es
que en la superficie no haya tracción.

## Los dibujos sobre la esfera

En la cuerda, la forma de cada modo era un seno. En una esfera ese papel lo
hacen los **armónicos esféricos**. Con $\theta$ el ángulo desde el polo y $\phi$
la longitud,

$$
Y_l^m = N_{lm}\,P_l^m(\cos\theta)\,e^{im\phi}, \qquad N_{lm} = \left[\frac{2l + 1}{4\pi}\frac{(l - m)!}{(l + m)!}\right]^{1/2}, \tag{2}
$$

para $m\geq0$. La fórmula tiene tres partes:

- $e^{im\phi}$ se repite $m$ veces al dar la vuelta por el ecuador.
- $P_l^m$, un **polinomio de Legendre** asociado, sube y baja de polo a polo.
  Por ejemplo, $P_2^0 = \frac{1}{2}(3\cos^2\theta - 1)$ vale 1 en los polos y
  $-\frac{1}{2}$ en el ecuador.
- $N_{lm}$ solo fija la escala. Algunos libros le añaden un signo.

Los valores negativos de $m$ son los mismos dibujos, recorridos al revés. Cada
modo lleva tres números:

- $l$ cuenta las líneas donde la parte real de $Y_l^m$ es cero, las **líneas
  nodales**.
- $|m|$ dice cuántas de ellas pasan por los polos.
- $n$ dice cómo cambia el movimiento con la profundidad. $n = 0$ es el modo
  fundamental y los demás son sobretonos.

Para cada $l$ hay $2l + 1$ valores de $m$, desde $-l$ hasta $l$.

## Las dos familias

En la superficie hay ondas de Love y de Rayleigh. En los modos hay dos familias
que les corresponden. Se escriben ${}_nT_l$ y ${}_nS_l$.

**Toroidales.** La superficie se tuerce sin subir ni bajar. Son ondas SH y de
Love que se suman. Su desplazamiento, en componentes $(r, \theta, \phi)$, es

$$
\vec T_l^m = \left(0,\ \frac{1}{\text{sen}\,\theta}\frac{\partial Y_l^m}{\partial\phi},\ -\frac{\partial Y_l^m}{\partial\theta}\right). \tag{3}
$$

El primer cero dice que nada se mueve en la vertical. Como son puro corte, no
existen en un líquido y no sienten el núcleo externo.

**Esferoidales.** Tienen movimiento vertical y horizontal. Son ondas P, SV y de
Rayleigh que se suman. Al mover masa hacia arriba y hacia abajo cambian también
la gravedad. Los de $l$ pequeño mueven la Tierra entera. Los fundamentales de
$l$ grande son ondas de Rayleigh y se quedan cerca de la superficie.

{{< svg src="modos.typ" alt="Tres círculos. En el modo 0S0 la Tierra se hincha y se encoge entera. En el modo 0S2 pasa de alargada a achatada. En el modo 0T2 los dos hemisferios giran en sentidos opuestos." caption="Tres modos fundamentales. La deformación está muy exagerada." >}}

| Modo      | Periodo (min) | Movimiento                                           |
| --------- | ------------- | ---------------------------------------------------- |
| ${}_0S_2$ | 53.9          | Pasa de alargada a achatada. Es el más lento medido. |
| ${}_0T_2$ | 44.0          | Los hemisferios giran en sentidos opuestos.          |
| ${}_0S_0$ | 20.5          | Se hincha y se encoge.                               |

Faltan dos en la lista. ${}_0S_1$ movería la Tierra entera de un lado a otro, y
ninguna fuerza interna puede mover su centro de masa. ${}_0T_1$ la haría girar
entera en vaivén, y para eso haría falta un torque de afuera.

## De modos a ondas

Un modo de $l$ grande y $n$ pequeño es una onda superficial que da la vuelta a
la Tierra. Uno esperaría que cupieran $l$ longitudes de onda en la
circunferencia. Cabe media más:

$$
\Lambda = \frac{2\pi a}{l + \frac{1}{2}}, \qquad c = \frac{\Lambda}{T}, \tag{4}
$$

con $a = 6371$ km. Todas las ondas que salen del sismo se juntan en el punto
opuesto de la Tierra, la **antípoda**, y luego otra vez en el sismo. Cada vez
que se juntan, la onda se adelanta un cuarto de ciclo. En una vuelta gana medio
ciclo. Para coincidir consigo misma necesita recorrer media longitud de onda
más.

**Ejemplo.** ${}_0T_{30}$ dura 259.5 s y ${}_2T_{30}$, 151.3 s. Los dos tienen
$\Lambda = 2\pi(6371)/30.5 = 1312$ km. Sus velocidades son 5.06 y 8.67 km/s. El
dibujo en la superficie es el mismo. El segundo va más rápido porque su
movimiento llega más hondo, donde la roca es más rápida.

La suma de modos da un sismograma completo, con difracciones que los rayos no
ven. Funciona mejor para periodos largos, porque hacen falta pocos modos.

## Cada modo se parte

Imagina una Tierra esférica, quieta y con propiedades que solo cambian con la
profundidad. Nada en ella distingue un polo de otro, y los $2l + 1$ modos con el
mismo $n$ y $l$ tienen la misma frecuencia.

La Tierra real gira. Una onda que viaja a favor del giro y otra que va en contra
ya no tardan lo mismo, y las frecuencias se separan. El achatamiento y las
diferencias entre un lugar y otro las separan más.

¿Cuánto registro hace falta para verlo? Dos tonos separados por $\Delta f$ se
desfasan un ciclo entero en un tiempo $1/\Delta f$. Con menos tiempo parecen uno
solo. Los picos de ${}_0S_2$ están a unos 0.0046 mHz
([Häfner y Widmer-Schnidrig, 2013](https://academic.oup.com/gji/article/192/1/285/594606)):
hacen falta unas 60 h.

## Cuánto dura

La roca no es un resorte perfecto y convierte un poco de energía en calor en
cada ciclo. El **factor de calidad** $Q$ mide qué tan poco pierde: en un ciclo
se va una fracción $2\pi/Q$ de la energía.

Un ciclo dura $2\pi/\omega$. La fracción que se pierde por segundo es, entonces,
$\omega/Q$. Una cantidad que pierde siempre la misma fracción decae como una
exponencial:

$$
E = E_0\,e^{-\omega t/Q}, \qquad A = A_0\,e^{-\omega t/2Q}. \tag{5}
$$

El 2 sale de que la energía va como la amplitud al cuadrado. Después de $Q$
ciclos, $\omega t = 2\pi Q$ y queda $e^{-\pi}$ de la amplitud, el 4.3 %.

**Ejemplo.** El modo ${}_0S_2$ tiene $Q\approx510$ y tarda 19 días en bajar al
4.3 %. ${}_0S_0$ casi solo comprime, y comprimir disipa muy poco: tiene
$Q\approx5300$ y tarda 75 días.

## Para qué sirven

Los rayos dan velocidades. Los modos esferoidales sienten además la gravedad, y
con ellos se mide la **densidad**. También confirmaron que el núcleo interno es
sólido: algunos periodos solo se explican si ahí hay rigidez. Y como su periodo
es tan largo, miden bien el tamaño de los sismos más grandes.

## Preguntas

**1.** Halla el desplazamiento de ${}_0T_2^0$ sobre la superficie y dónde es
cero.

{{< details "Solución" >}}

$Y_2^0 = \sqrt{5/4\pi}\,\frac{1}{2}(3\cos^2\theta - 1)$ no depende de $\phi$. De
(3), solo queda

$$
u_\phi\propto-\frac{\partial Y_2^0}{\partial\theta} = 3\sqrt{\frac{5}{4\pi}}\,\text{sen}\,\theta\cos\theta.
$$

Es cero en los polos y en el ecuador, y cambia de signo al cruzarlo: los
hemisferios giran al revés uno del otro.

{{< /details >}}

**2.** Haz lo mismo para ${}_0T_3^0$.

{{< details "Solución" >}}

Con $x = \cos\theta$, $P_3^0 = \frac{1}{2}(5x^3 - 3x)$. Al derivar,

$$
u_\phi\propto\sqrt{\frac{7}{16\pi}}\,\text{sen}\,\theta\,(15\cos^2\theta - 3).
$$

Además de los polos, se anula en $\cos^2\theta = 1/5$, es decir, en $\theta =
63.4°$ y $116.6°$. La franja del ecuador gira al revés que los dos casquetes. Un
modo toroidal con $m = 0$ tiene $l - 1$ de estos círculos.

{{< /details >}}

**3.** Halla la velocidad de fase que corresponde a ${}_0T_2$.

{{< details "Solución" >}}

De (4), $\Lambda = 2\pi(6371)/2.5 = 16012$ km y $c = 16012/(44.0\times60) = 6.1$
km/s. Una onda tan larga siente todo el manto, que es más rápido que la corteza.
Con $l$ tan pequeño, (4) es solo aproximada.

{{< /details >}}

**4.** Un mes después de un gran sismo, ¿qué fracción de la amplitud les queda a
${}_0S_2$ y a ${}_0S_0$?

{{< details "Solución" >}}

De (5), la amplitud es $e^{-\pi t/QT}$. Los productos $QT$ son los 19 y 75 días
del ejemplo. Con $t = 30$ días quedan el 0.7 % y el 29 %. A esas alturas casi
solo suena el modo que hincha y encoge la Tierra.

{{< /details >}}
