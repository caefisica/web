---
title: "Física Molecular: práctica 1, 2021-I"
layout: "exam"
exam: "Práctica 1"
semester: "2021-I"
author: "garin-fedor-janampa-ananos"
original: "https://drive.google.com/file/d/1s3eYVz8Ay7eVmE6pGp_zt7W5UKroIjjY/view"
date: 2026-12-22
draft: false
math: true
---

Práctica calificada del 11 de junio de 2021.

## Problema 1

En el laboratorio de física molecular un péndulo simple oscila con un ángulo
máximo de $45{,}0°$ con la vertical. Utilizando la fórmula del periodo para
oscilaciones pequeñas y el tiempo real medido con un cronómetro, se llegó a la
conclusión de que el porcentaje de error fue $-3{,}84\%$. Determine la longitud
del péndulo. Nota: utilice $g = 9{,}81\ \text{m/s}^2$ y asuma que el cronómetro
utilizado mide hasta los milésimos de segundo.

**Nota:** el enunciado no da el tiempo medido. El porcentaje de error es el
mismo para cualquier longitud, así que ese dato solo no basta para hallar $L$.

{{< details "Solución" >}}

El periodo con amplitud $\theta_0$ es

$$
T = 2\pi\sqrt{\frac{L}{g}}\left(1 + \frac{1}{4}\operatorname{sen}^2\frac{\theta_0}{2} + \frac{9}{64}\operatorname{sen}^4\frac{\theta_0}{2} + \cdots\right)
$$

Para $\theta_0 = 45°$ el paréntesis vale $1{,}0400$. El error de la fórmula de
oscilaciones pequeñas es

$$
\frac{T_0 - T}{T} = \frac{1}{1{,}0400} - 1 = -3{,}84\%
$$

Es el valor del enunciado, y no depende de $L$. Si el cronómetro mide un periodo
$T$, la longitud se obtiene con

$$
L = \frac{g}{4\pi^2}\left(\frac{T}{1{,}0400}\right)^2 = 0{,}230\,T^2
$$

con $T$ en segundos y $L$ en metros.

{{< /details >}}

## Problema 2

Dentro de un móvil se tiene un bloque unido a un resorte sobre una superficie
lisa. Mientras el móvil se desplaza con una aceleración de
$5{,}00\ \text{m/s}^2$, el bloque que se encuentra dentro del móvil NO oscila.
De repente, cuando la rapidez del móvil alcanza $45{,}0\ \text{m/s}$, este deja
de acelerar. Calcule:

- **a)** La amplitud y la frecuencia de la oscilación del bloque.
- **b)** La rapidez máxima del bloque en relación con el móvil.

{{< img src="movil.png" alt="Un carro con una caja; dentro, un bloque unido por un resorte a la pared izquierda, desplazado una distancia x del equilibrio" >}}

**Nota:** el enunciado no da la masa $m$ del bloque ni la constante $k$ del
resorte. La respuesta queda en función de $\omega = \sqrt{k/m}$.

{{< details "Solución" >}}

**a)** Mientras el móvil acelera, el resorte da al bloque la aceleración $a$, de
modo que $kx = ma$. Cuando el móvil deja de acelerar, el bloque está en reposo
respecto de él y a esa distancia del equilibrio. Por eso la amplitud es

$$
A = \frac{ma}{k} = \frac{a}{\omega^2} = \frac{5{,}00}{\omega^2}, \qquad f = \frac{1}{2\pi}\sqrt{\frac{k}{m}}
$$

**b)** La rapidez máxima respecto del móvil es

$$
v_{\text{máx}} = \omega A = \frac{a}{\omega} = 5{,}00\sqrt{\frac{m}{k}}
$$

La rapidez de $45{,}0\ \text{m/s}$ no interviene.

{{< /details >}}

## Problema 3

Un cilindro de $4{,}60\ \text{kg}$ de masa cuelga de un alambre de cobre
($1{,}10\times 10^{11}\ \text{Pa}$) de medio metro de longitud y área
transversal $1{,}80\times 10^{-3}\ \text{cm}^2$. En la parte inferior del
cilindro se sujeta otro alambre de cobre, de las mismas dimensiones que el
alambre de acero, que sostiene un cubo de $8{,}60\ \text{kg}$ de masa. Para cada
alambre calcule:

- **a)** La deformación por tensión.
- **b)** El alargamiento.

{{< img src="alambres.png" alt="Un cilindro cuelga del techo por un alambre; de su base sale otro alambre que sostiene un cubo" >}}

**Nota:** el enunciado dice «alambre de acero», pero los dos alambres son de
cobre.

{{< details "Solución" >}}

Con $g = 9{,}81\ \text{m/s}^2$ y $A = 1{,}80\times 10^{-7}\ \text{m}^2$, el
alambre inferior sostiene solo el cubo y el superior sostiene los dos cuerpos:

$$
F_{\text{inf}} = 8{,}60\,g = 84{,}4\ \text{N}, \qquad F_{\text{sup}} = 13{,}20\,g = 129{,}5\ \text{N}
$$

**a)** La deformación unitaria es $\varepsilon = F/(AY)$:

$$
\varepsilon_{\text{inf}} = 4{,}26\times 10^{-3}, \qquad \varepsilon_{\text{sup}} = 6{,}54\times 10^{-3}
$$

**b)** El alargamiento es $\Delta L = \varepsilon L$ con $L =
0{,}500\ \text{m}$:

$$
\Delta L_{\text{inf}} = 2{,}13\ \text{mm}, \qquad \Delta L_{\text{sup}} = 3{,}27\ \text{mm}
$$

{{< /details >}}

## Problema 4

Un bloque de $10{,}0\ \text{kg}$ se encuentra en reposo sobre una superficie
lisa, unido a un resorte ligero con una constante de fuerza. Una plastilina
($m = 4{,}00\ \text{kg}$) es lanzada hacia el bloque e impacta con una rapidez
de $2{,}50\ \text{m/s}$ (ver figura). Después del choque la plastilina queda
unida al bloque. Se sabe que el bloque vuelve a la posición de equilibrio al
cabo de $1{,}05\ \text{s}$ y que la amplitud del sistema oscilante es
$0{,}143\ \text{m}$.

- **a)** Calcule el ángulo $\theta$.
- **b)** Indique la posición del bloque al cabo de $1{,}65$ horas.

{{< img src="plastilina.png" alt="Bloque unido por un resorte a una pared a la izquierda; una plastilina llega desde arriba a la izquierda con velocidad v0 que forma un ángulo θ con la horizontal" >}}

{{< details "Solución" >}}

**a)** El bloque vuelve al equilibrio después de medio periodo, así que $T =
2{,}10\ \text{s}$ y $\omega = 2\pi/T = 2{,}99\ \text{rad/s}$. La rapidez justo
después del choque es la máxima:

$$
V = \omega A = (2{,}99)(0{,}143) = 0{,}428\ \text{m/s}
$$

En el choque se conserva la componente horizontal de la cantidad de movimiento:

$$
m v_0\cos\theta = (M + m)V
$$

$$
\cos\theta = \frac{(14{,}0)(0{,}428)}{(4{,}00)(2{,}50)} = 0{,}599, \qquad \theta \approx 53{,}2°
$$

**b)** Con el eje $x$ en el sentido del choque, $x(t) =
A\operatorname{sen}\omega t$. En $1{,}65$ horas hay $5940\ \text{s}$, es decir

$$
\frac{t}{T} = \frac{5940}{2{,}10} = 2828{,}57
$$

El sistema completa $2828$ oscilaciones y le queda la fracción $0{,}5714$, que
equivale a $205{,}7°$:

$$
x = 0{,}143\operatorname{sen}205{,}7° = -0{,}062\ \text{m}
$$

El bloque está a unos $6{,}2\ \text{cm}$ del equilibrio, en el lado opuesto al
sentido del choque. El resultado supone que el periodo es exactamente
$2{,}10\ \text{s}$: un cambio de una milésima de segundo en $T$ lo altera por
completo.

{{< /details >}}
