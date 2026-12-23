---
title: "Fuente, magnitud y estadística"
description:
  "Qué mide cada magnitud, por qué algunas se quedan cortas y cuántos sismos hay
  de cada tamaño."
lead:
  "Qué mide cada magnitud, por qué algunas se quedan cortas y cuántos sismos hay
  de cada tamaño."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 130
types: ["física"]
---

Un sismo tiene muchas magnitudes publicadas y no siempre coinciden. La razón
está en el espectro de la fuente. Este capítulo sigue las clases 48 a 52.

## Las magnitudes

Los sismos mueven el suelo desde millonésimas de milímetro hasta metros. Para
comparar cantidades tan distintas, Richter usó el logaritmo de la amplitud,
corregido por la distancia. Una unidad más es una amplitud diez veces mayor.

La magnitud no es la **intensidad**. Un sismo tiene una magnitud de momento y
muchas intensidades: una por cada lugar donde se sintió.

| Magnitud | Qué usa                          | Periodo   | Se satura cerca de |
| -------- | -------------------------------- | --------- | ------------------ |
| $M_L$    | Máximo de un sismógrafo local    | 0.1 a 1 s | 7                  |
| $m_b$    | Primeros segundos de la P lejana | 1 s       | 6.0 a 6.5          |
| $M_s$    | Onda de Rayleigh                 | 20 s      | 8.2 a 8.5          |
| $M_w$    | Momento sísmico                  | Muy largo | No se satura       |

Al **saturarse**, una magnitud deja de crecer aunque el sismo sea mayor. No es
culpa del instrumento, como veremos.

Para un sismo poco profundo, la magnitud de ondas superficiales es

$$
M_s = \log_{10}\frac{A}{T} + 1.66\log_{10}\Delta + 3.3, \tag{1}
$$

con $A$ el mayor movimiento del suelo en micras, $T$ cerca de 20 s y $\Delta$ la
distancia en grados.

**Ejemplo.** A 60° de un sismo el suelo se mueve 150 micras con periodo de 20 s.
Entonces $M_s = 0.88 + 2.95 + 3.3 = 7.1$.

La **magnitud de momento** sale del momento sísmico en N·m:

$$
M_w = \frac{2}{3}\left(\log_{10}M_0 - 9.1\right). \tag{2}
$$

El 9.1 se eligió para que coincida con las otras magnitudes en sismos medianos.

**Ejemplo.** Una unidad de $M_w$ multiplica el momento por $10^{1.5} = 31.6$. El
sismo de Chile de 1960, de 9.5, tuvo 5600 veces el momento de uno de 7.0.

## Cuánto dura la fuente

Una falla no se rompe toda a la vez. La ruptura empieza en un punto y avanza a
la velocidad $V_R$, de unas 0.7 a 0.8 veces $\beta$. En una falla de longitud
$L$ dura $T_R\approx L/V_R$. Además, cada punto tarda un tiempo $T_D$ en
deslizarse. La señal es un pulso con forma de trapecio. Su área es $M_0$.

La duración depende de dónde estés. Toma una estación lejana, a un ángulo
$\theta$ de la dirección en que avanza la ruptura.

- La primera onda sale del inicio y tarda $r/v$.
- La última sale del final, $L/V_R$ después. Está más cerca por $L\cos\theta$ y
  tarda $(r - L\cos\theta)/v$.

La resta es

$$
T_R(\theta) = L\left(\frac{1}{V_R} - \frac{\cos\theta}{v}\right). \tag{3}
$$

{{< svg src="directividad.typ" alt="Tres pulsos con forma de trapecio y la misma área. Hacia adelante el pulso es corto y alto. A un lado es mediano. Hacia atrás es largo y bajo." caption="El mismo sismo visto desde tres lugares: 100 km de ruptura a 2.8 km/s y ondas S de 4 km/s." >}}

El área es la misma en todas partes. Hacia donde avanza la ruptura el pulso es
más corto y más alto. Es la **directividad**, parecida al efecto Doppler.

**Ejemplo.** Con los datos de la figura, la ruptura dura 10.7 s vista desde
adelante, 35.7 s desde un lado y 60.7 s desde atrás.

## Por qué se saturan

El espectro dice cuánta amplitud lleva cada frecuencia. Empieza con un pulso
rectangular de duración $T$ y altura $1/T$. Su transformada es

$$
\frac{1}{T}\int_{-T/2}^{T/2}e^{i\omega t}dt = \frac{\text{sen}(\omega T/2)}{\omega T/2}.
$$

Si $\omega T/2$ es pequeño, vale casi 1: una onda mucho más larga que el pulso
solo ve su área. Si es grande, baja al menos como $2/\omega T$. El cambio está
en $\omega = 2/T$ y se llama **frecuencia de esquina**.

El trapecio combina dos rectángulos, y su espectro es el producto:

$$
A(\omega) = M_0\left|\frac{\text{sen}(\omega T_R/2)}{\omega T_R/2}\right|\left|\frac{\text{sen}(\omega T_D/2)}{\omega T_D/2}\right|. \tag{4}
$$

La ruptura también tarda un tiempo $T_W$ en cruzar el ancho de la falla. Eso
agrega un tercer factor igual, con otra esquina a una frecuencia más alta.

**Ejemplo.** Una ruptura de 100 km en roca con $\beta = 3.5$ km/s y $V_R =
0.7\beta$ dura 40.8 s. Su primera esquina está en $1/\pi T_R = 0.0078$ Hz.

Ahora compara sismos de distinto tamaño. Si uno grande es una copia ampliada de
uno pequeño, $M_0$ crece como $L^3$ y los tres tiempos, como $L$. Lo que pasa a
una frecuencia fija depende de cuántas esquinas quedaron atrás:

| Esquinas pasadas | $A$ crece como | $\log A$ por unidad de $M_w$ |
| ---------------- | -------------- | ---------------------------- |
| Ninguna          | $L^3$          | 1.5                          |
| Una              | $L^2$          | 1.0                          |
| Dos              | $L$            | 0.5                          |
| Tres             | No crece       | 0                            |

{{< svg src="espectros.typ" alt="Espectros de la fuente para magnitudes 5, 6, 7, 8 y 9 en escala logarítmica. Cada uno es plano a frecuencias bajas y después baja en tres tramos. A 0.05 hertz las curvas de 8 y 9 están muy juntas. A 1 hertz las de 6 a 9 coinciden." caption="Espectros simplificados para varios $M_w$, con la misma caída de esfuerzos. $M_s$ mira en 20 s y $m_b$, en 1 s." >}}

Esa es la saturación. Un sismo mayor dura más y sus esquinas se corren a
frecuencias bajas. A 1 s, desde magnitud 6 las tres ya pasaron. A 20 s ocurre
cerca de 8. Solo el tramo plano sigue creciendo, y ese es $M_0$.

## Caída de esfuerzos

El deslizamiento relaja el esfuerzo sobre la falla. ¿Cuánto? La roca se deforma
cerca de $\bar D/L$, así que el esfuerzo cambia en $\Delta\sigma\approx\mu\bar
D/L$. Con $M_0 = \mu\bar DS$ y $S$ proporcional a $L^2$, queda $M_0/L^3$ por un
número. Ese número depende de la forma. Para una falla circular de radio $R$,

$$
\Delta\sigma = \frac{7}{16}\,\frac{M_0}{R^3}. \tag{5}
$$

En promedio salen entre 1 y 10 MPa, tanto en sismos pequeños como en grandes,
aunque cada caso puede alejarse mucho. Por eso $\bar D$ crece junto con $L$, y
$M_0$, como $L^3$. Los sismos grandes son como los pequeños, pero ampliados.
Esto tiene un límite: cuando la ruptura ocupa todo el ancho que puede romperse,
solo crece a lo largo.

**Ejemplo.** Un círculo de 10 km de radio con $\Delta\sigma = 3$ MPa tiene
$M_0 = 6.9\times10^{18}$ N·m. Es un sismo de $M_w = 6.5$. Con $\mu = 30$ GPa, el
deslizamiento medio es 0.73 m.

La energía que se va en ondas es mucho menor que $M_0$. Si el esfuerzo baja en
línea recta, el que sobra respecto del rozamiento es en promedio
$\Delta\sigma/2$. Multiplica por el deslizamiento y el área:

$$
E = \frac{\Delta\sigma}{2}\bar DS = \frac{\Delta\sigma}{2\mu}M_0. \tag{6}
$$

Con 5 MPa y 50 GPa, $E$ es $M_0$ dividido entre 20 mil. Una unidad de magnitud
también es 31.6 veces más energía.

Algunos sismos de subducción se rompen despacio. Sacuden poco y levantan un
tsunami grande. $m_b$ y $M_s$ los subestiman, y por eso las alertas usan
periodos largos y $M_w$.

## Cuántos hay

La ley de **Gutenberg y Richter** cuenta los sismos de magnitud $M$ o mayor:

$$
\log_{10}N = a - bM. \tag{7}
$$

$a$ mide cuánta actividad hay. $b$ es cercano a 1 en casi todas partes: por cada
sismo de 7 o más hay unos diez de 6 o más. En zonas volcánicas $b$ puede pasar
de 2. En el mundo ocurre alrededor de uno de 8 o más por año.

En un catálogo faltan los sismos pequeños que nadie registró. Antes de medir $b$
hay que hallar la magnitud desde la que está completo. En el otro extremo, el
tamaño de las fallas pone un límite.

### De la frecuencia a la probabilidad

Un sismo que ocurre en promedio cada $\tau$ años no "toca" cada $\tau$ años. El
modelo más simple es que no hay memoria. Divide un tiempo $t$ en $m$ partes
pequeñas. En cada una, la probabilidad de que no ocurra es $1 - t/m\tau$. Que no
ocurra en ninguna es

$$
\left(1 - \frac{t}{m\tau}\right)^m\to e^{-t/\tau}, \qquad P = 1 - e^{-t/\tau}. \tag{8}
$$

$P$ es la probabilidad de al menos uno.

**Ejemplo.** En una región $\log_{10}N = 5.2 - M$ por año. De 7 o más hay 0.0158
por año, uno cada 63 años. En 30 años la probabilidad es 38 %. En 63 años es 63
%, no 100 %.

El rebote elástico sugiere que sí hay memoria, pero las fallas tienen muy pocos
sismos registrados para saber cuál modelo es mejor.

## Réplicas

Un sismo grande cambia el esfuerzo en la roca de alrededor. Las **réplicas**
siguen la ley de Omori:

$$
n(t) = \frac{C}{(K + t)^P}, \qquad P\approx1. \tag{9}
$$

$n$ es el número por día y $K$ evita que sea infinito al inicio. La mayor suele
ser algo más de una unidad menor que el sismo principal.

**Ejemplo.** Con $C = 100$, $K = 0.1$ día y $P = 1$ hay 91 réplicas por día al
cabo de un día, 9.9 a los diez días y 1.0 a los cien. Decaen rápido al inicio y
después duran mucho.

## Preguntas

**1.** Halla el momento sísmico de un sismo de $M_w = 8.0$. ¿Qué deslizamiento
medio tuvo si se rompieron 200 km por 80 km, con $\mu = 40$ GPa?

{{< details "Solución" >}}

De (2), $M_0 = 10^{1.5(8.0) + 9.1} = 1.26\times10^{21}$ N·m. Entonces $\bar D =
M_0/\mu S = 2.0$ m.

{{< /details >}}

**2.** Con $b = 1$, ¿qué libera más energía en total: todos los sismos de
magnitud 6 o los de 7?

{{< details "Solución" >}}

Hay diez veces más de 6, pero cada uno de 7 libera 31.6 veces más. Los de 7
liberan 3.16 veces más en total. Los sismos pequeños no descargan la falla.

{{< /details >}}

**3.** En el ejemplo de Omori, ¿cuántas réplicas hay en los primeros 10 días y
en los primeros 100?

{{< details "Solución" >}}

Con $P = 1$, la integral de (9) es $N = C\ln\left(1 + t/K\right)$. Son 462 en 10
días y 691 en 100.

{{< /details >}}

**4.** Un catálogo está completo desde $M_c = 4.0$. Tiene 250 sismos y su
magnitud media es 4.45. ¿Cuánto vale $b$?

{{< details "Solución" >}}

De (7), la fracción de sismos por encima de $M$ es $e^{-\beta_c(M - M_c)}$, con
$\beta_c = b\ln10$. En una exponencial, el promedio de $M - M_c$ es $1/\beta_c$.
Entonces

$$
b = \frac{1}{\ln10\,(\bar M - M_c)} = \frac{0.434}{0.45} = 0.97.
$$

El error es cerca de $b/\sqrt{250} = 0.06$.

{{< /details >}}
