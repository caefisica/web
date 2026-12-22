---
title: "Óptica: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/11BTDCYqTad3i8V_--Mtp2YXkTatv5sAS/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Láser de helio-neón** (4 puntos). Explique el proceso láser asociado al
gráfico del anexo 1.

{{< img src="laser-he-ne.png" alt="Niveles de energía del helio y del neón. Muestra el bombeo del helio, la transferencia por colisión al neón, la línea láser de 0,6328 micrómetros y el decaimiento espontáneo" >}}

{{< details "Solución" >}}

1. **Bombeo.** Una descarga eléctrica acelera electrones que chocan con los
   átomos de helio y los llevan a los niveles $2^1S$ y $2^3S$. Son metaestables:
   no decaen con rapidez por emisión de luz.
2. **Transferencia por colisión.** Esos niveles tienen casi la misma energía que
   los niveles $3s$ y $2s$ del neón. Al chocar, el helio cede su energía al neón
   y vuelve al estado fundamental.
3. **Emisión estimulada.** El neón queda con más átomos en $3s$ que en $2p$. Es
   la **inversión de población**. Un fotón de $0{,}6328$ µm estimula el paso
   $3s\to2p$ y produce otro fotón con igual frecuencia, fase, dirección y
   polarización. Los espejos de la cavidad devuelven la luz al gas y la
   amplifican. El paso $2s\to2p$ da otra línea posible, de $1{,}1523$ µm.
4. **Vaciado del nivel inferior.** El nivel $2p$ decae pronto a $1s$ por emisión
   espontánea. Desde $1s$ el átomo vuelve al estado fundamental, sobre todo al
   chocar con las paredes del tubo. Así $2p$ se mantiene casi vacío y la
   inversión continúa.

{{< /details >}}

## Problema 2

**Coeficientes de Einstein** (2 puntos). Las siguientes relaciones entre los
coeficientes de Einstein juegan un papel importante. Explique cuál es ese papel.

$$
\frac{A_{21}}{B_{21}} = \frac{8\pi h\nu^3}{c^3}, \qquad B_{12} = B_{21}
$$

{{< details "Solución" >}}

$A_{21}$ mide la emisión espontánea, $B_{21}$ la emisión estimulada y $B_{12}$
la absorción.

La primera relación compara las dos emisiones. El cociente crece con $\nu^3$: a
frecuencias altas domina la emisión espontánea. Por eso es más difícil construir
un láser de rayos X que uno infrarrojo o un máser.

La segunda dice que un fotón tiene la misma probabilidad de ser absorbido por un
átomo del nivel inferior que de estimular la emisión de uno del superior. La luz
solo se amplifica si hay más átomos arriba que abajo, $N_2 > N_1$ (con niveles
de igual degeneración). En equilibrio térmico ocurre lo contrario, así que el
láser necesita un bombeo que cree la inversión de población.

{{< /details >}}

## Problema 3

**Imágenes reflejadas no ideales** (2 puntos). Explique las causas para que las
imágenes reflejadas no sean ideales.

{{< details "Solución" >}}

- **Aberraciones geométricas.** La ecuación del espejo solo vale para rayos
  paraxiales. En un espejo esférico, los rayos lejanos al eje no se cortan en el
  mismo punto. Aparecen aberración esférica, coma, astigmatismo, curvatura de
  campo y distorsión.
- **Defectos de la superficie.** Las irregularidades del pulido dispersan la luz
  y deforman el frente de onda.
- **Difracción.** El borde del espejo limita la onda. La imagen de un punto es
  un disco de Airy y no un punto.

Los espejos no tienen aberración cromática, porque la ley de reflexión no
depende de la longitud de onda.

{{< /details >}}

## Problema 4

**Amplitud de tres ondas** (2 puntos). ¿Qué puede decir sobre la amplitud de una
onda plana, esférica y cilíndrica? Explique.

{{< details "Solución" >}}

Sin absorción, la potencia que cruza cada frente de onda es la misma, y la
intensidad es proporcional al cuadrado de la amplitud.

- **Plana:** el área del frente no cambia. La amplitud es constante.
- **Esférica:** el área es $4\pi r^2$. La intensidad cae como $1/r^2$ y la
  amplitud como $1/r$.
- **Cilíndrica:** el área es $2\pi rL$. La intensidad cae como $1/r$ y la
  amplitud como $1/\sqrt{r}$, lejos de la fuente.

{{< /details >}}

## Problema 5

**Suma de irradiancias** (2 puntos). Decir que "La irradiancia total de $N$
fuentes de luz es la suma de las irradiancias de cada una de las fuentes
constituyentes" determina que las fuentes de luz tengan cierta característica.
Explique esta característica.

{{< details "Solución" >}}

Las fuentes deben ser **incoherentes** entre sí. Para dos de ellas con igual
polarización,

$$
I = I_1 + I_2 + 2\sqrt{I_1I_2}\,\langle\cos\delta\rangle
$$

Si el desfase $\delta$ cambia al azar muchas veces durante la medición,
$\langle\cos\delta\rangle = 0$ y queda solo la suma. Así ocurre con dos focos
comunes. Si las fuentes son coherentes, el último término no se anula y aparecen
franjas de interferencia.

{{< /details >}}

## Problema 6

**Proyección con una lente** (4 puntos). Se quiere proyectar sobre una pantalla
una imagen que es 4 veces el tamaño de un objeto brillante iluminado. Una lente
plano convexa con $n = 1{,}5$ y $R = 60$ cm es usada. Usando la forma newtoniana
de la ecuación para la lente, determine la distancia apropiada del objeto y la
pantalla desde la lente. ¿La imagen estará invertida?

{{< details "Solución" >}}

La distancia focal es

$$
f = \frac{R}{n-1} = \frac{60}{0{,}5} = 120\ \text{cm}
$$

En la forma newtoniana, $x_ox_i = f^2$, las distancias se miden desde los focos
y la ampliación es

$$
M = -\frac{x_i}{f} = -\frac{f}{x_o}
$$

Una imagen que se proyecta es real y una sola lente la da invertida: $M = -4$.
Entonces $x_o = 30$ cm y $x_i = 480$ cm. Desde la lente,

$$
s_o = f + x_o = 150\ \text{cm}, \qquad s_i = f + x_i = 600\ \text{cm}
$$

La imagen sí está invertida.

{{< /details >}}

## Problema 7

**Onda en un vidrio** (4 puntos). Una onda de luz armónica plana linealmente
polarizada posee una intensidad de campo eléctrico, dentro de un vidrio, dada
por:

$$
E_z = E_0\cos\pi10^{15}\left(t-\frac{x}{0{,}65c}\right)
$$

Determine:

a) La frecuencia de la luz.

b) Su longitud de onda.

c) El índice de refracción del vidrio.

{{< details "Solución" >}}

Se compara con $E_z = E_0\cos\omega(t - x/v)$: $\omega = \pi\times10^{15}$ rad/s
y $v = 0{,}65c$.

a) $\nu = \omega/2\pi = 5\times10^{14}$ Hz.

b) Dentro del vidrio,

$$
\lambda = \frac{v}{\nu} = \frac{0{,}65(3\times10^8)}{5\times10^{14}} = 390\ \text{nm}
$$

En el vacío la misma luz tiene $\lambda_0 = c/\nu = 600$ nm.

c) $n = c/v = 1/0{,}65 = 1{,}54$.

{{< /details >}}
