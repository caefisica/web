---
title: "Termodinámica: práctica calificada 3 2021-II"
layout: "exam"
exam: "Práctica calificada 3"
semester: "2021-II"
author: "carlos-gilmer-castillo-correa"
original: "https://drive.google.com/file/d/1YaS8x8ypptrGzLFb6YqiQHKNJZ2vRGvn/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

En la mayoría de los materiales paramagnéticos, las partículas magnéticas
individuales tienen más de dos estados independientes (orientaciones). El número
de estados independientes depende del momento angular de la partícula «número
cuántico» $j$, que debe ser un múltiplo de $1/2$. Para $j = 1/2$, hay solo dos
estados independientes. De manera más general, los valores permitidos de la
componente $z$ del momento magnético de una partícula son

$$
\mu_z = -j\delta_u,\ (-j+1)\delta_u,\ \ldots,\ (j-1)\delta_u,\ j\delta_u
$$

Donde $\delta_u$ es una constante, igual a la diferencia en $\mu_z$ entre un
estado y el siguiente. (Cuando el momento angular de la partícula proviene
completamente del espín de los electrones, $\delta_u$ es igual al doble del
magnetón de Bohr. Cuando el momento angular orbital también contribuye,
$\delta_u$ es algo diferente pero comparable en magnitud. Para un núcleo
atómico, $\delta_u$ es aproximadamente mil veces más pequeño). Por tanto, el
número de estados es $2j + 1$. En presencia de un campo magnético $\vec{B}$ que
apunta en la dirección $z$, la energía magnética de la partícula (sin tener en
cuenta las interacciones entre dipolos) es $-\mu_z B$.

a) Demuestre la siguiente identidad para la suma de una serie geométrica finita:

$$
1 + x + x^2 + x^3 + \cdots + x^n = \frac{1 - x^{n+1}}{1 - x}
$$

b) Demuestre que la función de partición de una sola partícula magnética es

$$
Z = \frac{\sinh\left(b(j + 1/2)\right)}{\sinh(b/2)}
$$

donde $b = \beta\delta_u B$.

c) Demuestre que la magnetización total de un sistema de $N$ partículas es

$$
M = N\delta_u\left[\left(j + \frac12\right)
\coth\left(b\left(j + \frac12\right)\right) - \frac12 \coth\left(\frac{b}{2}\right)\right]
$$

d) Demuestre que la magnetización tiene el comportamiento esperado cuando $T \to
0$.

e) Demuestre que la magnetización es proporcional a $1/T$ (ley de Curie) en el
límite $T \to \infty$. (Sugerencia: primero muestre que $\coth x \approx
\frac1x + \frac x3$ cuando $|x| \ll 1$.)

{{< details "Solución" >}}

**a)** Llamamos $s$ a la suma y la multiplicamos por $1 - x$. Todos los términos
intermedios se cancelan:

$$
(1 - x)\,s = (1 + x + \cdots + x^n) - (x + x^2 + \cdots + x^{n+1})
= 1 - x^{n+1}.
$$

Si $x \neq 1$, dividir entre $1 - x$ da la identidad.

**b)** Los estados son $\mu_z = m\delta_u$ con $m = -j, \ldots, j$, y su energía
es $-m\delta_u B$. La función de partición es

$$
Z = \sum_{m=-j}^{j} e^{bm} = e^{-bj}\left(1 + e^{b} + \cdots + e^{2jb}\right).
$$

Usamos la identidad de a) con $x = e^b$ y $n = 2j$:

$$
Z = e^{-bj}\,\frac{1 - e^{b(2j+1)}}{1 - e^{b}}.
$$

Multiplicamos arriba y abajo por $e^{-b/2}$:

$$
Z = \frac{e^{-b(j+1/2)} - e^{b(j+1/2)}}{e^{-b/2} - e^{b/2}}
= \frac{\sinh\left(b(j + 1/2)\right)}{\sinh(b/2)}.
$$

**c)** El valor medio de $\mu_z$ sale de derivar $\ln Z$ respecto a $b$:

$$
\langle \mu_z \rangle = \frac{\delta_u}{Z}\sum_m m\, e^{bm}
= \delta_u\, \frac{\partial \ln Z}{\partial b}.
$$

Como $\ln Z = \ln\sinh(b(j+1/2)) - \ln\sinh(b/2)$ y $M = N\langle\mu_z\rangle$,

$$
M = N\delta_u\left[\left(j + \frac12\right)
\coth\left(b\left(j + \frac12\right)\right) - \frac12 \coth\left(\frac{b}{2}\right)\right].
$$

**d)** Cuando $T \to 0$, $b \to \infty$ y ambas cotangentes hiperbólicas tienden
a 1:

$$
M \to N\delta_u\left(j + \frac12 - \frac12\right) = N j \delta_u.
$$

Es el valor máximo posible: todos los momentos quedan alineados con el campo.

**e)** Para $|x| \ll 1$ usamos $\cosh x \approx 1 + x^2/2$ y $\sinh x \approx
x(1 + x^2/6)$:

$$
\coth x \approx \frac1x\left(1 + \frac{x^2}{2}\right)\left(1 - \frac{x^2}{6}\right)
\approx \frac1x + \frac x3.
$$

Cuando $T \to \infty$, $b \to 0$. Al reemplazar en $M$, los términos $1/b$ se
cancelan:

$$
M \approx N\delta_u\, \frac{b}{3}\left[\left(j + \frac12\right)^2 - \frac14\right]
= \frac{N\delta_u\, b\, j(j+1)}{3}.
$$

Con $b = \delta_u B/kT$ resulta la ley de Curie:

$$
M \approx \frac{N\delta_u^2\, j(j+1)}{3k}\,\frac{B}{T}.
$$

{{< /details >}}

## Problema 2

Demuestre que la expansión de Stirling para $N$ grande puede ser obtenida:

$$
N! \approx N^N e^{-N}\sqrt{2\pi N}
$$

{{< details "Solución" >}}

Partimos de la función gamma:

$$
N! = \int_0^\infty x^N e^{-x}\, dx = \int_0^\infty e^{f(x)}\, dx,
\qquad f(x) = N\ln x - x.
$$

La función $f$ tiene su máximo donde $f'(x) = N/x - 1 = 0$, es decir, en $x =
N$. Ahí

$$
f(N) = N\ln N - N, \qquad f''(N) = -\frac{1}{N}.
$$

Hacemos el cambio $x = N + \sqrt N\, y$ y desarrollamos alrededor del máximo:

$$
f = N\ln N - N - \frac{y^2}{2} + \frac{y^3}{3\sqrt N} - \cdots
$$

Para $N$ grande los términos que siguen a $y^2$ se hacen despreciables. El
límite inferior $y = -\sqrt N$ tiende a $-\infty$. Queda una integral gaussiana:

$$
N! \approx N^N e^{-N}\sqrt N \int_{-\infty}^{\infty} e^{-y^2/2}\, dy
= N^N e^{-N}\sqrt{2\pi N}.
$$

Para $N = 10$ la fórmula da $3{,}599 \times 10^6$ y el valor exacto es $3{,}629
\times 10^6$: el error es menor que 1 %.

{{< /details >}}

## Problema 3

El enunciado de este problema está en blanco en el PDF original.

## Problema 4

Considere un conjunto de $N$ osciladores armónicos unidimensionales, descritos
por el hamiltoniano

$$
H = \sum_i \left[\frac{p_i^2}{2m} + \frac12 m\omega^2 x_i^n\right]
$$

donde $n$ es un número entero positivo y par. Utilice el formalismo canónico
para obtener una expresión para la función de partición, la energía por
oscilador, la entropía por oscilador y el calor específico. Calcule una
expresión para la desviación cuadrática de la energía en función de la
temperatura.

{{< details "Solución" >}}

El original dice «entero positivo e incluso entero». Lo leemos como «par», que
es la condición para que el potencial confine a la partícula a ambos lados.

Los osciladores son independientes, así que $Z = z^N$ con

$$
z = \frac1h \int_{-\infty}^{\infty} e^{-\beta p^2/2m}\, dp
\int_{-\infty}^{\infty} e^{-\beta m\omega^2 x^n/2}\, dx.
$$

La primera integral es gaussiana y vale $\sqrt{2\pi m/\beta}$. En la segunda,
con $a = \beta m\omega^2/2$ y el cambio $t = a x^n$,

$$
\int_{-\infty}^{\infty} e^{-a x^n}\, dx
= \frac{2}{n}\, a^{-1/n} \int_0^\infty t^{1/n - 1} e^{-t}\, dt
= 2\,\Gamma\left(1 + \frac1n\right) a^{-1/n}.
$$

La función de partición por oscilador es

$$
z = \frac{2}{h}\,\Gamma\left(1 + \frac1n\right)
\left(2\pi m k T\right)^{1/2}
\left(\frac{2kT}{m\omega^2}\right)^{1/n}.
$$

Lo importante es que $z \propto T^{\alpha}$, con $\alpha = \frac12 + \frac1n$.

La energía por oscilador es

$$
u = kT^2\, \frac{\partial \ln z}{\partial T}
= \left(\frac12 + \frac1n\right) kT.
$$

La entropía por oscilador, para osciladores distinguibles, es

$$
s = k\ln z + \frac uT = k\left[\ln z + \frac12 + \frac1n\right].
$$

El calor específico por oscilador no depende de la temperatura:

$$
c = \frac{\partial u}{\partial T} = \left(\frac12 + \frac1n\right) k.
$$

La desviación cuadrática de la energía total es

$$
\langle E^2\rangle - \langle E\rangle^2 = kT^2\, \frac{\partial E}{\partial T}
= N\left(\frac12 + \frac1n\right)(kT)^2.
$$

La desviación relativa decrece como $1/\sqrt N$:

$$
\frac{\Delta E}{\langle E\rangle}
= \left[N\left(\frac12 + \frac1n\right)\right]^{-1/2}.
$$

Para $n = 2$ se recupera el oscilador armónico clásico: $u = kT$, $c = k$ y $z =
kT/\hbar\omega$.

{{< /details >}}

## Problema 5

En el sistema modelo de dos estados ($0$ y $\varepsilon > 0$), suponga que la
energía del estado excitado $\varepsilon$ de un «átomo» depende de su distancia
promedio a sus átomos vecinos, de modo que

$$
\varepsilon = \frac{a}{v^\gamma}, \qquad v = \frac VN
$$

donde $a$ y $\gamma$ son constantes positivas. Esta suposición, aplicada a un
modelo algo más sofisticado de un sólido, fue introducida por Grüneisen, y
$\gamma$ es el «parámetro de Grüneisen». Calcule la presión $P$ en función de
$v$ y $T$.

{{< details "Solución" >}}

La función de partición de un átomo es $z = 1 + e^{-\beta\varepsilon}$ y la
energía libre de Helmholtz de los $N$ átomos es

$$
F = -NkT\ln\left(1 + e^{-\varepsilon/kT}\right).
$$

La presión es $P = -(\partial F/\partial V)_{T}$. El volumen entra solo a través
de $\varepsilon$:

$$
P = -\frac{\partial F}{\partial\varepsilon}\,\frac{d\varepsilon}{dv}\,\frac1N.
$$

Las dos derivadas son

$$
\frac{\partial F}{\partial\varepsilon} = \frac{N}{e^{\varepsilon/kT} + 1},
\qquad
\frac{d\varepsilon}{dv} = -\frac{\gamma a}{v^{\gamma+1}}.
$$

Por lo tanto

$$
P(v, T) = \frac{\gamma a}{v^{\gamma+1}}\,
\frac{1}{\exp\left(\dfrac{a}{kT\, v^\gamma}\right) + 1}.
$$

Como la energía por átomo es $u = \varepsilon/(e^{\varepsilon/kT} + 1)$, el
resultado equivale a la relación de Grüneisen, $P = \gamma u/v$. La presión
tiende a 0 cuando $T \to 0$ y a $\gamma a/2v^{\gamma+1}$ cuando $T \to \infty$.

{{< /details >}}

## Problema 6

Considere un sistema de $N$ partículas clásicas y que no interactúan en contacto
con un depósito térmico a temperatura $T$. Cada partícula puede tener energías
$0$, $\varepsilon > 0$ o $3\varepsilon$. Obtenga una expresión para la función
de partición canónica y calcule la energía interna por partícula, $u = u(T)$.
Dibuje una gráfica de $u$ versus $T$ (indique los valores de $u$ en los límites
$T \to 0$ y $T \to \infty$). Calcule la entropía por partícula, $s = s(T)$, y
trace una gráfica de $s$ versus $T$. Grafique el calor específico versus la
temperatura.

{{< details "Solución" >}}

La función de partición es $Z = z^N$, con

$$
z = 1 + e^{-\varepsilon/kT} + e^{-3\varepsilon/kT}.
$$

La energía interna por partícula es el promedio de los tres niveles:

$$
u(T) = \varepsilon\,
\frac{e^{-\varepsilon/kT} + 3e^{-3\varepsilon/kT}}
{1 + e^{-\varepsilon/kT} + e^{-3\varepsilon/kT}}.
$$

Cuando $T \to 0$ todas las partículas están en el nivel más bajo y $u \to 0$.
Cuando $T \to \infty$ los tres niveles son igual de probables y $u \to (0 + 1 +
3)\varepsilon/3 = 4\varepsilon/3$.

La entropía por partícula sale de $f = -kT\ln z$ y $s = (u - f)/T$:

$$
s(T) = k\ln\left(1 + e^{-\varepsilon/kT} + e^{-3\varepsilon/kT}\right) + \frac{u(T)}{T}.
$$

Sus límites son $s \to 0$ cuando $T \to 0$, por haber un solo estado accesible,
y $s \to k\ln 3$ cuando $T \to \infty$, por haber tres.

El calor específico por partícula es

$$
c(T) = \frac{du}{dT} = \frac{1}{kT^2}\left[\varepsilon^2\,
\frac{e^{-\varepsilon/kT} + 9e^{-3\varepsilon/kT}}{z} - u^2\right].
$$

{{< svg src="tres-niveles.typ" alt="Gráficas de la energía interna, la entropía y el calor específico por partícula en función de la temperatura. La energía tiende a 4/3 de épsilon, la entropía al logaritmo de 3 y el calor específico tiene un máximo y luego decrece." >}}

El calor específico tiende a cero en los dos extremos. A baja temperatura
decrece como $k(\varepsilon/kT)^2 e^{-\varepsilon/kT}$. A alta temperatura
decrece como $\frac{14}{9}k(\varepsilon/kT)^2$, porque los niveles ya están
igual de poblados y el sistema casi no absorbe más energía. El máximo vale cerca
de $0{,}49\,k$ y está en $kT \approx 0{,}58\,\varepsilon$. Es una anomalía de
Schottky.

{{< /details >}}
