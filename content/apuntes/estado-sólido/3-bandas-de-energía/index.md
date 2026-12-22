---
title: "Bandas de energía"
description:
  "El potencial periódico de los iones agrupa las energías de los electrones en
  bandas. Según cómo se llenan, el cristal es metal, semiconductor o aislante."
lead:
  "El potencial periódico de los iones agrupa las energías de los electrones en
  bandas. Según cómo se llenan, el cristal es metal, semiconductor o aislante."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 30
types: ["física"]
---

Los [electrones
libres]({{< relref "/apuntes/estado-sólido/1-electrones-libres" >}}) dejaron
tres preguntas: por qué los iones no los frenan, por qué el coeficiente de Hall
cambia de signo y por qué hay aislantes. Las tres se responden al incluir el
potencial de los iones.

## El teorema de Bloch

Cada electrón siente un potencial $V(\mathbf{r})$ que se repite con la red. El
**teorema de Bloch** dice que sus estados tienen la forma

$$
\psi_{n\mathbf{k}}(\mathbf{r}) = e^{i\mathbf{k}\cdot\mathbf{r}}\,u_{n\mathbf{k}}(\mathbf{r}), \tag{1}
$$

donde $u_{n\mathbf{k}}$ se repite con la red. Es una onda plana modulada con el
periodo del cristal. La probabilidad $|\psi|^2 = |u|^2$ es la misma en todas las
celdas: el electrón no pertenece a ningún átomo.

Hay dos etiquetas. El vector $\mathbf{k}$ toma valores en la primera zona de
Brillouin, porque $\mathbf{k}$ y $\mathbf{k} + \mathbf{G}$ describen el mismo
estado. El número $n$ distingue las soluciones con un mismo $\mathbf{k}$. Para
cada $n$, la energía $E_n(\mathbf{k})$ es una función continua que se llama
**banda**.

### Por qué los iones no frenan al electrón

La velocidad media de un electrón en un estado de Bloch es

$$
\mathbf{v}_n(\mathbf{k}) = \frac{1}{\hbar}\,\nabla_{\mathbf{k}}E_n(\mathbf{k}). \tag{2}
$$

El estado es estacionario, así que esa velocidad no cambia con el tiempo. **Un
electrón cruza un cristal perfecto sin frenarse.** Drude se equivocó al pensar
que los electrones chocan con los iones. Los desvía lo que rompe el orden: las
impurezas, los defectos y las vibraciones.

## De dónde salen los gaps

Considera una cadena de iones separados una distancia $a$, con un potencial
débil. Lejos del borde de la zona, la energía es casi la del electrón libre,
$\varepsilon_k = \hbar^2k^2/2m$. En el borde, $k = \pi/a$, la onda $e^{ikx}$ y
la onda $e^{i(k - G)x}$, con $G = 2\pi/a$, tienen la misma energía. Allí el
potencial las mezcla, por débil que sea.

Escribe el estado como suma de esas dos ondas. Las energías permitidas cumplen

$$
\left(\varepsilon_k - E\right)\left(\varepsilon_{k - G} - E\right) = |V_G|^2,
$$

donde $V_G$ es la componente de Fourier del potencial. La energía se mide desde
el promedio de $V$, de modo que $V_0 = 0$. Las soluciones son

$$
E_\pm = \frac{\varepsilon_k + \varepsilon_{k - G}}{2} \pm \sqrt{\left(\frac{\varepsilon_k - \varepsilon_{k - G}}{2}\right)^2 + |V_G|^2}. \tag{3}
$$

En el borde, $\varepsilon_k = \varepsilon_{k - G}$, y las dos energías se
separan

$$
E_g = 2|V_G|. \tag{4}
$$

Ningún estado tiene una energía entre ellas. Ese intervalo es una **banda
prohibida**, o **gap**.

{{< svg src="gap.typ" alt="Energía contra k. La parábola del electrón libre, a trazos, y dos bandas continuas que la siguen lejos del borde de la zona. En k igual a más y menos pi sobre a las bandas se separan y dejan un intervalo sin estados." caption="El potencial separa la parábola del electrón libre (a trazos) en el borde de la zona. La separación es $2|V_G|$." >}}

### Las dos ondas del borde

En $k = \pi/a$, las soluciones son dos ondas estacionarias:

$$
\psi_- \propto \cos\frac{\pi x}{a}, \qquad \psi_+ \propto \operatorname{sen}\frac{\pi x}{a}.
$$

Pon un ion en $x = 0$. La primera onda acumula la carga sobre los iones, que la
atraen, y tiene menor energía. La segunda la acumula entre ellos y tiene mayor
energía. El gap es la diferencia entre las dos.

{{< reel slug="periodic" alt="La parábola del electrón libre se corta en el borde de la zona al aparecer un potencial periódico, y dos ondas estacionarias juntan la carga sobre los iones o entre ellos." caption="Un electrón en un potencial periódico." >}}

## Cómo se llenan las bandas

En un cristal de $N$ celdas, con condiciones de contorno periódicas, los valores
permitidos de $k$ en una dimensión están separados por $2\pi/(Na)$. En la zona,
de ancho $2\pi/a$, caben $N$ valores. Pasa lo mismo en tres dimensiones. Con dos
espines, **cada banda tiene lugar para dos electrones por celda**.

Una banda llena no conduce. Por cada electrón con velocidad $\mathbf{v}$ hay
otro en $-\mathbf{k}$ con velocidad $-\mathbf{v}$, y la corriente total es cero.
Un campo eléctrico débil no lo cambia, porque no quedan estados vacíos en la
banda.

Eso separa los cristales en dos grupos:

- **Metal.** Alguna banda está llena solo en parte. Ocurre siempre que hay un
  número impar de electrones por celda. El cobre aporta uno a su banda de
  conducción, y la llena hasta la mitad.
- **Aislante.** Unas bandas están llenas, las demás vacías, y un gap las separa.
  Solo es posible con un número par de electrones por celda. El diamante tiene
  ocho electrones de valencia por celda, cuatro por cada átomo, y llenan justo
  cuatro bandas.

Un número par no asegura que sea aislante. En el magnesio, con dos electrones
por átomo, la segunda banda empieza por debajo del máximo de la primera. Las dos
quedan llenas en parte y el magnesio es un metal.

### Semiconductores

Si el gap es pequeño, la temperatura pasa algunos electrones de la **banda de
valencia**, la última llena, a la **banda de conducción**, la primera vacía. En
un cristal puro, su número es proporcional a

$$
n \propto e^{-E_g/2k_BT}. \tag{5}
$$

A 300 K, $k_BT = 0.026$ eV. Compara dos cristales con la misma estructura:

| Cristal  | $E_g$ (eV) | $e^{-E_g/2k_BT}$   |
| -------- | ---------- | ------------------ |
| Silicio  | 1.12       | $4\times 10^{-10}$ |
| Diamante | 5.5        | $6\times 10^{-47}$ |

El silicio conduce un poco y el diamante no conduce. La diferencia entre un
semiconductor y un aislante es solo el tamaño del gap. Por la misma razón, al
calentar un semiconductor puro su resistencia baja, y al calentar un metal sube.

{{< reel slug="bands" alt="Las bandas calculadas del aluminio y del silicio dentro de la zona de Brillouin, y un esquema de cómo se llenan en un metal, un semiconductor y un aislante." caption="Las bandas de un metal y las de un semiconductor." >}}

{{< reel slug="silicon" alt="El cristal de silicio, el potencial que sienten sus electrones de valencia, sus bandas de energía y la carga acumulada entre átomos vecinos." caption="Las bandas del silicio, calculadas a partir de un potencial débil." >}}

## La masa efectiva y los huecos

Un campo eléctrico cambia el vector $\mathbf{k}$ según

$$
\hbar\,\frac{d\mathbf{k}}{dt} = -e\mathbf{E}. \tag{6}
$$

Combina esta ecuación con la (2), en una dimensión:

$$
\frac{dv}{dt} = \frac{1}{\hbar}\frac{d^2E}{dk^2}\frac{dk}{dt} = \frac{-eE_x}{m^*}, \qquad \frac{1}{m^*} = \frac{1}{\hbar^2}\frac{d^2E}{dk^2}. \tag{7}
$$

El electrón responde al campo $E_x$ como si tuviera otra masa, la **masa
efectiva** $m^*$. Resume el efecto de los iones. Una banda muy curva da una masa
pequeña, y una banda plana, una masa grande.

Cerca del máximo de una banda, la curvatura es negativa y también $m^*$. Si la
banda está casi llena, conviene contar los estados vacíos en vez de los
electrones. La corriente de una banda llena es cero, así que la de una banda a
la que le faltan algunos electrones es

$$
\mathbf{J} = \frac{-e}{\mathcal{V}}\sum_{\text{llenos}}\mathbf{v} = \frac{+e}{\mathcal{V}}\sum_{\text{vacíos}}\mathbf{v},
$$

donde $\mathcal{V}$ es el volumen. Los estados vacíos se comportan como
partículas de carga $+e$ y masa positiva. Se llaman **huecos**.

Esto explica el efecto Hall. En el berilio y el magnesio, una banda está casi
llena y otra casi vacía, y pesan más los huecos. En el aluminio, los bordes de
zona cortan la esfera de Fermi, y en campos intensos los portadores también se
comportan como huecos. En los tres, $R_H$ es positivo.

## La densidad de estados

Muchas propiedades dependen solo de cuántos estados hay en cada intervalo de
energía. La **densidad de estados** $g(E)$ los cuenta: $g(E)\,dE$ es el número
de estados por volumen entre $E$ y $E + dE$. Para electrones libres,

$$
g(E) = \frac{1}{2\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt{E}.
$$

En un cristal, los bordes de zona deforman esa curva. Dentro de un gap, $g(E) =
0$. En un metal, solo los estados cercanos a la energía de Fermi pueden absorber
calor, y el calor específico de los electrones es proporcional a $g(E_F)$:

$$
c_v = \frac{\pi^2}{3}\,k_B^2\,T\,g(E_F).
$$

{{< reel slug="dos" alt="La densidad de estados del aluminio, parecida a una raíz cuadrada, y la del silicio, con un intervalo vacío entre la banda de valencia y la de conducción." caption="La densidad de estados de un metal y la de un semiconductor." >}}

## Lo que falta

Los iones de este capítulo están quietos. Si el cristal fuera perfecto y sus
iones no se movieran, un metal no tendría resistencia. Para saber de qué depende
$\tau$ hay que dejar que [la red
vibre]({{< relref "/apuntes/estado-sólido/4-vibraciones-de-la-red" >}}).

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 3 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-3" >}}):
  las bandas de una cadena de funciones delta.
- [Problema 7 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-7" >}}):
  la superficie de Fermi de un metal bivalente en dos dimensiones.
- [Problema 9 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-9" >}}):
  la densidad de estados de una banda en una dimensión.
- [Problema 11 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-11" >}}):
  las bandas del aluminio con electrones libres.
- [Problema 12 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-12" >}}):
  electrones en una red cuadrada con un potencial periódico.
