---
title: "Cristales"
description:
  "Cómo se describe un cristal con una red y una base, qué es la red recíproca y
  cómo la difracción de rayos X revela la posición de los átomos."
lead:
  "Cómo se describe un cristal con una red y una base, qué es la red recíproca y
  cómo la difracción de rayos X revela la posición de los átomos."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 20
types: ["física"]
---

El capítulo
[anterior]({{< relref "/apuntes/estado-sólido/1-electrones-libres" >}}) ignoró
los iones. Aquí verás cómo están ordenados y cómo se sabe.

## La red y la base

Un cristal repite el mismo motivo en todo el espacio. Para describirlo necesitas
dos cosas:

- **La red de Bravais**: el conjunto de puntos donde se coloca el motivo.
- **La base**: los átomos que forman el motivo.

Los puntos de la red son

$$
\mathbf{R} = n_1\mathbf{a}_1 + n_2\mathbf{a}_2 + n_3\mathbf{a}_3, \tag{1}
$$

donde $n_1$, $n_2$ y $n_3$ son enteros y los $\mathbf{a}_i$ son los **vectores
primitivos**. Desde cualquier punto de la red, el cristal se ve igual.

Una **celda primitiva** es un volumen que contiene un solo punto de la red y
llena el espacio al repetirse. Hay muchas formas de elegirla, y todas tienen el
mismo volumen, $v = |\mathbf{a}_1\cdot(\mathbf{a}_2\times\mathbf{a}_3)|$. La
**celda de Wigner-Seitz** es la que reúne los puntos del espacio más cercanos a
un punto de la red que a los demás.

{{< svg src="red.typ" alt="Red triangular de puntos. A la izquierda, los dos vectores primitivos forman un rombo sombreado. A la derecha, un hexágono sombreado rodea a un punto de la red." caption="Dos celdas primitivas de la red triangular: el rombo de los vectores primitivos y la celda de Wigner-Seitz. Tienen la misma área." >}}

En tres dimensiones solo hay 14 redes de Bravais, agrupadas en 7 sistemas. Las
tres cúbicas aparecen a cada momento:

| Red                   | Puntos por cubo | Vecinos más cercanos | Fracción ocupada por esferas |
| --------------------- | --------------- | -------------------- | ---------------------------- |
| Cúbica simple         | 1               | 6                    | 0.52                         |
| Centrada en el cuerpo | 2               | 8                    | 0.68                         |
| Centrada en las caras | 4               | 12                   | 0.74                         |

La última columna supone esferas iguales que se tocan. El cobre, el aluminio y
la plata tienen una red centrada en las caras. El sodio y el hierro, a
temperatura ambiente, una centrada en el cuerpo.

### Una red con dos átomos por punto

El silicio tiene una red centrada en las caras y una base de dos átomos, uno en
$(0, 0, 0)$ y otro en $\frac{a}{4}(1, 1, 1)$. Es la **estructura del diamante**.
Cada átomo tiene solo cuatro vecinos, y las esferas ocupan apenas el 34 % del
volumen.

La sal también tiene una red centrada en las caras. Su base es un ion
$\text{Na}^+$ y un ion $\text{Cl}^-$ separados por $\frac{a}{2}(1, 0, 0)$. Dos
cristales con la misma red pueden ser muy distintos.

## La red recíproca

En un cristal, la densidad de electrones y el potencial se repiten con la red:
$f(\mathbf{r} + \mathbf{R}) = f(\mathbf{r})$. Una función así se puede escribir
como suma de ondas planas,

$$
f(\mathbf{r}) = \sum_{\mathbf{G}} f_{\mathbf{G}}\, e^{i\mathbf{G}\cdot\mathbf{r}}.
$$

Cada onda debe repetirse también con la red. Por eso solo entran los vectores
que cumplen

$$
e^{i\mathbf{G}\cdot\mathbf{R}} = 1 \quad \text{para todo } \mathbf{R}. \tag{2}
$$

Estos vectores $\mathbf{G}$ forman otra red, la **red recíproca**. Sus vectores
primitivos cumplen $\mathbf{a}_i\cdot\mathbf{b}_j = 2\pi\delta_{ij}$, y son

$$
\mathbf{b}_1 = \frac{2\pi}{v}\,\mathbf{a}_2\times\mathbf{a}_3, \qquad
\mathbf{b}_2 = \frac{2\pi}{v}\,\mathbf{a}_3\times\mathbf{a}_1, \qquad
\mathbf{b}_3 = \frac{2\pi}{v}\,\mathbf{a}_1\times\mathbf{a}_2.
$$

La recíproca de una red cúbica simple de lado $a$ es otra cúbica simple, de lado
$2\pi/a$. La de una red centrada en las caras es una centrada en el cuerpo, y al
revés.

### Planos de átomos

El vector $\mathbf{G} = h\mathbf{b}_1 + k\mathbf{b}_2 + l\mathbf{b}_3$ es
perpendicular a una familia de planos paralelos de la red. Los enteros $(hkl)$,
sin factor común, son los **índices de Miller** de la familia. La distancia
entre planos vecinos es

$$
d = \frac{2\pi}{|\mathbf{G}|}. \tag{3}
$$

En las redes cúbicas se usan los ejes del cubo, aunque no sean primitivos, y
resulta $d_{hkl} = a/\sqrt{h^2 + k^2 + l^2}$.

### La zona de Brillouin

La celda de Wigner-Seitz de la red recíproca se llama **primera zona de
Brillouin**. En una dimensión, con átomos cada $a$, la red recíproca son los
puntos $2\pi n/a$, y la zona va de $-\pi/a$ a $\pi/a$. En los capítulos que
siguen, tanto los electrones como las vibraciones se describen dentro de ella.

En tres dimensiones, la zona es un poliedro de volumen $(2\pi)^3/v$. El de una
red centrada en las caras es un octaedro truncado, con seis caras cuadradas y
ocho hexagonales:

{{< svg src="zona.typ" alt="Octaedro truncado con seis caras cuadradas y ocho hexagonales. Están marcados el centro, gamma, y cuatro puntos de la superficie: L en el centro de un hexágono, X en el centro de un cuadrado, W en un vértice y K en la mitad de una arista entre dos hexágonos. Una línea los une en el orden L, gamma, X, W, K, gamma." caption="La primera zona de una red centrada en las caras. La línea es el camino que usan las figuras de bandas." >}}

Los puntos con más simetría tienen nombre. En unidades de $2\pi/a$:

| Punto    | Posición                                  | Dónde está                                 |
| -------- | ----------------------------------------- | ------------------------------------------ |
| $\Gamma$ | $(0, 0, 0)$                               | El centro                                  |
| X        | $(0, 1, 0)$                               | El centro de un cuadrado                   |
| L        | $(\frac{1}{2}, \frac{1}{2}, \frac{1}{2})$ | El centro de un hexágono                   |
| W        | $(\frac{1}{2}, 1, 0)$                     | Un vértice                                 |
| K        | $(\frac{3}{4}, \frac{3}{4}, 0)$           | La mitad de una arista entre dos hexágonos |

## La difracción

Para ver los átomos necesitas una onda de longitud parecida a la distancia entre
ellos, unos pocos ångströms. Los rayos X sirven, y también los electrones y los
neutrones.

### La ley de Bragg

Imagina que cada familia de planos refleja una pequeña parte de la onda. Dos
planos vecinos devuelven ondas que recorren caminos distintos. La diferencia es
$2d\operatorname{sen}\theta$, donde $\theta$ es el ángulo entre el rayo y el
plano. Las ondas se suman cuando esa diferencia es un número entero de
longitudes de onda:

$$
2d\operatorname{sen}\theta = n\lambda. \tag{4}
$$

{{< svg src="bragg.typ" alt="Dos rayos paralelos llegan a dos planos horizontales de átomos y se reflejan. El rayo de abajo recorre dos tramos más, uno antes y otro después de reflejarse, marcados en otro color. La distancia entre planos es d y el ángulo con el plano es theta." caption="El rayo de abajo recorre de más los dos tramos marcados. Cada uno mide $d\operatorname{sen}\theta$." >}}

**Ejemplo.** El silicio tiene $a = 5.431\ \text{Å}$. Para los planos $(111)$,
$d = a/\sqrt{3} = 3.136\ \text{Å}$. Con rayos X de cobre, $\lambda =
1.542\ \text{Å}$,

$$
\operatorname{sen}\theta = \frac{1.542}{2(3.136)} = 0.246, \qquad 2\theta = 28.5^\circ.
$$

Es el primer pico que aparece al medir polvo de silicio.

### La condición de Laue

La ley de Bragg supone planos que reflejan. Puedes llegar a lo mismo sin esa
idea. Una onda llega con vector $\mathbf{k}$ y sale con $\mathbf{k}'$. Cada
volumen $d^3r$ del cristal dispersa en proporción a su densidad de electrones
$\rho(\mathbf{r})$, con una fase que depende de su posición. Si la onda se
dispersa una sola vez, la amplitud total es

$$
\mathcal{A}(\mathbf{K}) \propto \int\rho(\mathbf{r})\,e^{-i\mathbf{K}\cdot\mathbf{r}}\,d^3r, \qquad \mathbf{K} = \mathbf{k}' - \mathbf{k}.
$$

La densidad se repite con la red, así que $\rho(\mathbf{r}) =
\sum_{\mathbf{G}}\rho_{\mathbf{G}}\,e^{i\mathbf{G}\cdot\mathbf{r}}$, y

$$
\mathcal{A}(\mathbf{K}) \propto \sum_{\mathbf{G}}\rho_{\mathbf{G}}\int e^{i(\mathbf{G} - \mathbf{K})\cdot\mathbf{r}}\,d^3r.
$$

En un cristal grande, cada integral es casi cero salvo que

$$
\mathbf{k}' - \mathbf{k} = \mathbf{G}. \tag{5}
$$

**Cada pico de difracción es un punto de la red recíproca**, y su intensidad es
proporcional a $|\rho_{\mathbf{G}}|^2$. Un experimento mide los módulos de los
coeficientes de Fourier de la densidad, pero pierde sus fases. Por eso no basta
con invertir la suma para obtener $\rho(\mathbf{r})$. Es el **problema de la
fase**.

La dispersión es elástica, $|\mathbf{k}'| = |\mathbf{k}|$. Si reemplazas
$\mathbf{k}' = \mathbf{k} + \mathbf{G}$ y elevas al cuadrado, obtienes
$2\mathbf{k}\cdot\mathbf{G} = -G^2$. Como $-\mathbf{G}$ también está en la red
recíproca, puedes escribir

$$
\mathbf{k}\cdot\mathbf{G} = \frac{G^2}{2}. \tag{6}
$$

Los vectores que cumplen (6) están en el plano que corta a $\mathbf{G}$ por la
mitad. Es decir, una onda se difracta cuando su $\mathbf{k}$ está en el borde de
una zona de Brillouin.

### El factor de estructura

La red dice dónde puede haber picos. La base dice qué tan intensos son. Escribe
la densidad de la celda como una suma de átomos centrados en $\mathbf{r}_j$. La
integral se separa en dos partes:

$$
\rho_{\mathbf{G}} = \frac{1}{v}\,S_{\mathbf{G}}, \qquad S_{\mathbf{G}} = \sum_j f_j(\mathbf{G})\,e^{-i\mathbf{G}\cdot\mathbf{r}_j}, \tag{7}
$$

$$
f_j(\mathbf{G}) = \int\rho_j(\mathbf{r})\,e^{-i\mathbf{G}\cdot\mathbf{r}}\,d^3r.
$$

$S_{\mathbf{G}}$ es el **factor de estructura** y depende de las posiciones.
$f_j$ es el **factor de forma atómico** y depende de cada átomo. Con $G = 0$
vale el número de electrones, y baja al crecer $G$, porque las ondas que salen
de distintas partes del átomo se desfasan. Por eso los rayos X distinguen mal
los átomos ligeros, como el hidrógeno.

Tres ejemplos, con los índices del cubo:

- **Red centrada en el cuerpo.** Trátala como un cubo con átomos en $(0, 0, 0)$
  y $\frac{a}{2}(1, 1, 1)$. Resulta $S = f\left[1 + e^{-i\pi(h + k +
  l)}\right]$, y desaparecen los picos con $h + k + l$ impar. En el CsCl los dos
  átomos son distintos, y esos picos solo se debilitan.
- **Red centrada en las caras.** Solo quedan los picos con $h$, $k$ y $l$ todos
  pares o todos impares.
- **Silicio.** La base añade a la condición anterior el factor

  $$
  S_{hkl} = f\left[1 + e^{-i\pi(h + k + l)/2}\right].
  $$

  Para $(200)$ la suma $h + k + l$ es 2, la exponencial vale $-1$ y el pico
  desaparece. La red permite esa reflexión, pero los dos átomos la cancelan. Así
  se distingue la estructura del diamante de una red centrada en las caras con
  un solo átomo.

## Qué significa para los electrones

Un electrón también es una onda. Según la ecuación (6), la red solo lo difracta
si su $\mathbf{k}$ está en el borde de una zona de Brillouin. Lejos de los
bordes, casi no nota los iones. El [capítulo
siguiente]({{< relref "/apuntes/estado-sólido/3-bandas-de-energía" >}}) parte de
esa idea.

## En el libro

Este capítulo sigue las secciones 2.1 y 2.5 y el capítulo 3 de Ibach y Lüth. La
simetría, en las secciones 2.2 a 2.4, tiene su [propio
capítulo]({{< relref "/apuntes/estado-sólido/7-simetría" >}}). El libro escribe
$\mathbf{r}_n$ para los vectores de la red y $\mathbf{g}_i$ para los primitivos
de la red recíproca.

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 7 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-7" >}}):
  reconocer una red de Bravais por sus coordenadas.
- [Problema 10 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-10" >}}):
  la fracción de volumen que ocupan las esferas.
- [Problema 16 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-16" >}}):
  los índices de Miller de cuatro planos.
- [Problema 2 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-2" >}}):
  la distancia entre planos, ecuación (3).
- [Problema 6 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-6" >}}):
  el factor de estructura del diamante.
- [Problema 12 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-12" >}}):
  los tres primeros picos del aluminio.
- [Problema 17 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-17" >}}):
  las zonas de Brillouin de la red triangular.
