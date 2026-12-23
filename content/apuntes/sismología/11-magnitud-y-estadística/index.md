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
weight: 110
types: ["física"]
---

Un sismo tiene muchas magnitudes publicadas y no siempre coinciden. La razón
está en el espectro de la fuente. Este capítulo sigue las clases 48 a 52.

## Las magnitudes

Richter comparó sismos con el logaritmo de la amplitud, corregido por la
distancia. Una unidad más es una amplitud diez veces mayor.

| Magnitud | Qué usa                          | Periodo   | Se satura cerca de |
| -------- | -------------------------------- | --------- | ------------------ |
| $M_L$    | Máximo de un sismógrafo local    | 0.1 a 1 s | 7                  |
| $m_b$    | Primeros segundos de la P lejana | 1 s       | 6.2                |
| $M_s$    | Onda de Rayleigh                 | 20 s      | 8.3                |
| $M_w$    | Momento sísmico                  | Muy largo | No se satura       |

$$
M_s = \log_{10}\frac{A}{T} + 1.66\log_{10}\Delta + 3.3, \tag{1}
$$

con $A$ en micras, $T$ en segundos y $\Delta$ en grados. Al **saturarse**, una
magnitud deja de crecer aunque el sismo sea mayor.

La **magnitud de momento** sale del momento sísmico en N·m:

$$
M_w = \frac{2}{3}\left(\log_{10}M_0 - 9.1\right). \tag{2}
$$

**Ejemplo.** Una unidad de $M_w$ multiplica el momento por 31.6. El sismo de
Chile de 1960, de 9.5, tuvo 5600 veces el momento de uno de 7.0.

## El espectro de la fuente

Una falla de longitud $L$ se rompe a la velocidad $V_R$, de unas 0.7 a 0.8 veces
$\beta$. La ruptura dura $T_R\approx L/V_R$, y cada punto tarda $T_D$ en
deslizarse. Vista desde lejos, la fuente es un pulso con forma de trapecio. Su
espectro es

$$
A(\omega) = M_0\left|\frac{\text{sen}(\omega T_R/2)}{\omega T_R/2}\right|\left|\frac{\text{sen}(\omega T_D/2)}{\omega T_D/2}\right|. \tag{3}
$$

En escala logarítmica se ven tres tramos:

- Para $\omega < 2/T_R$ es plano y vale $M_0$.
- Entre $2/T_R$ y $2/T_D$ baja como $\omega^{-1}$.
- Para $\omega > 2/T_D$ baja como $\omega^{-2}$.

{{< svg src="espectros.typ" alt="Espectros de la fuente para magnitudes 5, 6, 7, 8 y 9 en escala logarítmica. Cada uno es plano a frecuencias bajas y después baja. A 0,05 hertz las curvas de 8 y 9 están más juntas que a frecuencias bajas, y a 1 hertz todas las grandes se acercan." caption="Espectros de la fuente para varios $M_w$, con la misma caída de esfuerzos. $M_s$ mira en 20 s y $m_b$, en 1 s." >}}

**Ejemplo.** Una ruptura de 100 km en roca con $\beta = 3.5$ km/s y $V_R =
0.7\beta$ dura 40.8 s. Su primera esquina está en $1/\pi T_R = 0.0078$ Hz.

La figura explica la saturación. Un sismo más grande dura más y su esquina se
corre a frecuencias bajas. A 1 s, los sismos grandes ya están en la bajada y se
diferencian mucho menos que a frecuencias bajas. A 20 s pasa lo mismo más tarde.
Solo el tramo plano sigue creciendo, y ese es $M_0$.

La ruptura también se oye distinta según dónde estés. Hacia donde avanza, el
pulso es más corto y más alto. Es la **directividad**, el mismo efecto que
Doppler:

$$
T_R(\theta) = L\left(\frac{1}{V_R} - \frac{\cos\theta}{v}\right). \tag{4}
$$

## Caída de esfuerzos

El deslizamiento relaja el esfuerzo sobre la falla. Para una falla circular de
radio $R$,

$$
\Delta\sigma = \frac{7}{16}\,\frac{M_0}{R^3}. \tag{5}
$$

Casi todos los sismos dan entre 1 y 10 MPa, sin importar el tamaño. Por eso el
deslizamiento crece junto con la longitud: $\bar D/L$ es del orden de $10^{-4}$
o menos, y $M_0$ crece como $L^3$. Los sismos grandes son como los pequeños,
pero ampliados.

**Ejemplo.** Un círculo de 10 km de radio con $\Delta\sigma = 3$ MPa tiene
$M_0 = 6.9\times10^{18}$ N·m. Es un sismo de $M_w = 6.5$ con un deslizamiento
medio de 0.73 m.

Algunos sismos de subducción se rompen despacio. Sacuden poco y levantan un
tsunami grande. $m_b$ y $M_s$ los subestiman, y por eso las alertas usan $M_w$.

## Cuántos hay

La ley de **Gutenberg y Richter** cuenta los sismos de magnitud $M$ o mayor:

$$
\log_{10}N = a - bM. \tag{6}
$$

$a$ mide cuánta actividad hay. $b$ es cercano a 1 en casi todas partes: por cada
sismo de 7 hay unos diez de 6. En zonas volcánicas $b$ puede pasar de 2. En el
mundo ocurre alrededor de uno de 8 o más por año.

En un catálogo faltan los sismos pequeños que nadie registró. Antes de medir $b$
hay que hallar la magnitud desde la que está completo. En el otro extremo, el
tamaño de las fallas pone un límite.

## Réplicas

Un sismo grande carga la roca de alrededor. Las **réplicas** siguen la ley de
Omori:

$$
n(t) = \frac{C}{(K + t)^P}, \qquad P\approx1. \tag{7}
$$

La mayor suele ser una unidad menor que el sismo principal.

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

Con $P = 1$, $N = C\ln\left(1 + t/K\right)$. Son 462 en 10 días y 691 en 100.

{{< /details >}}
