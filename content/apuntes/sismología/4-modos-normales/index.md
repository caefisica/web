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
weight: 40
types: ["física"]
---

Dos campanas de la misma forma, una de bronce y otra de acero, suenan distinto.
El tono revela el material sin tocar la campana. Un gran sismo hace sonar a la
Tierra durante días, y con sus tonos se hace lo mismo. Este capítulo sigue las
clases 17 a 19.

## La cuerda

Una cuerda de longitud $L$ con los extremos fijos solo vibra con ciertas
frecuencias:

$$
u(x, t) = \sum_n A_n\,\text{sen}\frac{n\pi x}{L}\cos\omega_nt, \qquad \omega_n = \frac{n\pi v}{L}. \tag{1}
$$

Dos cosas pasan también en la Tierra. Las frecuencias dependen solo de la
cuerda. Los pesos $A_n$ dependen de dónde y cómo la golpeas: un golpe en un nodo
del modo $n$ no lo excita. La suma de modos da la misma onda viajera que rebota
en los extremos.

## La esfera

En una esfera los senos se reemplazan por **armónicos esféricos**, con $\theta$
el ángulo desde el polo y $\phi$ el azimut:

$$
Y_l^m = (-1)^m\left[\frac{2l + 1}{4\pi}\frac{(l - m)!}{(l + m)!}\right]^{1/2}P_l^m(\cos\theta)\,e^{im\phi}, \qquad -l\leq m\leq l. \tag{2}
$$

Cada modo lleva tres números:

- $l$ cuenta las líneas nodales de $Y_l^m$ sobre la superficie.
- $m$ dice cuántas de ellas pasan por los polos.
- $n$ es el sobretono. $n = 0$ es el modo fundamental.

Hay dos familias. Se escriben ${}_nT_l$ y ${}_nS_l$.

**Toroidales.** La superficie se tuerce sin subir ni bajar. Son ondas SH y de
Love que se suman:

$$
\vec T_l^m = \left(0,\ \frac{1}{\text{sen}\,\theta}\frac{\partial Y_l^m}{\partial\phi},\ -\frac{\partial Y_l^m}{\partial\theta}\right), \tag{3}
$$

en componentes $(r, \theta, \phi)$. No existen en un líquido, así que no sienten
el núcleo externo.

**Esferoidales.** Tienen movimiento radial y horizontal. Son ondas P, SV y de
Rayleigh. Cambian el campo de gravedad y llegan hasta el centro.

{{< svg src="modos.typ" alt="Tres círculos. En el modo 0S0 la Tierra se hincha y se encoge entera. En el modo 0S2 pasa de alargada a achatada. En el modo 0T2 los dos hemisferios giran en sentidos opuestos." caption="Tres modos fundamentales. En la Tierra el movimiento es de fracciones de milímetro a centímetros." >}}

| Modo      | Periodo (min) | Movimiento                                    |
| --------- | ------------- | --------------------------------------------- |
| ${}_0S_2$ | 53.9          | Pasa de alargada a achatada. Es el más lento. |
| ${}_0T_2$ | 44.2          | Los hemisferios giran en sentidos opuestos.   |
| ${}_0S_0$ | 20.5          | Se hincha y se encoge.                        |

No hay ${}_0S_1$: movería el centro de masa de toda la Tierra, y ninguna fuerza
interna puede hacerlo. Tampoco hay ${}_0T_1$, que cambiaría el momento angular.

## De modos a ondas

Para $l$ grande, un modo es una onda superficial que da la vuelta a la Tierra y
cierra en fase consigo misma. Su longitud de onda y su velocidad son

$$
\Lambda = \frac{2\pi a}{l + \frac{1}{2}}, \qquad c = \frac{\Lambda}{T}, \tag{4}
$$

con $a = 6371$ km. La suma de modos da un sismograma completo, con difracciones
que los rayos no ven. Funciona mejor para periodos largos, porque hacen falta
pocos modos.

## Cada modo se parte

Los $2l + 1$ modos con el mismo $n$ y $l$ tendrían una sola frecuencia en una
Tierra esférica, quieta e isótropa. La Tierra gira, está achatada y no es igual
en todas partes, así que las frecuencias se separan un poco. Para distinguir dos
picos separados por $\Delta f$ se necesita un registro que dure al menos
$1/\Delta f$. Los picos de ${}_0S_2$ están a unos 0.0047 mHz: hacen falta unas
59 h.

## Cuánto dura

La roca disipa energía. La amplitud de un modo decae como

$$
e^{-\omega t/2Q}. \tag{5}
$$

Después de $Q$ ciclos queda $e^{-\pi}$, el 4.3 %.

**Ejemplo.** El modo ${}_0S_2$ tiene $Q\approx510$ y tarda 19 días en bajar al
4.3 %. ${}_0S_0$ casi solo comprime, y comprimir disipa muy poco: tiene
$Q\approx5300$ y tarda 75 días.

## Para qué sirven

Los rayos dan velocidades. Los modos esferoidales sienten además la gravedad, y
con ellos se mide la **densidad**. También confirmaron que el núcleo interno es
sólido. Y como su periodo es tan largo, miden bien el tamaño de los sismos más
grandes.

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

Con $P_3 = \frac{1}{2}(5x^3 - 3x)$,

$$
u_\phi\propto\sqrt{\frac{7}{16\pi}}\,\text{sen}\,\theta\,(15\cos^2\theta - 3).
$$

Además de los polos, se anula en $\cos^2\theta = 1/5$, es decir, en $\theta =
63.4°$ y $116.6°$. La franja del ecuador gira al revés que los dos casquetes. Un
modo toroidal tiene $l - 1$ de estas líneas.

{{< /details >}}

**3.** Halla la velocidad de fase que corresponde a ${}_0T_2$.

{{< details "Solución" >}}

De (4), $\Lambda = 2\pi(6371)/2.5 = 16012$ km y $c = 16012/(44.2\times60) = 6.0$
km/s. Una onda tan larga siente todo el manto, que es más rápido que la corteza.
Con $l$ tan pequeño, (4) es solo aproximada.

{{< /details >}}
