---
title: "Interferencia"
description:
  "Qué pasa cuando dos ondas se superponen: la doble rendija, las películas
  delgadas, los anillos de Newton y el interferómetro de Michelson."
lead:
  "Qué pasa cuando dos ondas se superponen: la doble rendija, las películas
  delgadas, los anillos de Newton y el interferómetro de Michelson."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 40
types: ["física"]
---

## Sumar dos ondas

En un punto donde llegan dos ondas se suman los **campos**, no las intensidades.
Si las dos tienen la misma frecuencia y la misma polarización, con amplitudes
$E_1$ y $E_2$ y una diferencia de fase $\delta$, la amplitud resultante cumple

$$
E^2 = E_1^2 + E_2^2 + 2E_1E_2\cos\delta. \tag{1}
$$

Es la ley de cosenos. Cada onda se puede dibujar como un **fasor**, un vector
cuya longitud es la amplitud y cuyo ángulo es la fase. Para sumar varias ondas,
suma sus vectores.

Como la intensidad va con el cuadrado de la amplitud,

$$
I = I_1 + I_2 + 2\sqrt{I_1I_2}\cos\delta. \tag{2}
$$

El último término es la **interferencia**. Con $I_1 = I_2 = I_0$ se reduce a

$$
I = 4I_0\cos^2\frac{\delta}{2}. \tag{3}
$$

La intensidad va de 0 a $4I_0$, y su promedio es $2I_0$. La interferencia no
crea ni destruye energía: la lleva de las franjas oscuras a las brillantes.

### Cuándo se ve

El promedio de $\cos\delta$ solo se conserva si $\delta$ no cambia al azar. Dos
ondas así son **coherentes**. Dos focos no lo son, y sus intensidades solo se
suman. Por eso los experimentos dividen la luz de una misma fuente y la vuelven
a juntar. El [capítulo 6]({{< relref "/apuntes/óptica/6-láser-y-coherencia" >}})
dice cuánta diferencia de camino se tolera.

La fase sale de la **diferencia de camino óptico** $\Delta$, contando $n$ veces
la distancia en cada medio:

$$
\delta = \frac{2\pi}{\lambda_0}\Delta. \tag{4}
$$

Hay un máximo si $\Delta = m\lambda_0$ y un mínimo si $\Delta = (m +
\frac{1}{2})\lambda_0$, con $m$ entero.

## La doble rendija

Dos rendijas separadas una distancia $d$ están a una distancia $L$ de una
pantalla. Si $L$ es mucho mayor que $d$, los dos rayos que van a un punto son
casi paralelos y su diferencia de camino es $d\operatorname{sen}\theta$. Los
máximos cumplen

$$
d\operatorname{sen}\theta = m\lambda. \tag{5}
$$

{{< svg src="young.typ" alt="Dos rendijas separadas una distancia d y una pantalla a la distancia L. Dos rayos van a un punto P a la altura y. Un segmento marcado junto a la rendija de abajo es la diferencia de camino, d por el seno de theta." caption="La doble rendija. El rayo de abajo recorre $d\operatorname{sen}\theta$ más que el de arriba." >}}

Con ángulos pequeños, $\operatorname{sen}\theta\approx\tan\theta = y/L$. Las
franjas quedan a la misma distancia una de otra:

$$
\Delta y = \frac{\lambda L}{d}. \tag{6}
$$

La relación vale para cualquier onda. Con sonido, ondas de radio o electrones
solo cambia $\lambda$. Para un electrón, $\lambda = h/p$. Si el ángulo no es
pequeño, usa (5) y $y = L\tan\theta$.

### Una lámina en una rendija

Si tapas una rendija con una lámina de índice $n$ y grosor $t$, su camino óptico
aumenta $(n - 1)t$. Todo el patrón se corre hacia el lado de la lámina, y el
número de franjas que se corre es

$$
m = \frac{(n - 1)t}{\lambda}. \tag{7}
$$

## Películas delgadas

Los colores de una pompa de jabón o de una mancha de aceite salen de la
interferencia entre la luz reflejada en la cara de arriba y en la de abajo. Hay
que contar dos cosas:

1. **El camino.** El segundo rayo cruza la película dos veces. Con incidencia
   casi perpendicular, $\Delta = 2nt$, con $n$ el índice de la película.
2. **La inversión.** Al reflejarse en un medio de índice **mayor**, la onda se
   invierte: es como sumar media longitud de onda. Si el índice es menor, no.

{{< svg src="pelicula.typ" alt="Un rayo incide sobre una película de grosor t. Una parte se refleja en la cara de arriba y otra cruza la película, se refleja en la cara de abajo y vuelve a salir. Los dos rayos salen paralelos." caption="Los dos rayos que interfieren en una película. El dibujo exagera el ángulo." >}}

| Inversiones | Brillante en reflexión             | Oscuro en reflexión                |
| ----------- | ---------------------------------- | ---------------------------------- |
| Una         | $2nt = (m + \frac{1}{2})\lambda_0$ | $2nt = m\lambda_0$                 |
| Cero o dos  | $2nt = m\lambda_0$                 | $2nt = (m + \frac{1}{2})\lambda_0$ |

Una pompa de jabón en el aire tiene una inversión. Cuando es muy delgada, $2nt
\approx 0$ y se ve negra.

**Ejemplo.** Las lentes de una cámara llevan una capa de fluoruro de magnesio
($n = 1.38$) sobre el vidrio ($n = 1.52$). Hay dos inversiones. Para que no
refleje luz de 550 nm, la capa más delgada cumple $2nt = \lambda_0/2$, y $t =
550/(4\times1.38) = 100$ nm.

### Anillos de Newton

Una lente de radio $R$ se apoya sobre un vidrio plano. A una distancia $r$ del
contacto, la capa de aire mide $t\approx r^2/2R$. Hay una inversión, en el
vidrio de abajo. Los anillos brillantes en reflexión tienen radio

$$
r_m = \sqrt{\left(m + \tfrac{1}{2}\right)\lambda R}, \qquad m = 0, 1, 2, \dots \tag{8}
$$

El centro es oscuro. El primer anillo brillante es el de $m = 0$: es fácil
equivocarse por uno.

## El interferómetro de Michelson

Un espejo semitransparente divide el haz en dos brazos. Cada parte va a un
espejo, vuelve y se junta con la otra. Si mueves un espejo una distancia $D$, el
camino cambia $2D$, porque la luz va y vuelve. Pasan

$$
N = \frac{2D}{\lambda} \tag{9}
$$

franjas. Contarlas mide distancias menores que una longitud de onda. Si en un
brazo pones un material de índice $n$ y largo $\ell$, pasan $2(n - 1)\ell/
\lambda$ franjas.

El espejo semitransparente es una capa sobre una placa de vidrio. Un haz cruza
esa placa tres veces y el otro, una. La **placa compensadora**, del mismo vidrio
y grosor, iguala los dos caminos. Con luz de un solo color solo cambia una
distancia. Con luz blanca es indispensable, porque el índice depende del color y
sin ella los caminos no se igualan para todos a la vez.

## Preguntas

**1.** Suma con fasores $E_1 = 3\operatorname{sen}\omega t$, $E_2 =
4\operatorname{sen}(\omega t + \pi/2)$ y $E_3 = 2\operatorname{sen}(\omega t +
\pi)$.

{{< details "Solución" >}}

Los vectores son $(3, 0)$, $(0, 4)$ y $(-2, 0)$. La suma es $(1, 4)$. La
amplitud es $\sqrt{17} = 4.1$ y la fase, $\arctan 4 = 76^\circ = 1.33$ rad:

$$
E = 4.1\operatorname{sen}(\omega t + 1.33).
$$

{{< /details >}}

**2.** Una película de jabón ($n = 1.33$) en el aire mide 320 nm. ¿Qué color
visible refleja más?

{{< details "Solución" >}}

Hay una inversión, y lo que refleja más cumple $\lambda_0 = 2nt/(m +
\frac{1}{2})$, con $2nt = 851$ nm. Con $m = 0$, 1 y 2 salen 1702, 567 y 340 nm.
Solo 567 nm es visible: se ve verde amarillenta.

{{< /details >}}

**3.** Dos placas de vidrio de 10 cm se tocan en un borde. En el otro hay un
papel de 0.050 mm. Con luz de 600 nm, ¿a qué distancia están las franjas? ¿Cómo
es la franja del borde donde se tocan?

{{< details "Solución" >}}

A una distancia $x$ del contacto, la cuña de aire mide $t = xh/L$. De una franja
a la siguiente, $2t$ cambia en $\lambda$:

$$
\Delta x = \frac{\lambda L}{2h} = \frac{(600\times10^{-9})(0.10)}{2(5.0\times10^{-5})} = 0.60\ \text{mm}.
$$

En el contacto $t = 0$, pero uno de los reflejos se invierte. La franja es
oscura.

{{< /details >}}

**4.** En un brazo de un Michelson hay un tubo de 5.0 cm lleno de aire. Al sacar
el aire poco a poco, pasan unas 50 franjas de luz de 589 nm. ¿Cuánto vale $n -
1$ para el aire?

{{< details "Solución" >}}

$$
n - 1 = \frac{N\lambda}{2\ell} = \frac{50(589\times10^{-9})}{2(0.050)} = 2.9\times10^{-4}.
$$

Una diferencia tan pequeña respecto del vacío se mide contando franjas.

{{< /details >}}
