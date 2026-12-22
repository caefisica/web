---
title: "Física Moderna I: práctica dirigida 5, 2020-I"
layout: "exam"
exam: "Práctica dirigida 5"
semester: "2020-I"
original: "https://drive.google.com/file/d/13feOCFi8gMtZrZOgDsAzPOO-zGB13ACr/view"
date: 2026-12-22
draft: false
math: true
---

Mecánica relativista. Práctica del 7 de julio de 2020. El número entre
paréntesis es el que lleva cada problema en el _Curso de física moderna_ de
Virgilio Acosta.

En las soluciones, $E_0$ es la energía en reposo: 938,3 MeV para el protón y
0,511 MeV para el electrón.

## Problema 1

**(6-1)** Determine la energía total de un protón que viaja a $0{,}800c$.

{{< details "Solución" >}}

$$
E = \frac{E_0}{\sqrt{1-0{,}800^2}} = \frac{938{,}3}{0{,}600} = 1564\ \text{MeV}
$$

{{< /details >}}

## Problema 2

**(6-2)** ¿A qué velocidad deberá viajar un electrón para tener una masa igual
al doble de su masa en reposo? ¿Cuál es la energía total del electrón a esta
velocidad?

{{< details "Solución" >}}

Con $m=\gamma m_0=2m_0$ se tiene $\gamma=2$ y $v=c\sqrt{1-1/4}=0{,}866c$. La
energía total es $E=2E_0=1{,}02$ MeV.

{{< /details >}}

## Problema 3

**(6-3)** ¿Cuál es el momento de un electrón que lleva una velocidad de
$0{,}980c$?

{{< details "Solución" >}}

Con $\gamma=1/\sqrt{1-0{,}980^2}=5{,}03$:

$$
p = \gamma m_0v = 5{,}03\times0{,}980\times0{,}511 = 2{,}52\ \text{MeV}/c = 1{,}34\times10^{-21}\ \text{kg·m/s}
$$

{{< /details >}}

## Problema 4

**(6-4)** Muestre que la energía total y la energía de la masa en reposo se
pueden relacionar por

$$
E = \frac{E_0}{\sqrt{1-(v/c)^2}}
$$

{{< details "Solución" >}}

La energía total es $E=mc^2$, con la masa relativista $m=m_0/\sqrt{1-(v/c)^2}$.
La energía en reposo es $E_0=m_0c^2$. Al reemplazar:

$$
E = \frac{m_0c^2}{\sqrt{1-(v/c)^2}} = \frac{E_0}{\sqrt{1-(v/c)^2}}
$$

{{< /details >}}

## Problema 5

**(6-5)** Con referencia al problema 6-4, encuentre $v$ en función de $E_0$ y de
$E$.

{{< details "Solución" >}}

Se eleva al cuadrado $\sqrt{1-(v/c)^2}=E_0/E$ y se despeja:

$$
v = c\sqrt{1-\left(\frac{E_0}{E}\right)^2}
$$

{{< /details >}}

## Problema 6

**(6-6)** Encuentre la masa y el momento de un protón de 1,00 GeV.

{{< details "Solución" >}}

Se toma 1,00 GeV como la energía cinética. La energía total es
$E=1000+938{,}3=1938{,}3$ MeV:

$$
m = \frac{E}{c^2} = \frac{1938{,}3}{938{,}3}\,m_0 = 2{,}07\times1{,}673\times10^{-27} = 3{,}46\times10^{-27}\ \text{kg}
$$

$$
p = \frac{\sqrt{E^2-E_0^2}}{c} = 1696\ \text{MeV}/c = 9{,}06\times10^{-19}\ \text{kg·m/s}
$$

{{< /details >}}

## Problema 7

**(6-7)** (a) El acelerador lineal del Centro de Stanford produce electrones
altamente relativistas de 20 GeV. Determine la velocidad, el momento y la
longitud de onda de estos electrones. (Sugerencia: vea el problema 6-4 y
resuelva para $v$ usando la expansión binomial).

(b) Los electrones son acelerados a través de una distancia de 3 200 m (cerca de
3 kilómetros). ¿Cuál será la longitud de la trayectoria de los electrones medida
por un observador que se mueve junto con los electrones?

{{< details "Solución" >}}

a) Como $E_0/E=0{,}511/20000=2{,}56\times10^{-5}$ es muy pequeño, se expande la
raíz del [problema 5](#problema-5):

$$
\frac vc \approx 1-\frac12\left(\frac{E_0}{E}\right)^2 = 1-3{,}3\times10^{-10}
$$

La energía en reposo es despreciable, y el momento es

$$
p \approx \frac Ec = 20\ \text{GeV}/c = 1{,}07\times10^{-17}\ \text{kg·m/s}, \qquad \lambda = \frac hp = 6{,}2\times10^{-17}\ \text{m}
$$

b) La distancia se contrae en el factor $E_0/E$, si se toma la energía final de
20 GeV en todo el recorrido:

$$
L = 3200\ \text{m}\times2{,}56\times10^{-5} = 0{,}082\ \text{m}
$$

En el acelerador real la energía crece poco a poco, y la contracción es menor al
inicio.

{{< /details >}}

## Problema 8

**(6-8)** Determine la velocidad y el momento de una partícula de masa de reposo
$m_0$ cuando su energía cinética es igual a dos veces su energía de reposo.

{{< details "Solución" >}}

La energía total es $E=K+E_0=3E_0$, así que $\gamma=3$:

$$
v = c\sqrt{1-\frac19} = 0{,}943c, \qquad p = \gamma m_0v = \sqrt8\,m_0c = 2{,}83\,m_0c
$$

{{< /details >}}

## Problema 9

**(6-9)** Calcule el trabajo requerido para acelerar un electrón (a) desde el
reposo hasta 4,000 m/s; (b) desde el reposo hasta $0{,}800c$; y (c) desde
$0{,}980c$ hasta $0{,}999c$.

**Nota:** en a), la velocidad es cuatro mil metros por segundo. La respuesta del
libro lo confirma.

{{< details "Solución" >}}

El trabajo es el cambio de energía cinética, $W=(\gamma_2-\gamma_1)E_0$.

a) A cuatro mil metros por segundo basta la expresión clásica:

$$
W = \frac12m_0v^2 = \frac12\times9{,}11\times10^{-31}\times(4\times10^{3})^2 = 7{,}3\times10^{-24}\ \text{J} = 4{,}6\times10^{-5}\ \text{eV}
$$

b) Con $\gamma=1/0{,}600=1{,}667$, $W=0{,}667\times0{,}511=0{,}341$ MeV.

c) Los factores son $\gamma_1=5{,}03$ y $\gamma_2=22{,}37$:

$$
W = (22{,}37-5{,}03)\times0{,}511 = 8{,}86\ \text{MeV}
$$

{{< /details >}}

## Problema 10

**(6-13)** Muestre que la razón de la energía cinética relativista
$K=(m-m_0)c^2$ a la expresión aproximada $K'=\frac12m_0v^2$ está dada por
$K/K'=1+\frac34\beta^2$.

{{< details "Solución" >}}

Se expande $\gamma$ para $\beta$ pequeño:

$$
\gamma = (1-\beta^2)^{-1/2} = 1+\frac12\beta^2+\frac38\beta^4+\cdots
$$

La energía cinética relativista es

$$
K = (\gamma-1)m_0c^2 \approx \frac12m_0c^2\beta^2\left(1+\frac34\beta^2\right) = K'\left(1+\frac34\beta^2\right)
$$

El resultado es una aproximación: se desprecian los términos en $\beta^4$ del
cociente.

{{< /details >}}

## Problema 11

**(6-11)** Una unidad para medir el momento, usada a menudo, es 1,00 MeV/$c$.
Encuentre su valor numérico en unidades MKS (kilogramos por metro sobre
segundos).

{{< details "Solución" >}}

$$
1{,}00\ \text{MeV}/c = \frac{1{,}602\times10^{-13}\ \text{J}}{2{,}998\times10^{8}\ \text{m/s}} = 5{,}34\times10^{-22}\ \text{kg·m/s}
$$

{{< /details >}}

## Problema 12

**(6-16)** (a) ¿Cuál es la velocidad mínima que debe tener una partícula para
que su energía total se pueda escribir como $E=pc$ con un error en su energía
cinética no mayor del 1 %?

(b) ¿Cuáles son los valores del momento y de la energía cinética de un protón
que se mueve a esta velocidad?

{{< details "Solución" >}}

a) La energía total es $E=\gamma E_0$ y el momento cumple $pc=\gamma\beta E_0$,
con $\beta=v/c$. Al escribir $E=pc$ se comete un error $E-pc$. Se pide que ese
error sea el 1 % de la energía cinética, $K=(\gamma-1)E_0$:

$$
\frac{E-pc}{K} = \frac{\gamma(1-\beta)}{\gamma-1} = 0{,}01
$$

Esta ecuación se resuelve por tanteo:

$$
\beta = 0{,}9913, \qquad \gamma = 7{,}60
$$

La velocidad mínima es $0{,}991c$ y no depende de la masa de la partícula.

b) Para el protón, el momento es

$$
p = \frac{\gamma\beta E_0}{c} = 7{,}60\times0{,}9913\times0{,}9383\ \text{GeV}/c = 7{,}07\ \text{GeV}/c = 3{,}78\times10^{-18}\ \text{kg·m/s}
$$

y la energía cinética es

$$
K = (\gamma-1)E_0 = 6{,}60\times0{,}9383 = 6{,}20\ \text{GeV}
$$

{{< /details >}}

## Problema 13

**(6-17)** (a) Calcule la máxima velocidad que debe tener una partícula para que
su energía cinética se pueda escribir como $K=\frac12m_0v^2$ con un error no
mayor del 1 %.

(b) Bajo estas circunstancias, calcule el momento y la energía cinética de un
electrón.

{{< details "Solución" >}}

a) Del [problema 10](#problema-10), el error relativo es $\frac34\beta^2$:

$$
\frac34\beta^2 = 0{,}01 \quad\Rightarrow\quad \beta = 0{,}115, \qquad v = 0{,}115c = 3{,}5\times10^{7}\ \text{m/s}
$$

b) Para un electrón a esa velocidad, $\gamma=1{,}0067$:

$$
p = \gamma\beta\,\frac{E_0}{c} = 0{,}059\ \text{MeV}/c = 3{,}2\times10^{-23}\ \text{kg·m/s}, \qquad K = (\gamma-1)E_0 = 3{,}4\ \text{keV}
$$

{{< /details >}}

## Problema 14

**(6-21)** El momento de un protón que se mueve en una trayectoria circular y
perpendicular a un campo magnético de 1,00 T tiene una magnitud constante de
$2{,}40\times10^{22}$ kg·m/s. Calcule: (a) el radio del círculo y (b) la energía
cinética del protón.

**Nota:** al exponente impreso le falta el signo menos. La solución usa
$2{,}40\times10^{-22}$ kg·m/s, que da el radio de 1,5 mm de la respuesta del
libro.

{{< details "Solución" >}}

a) La fuerza magnética es la fuerza centrípeta, $evB=pv/r$:

$$
r = \frac{p}{eB} = \frac{2{,}40\times10^{-22}}{1{,}602\times10^{-19}\times1{,}00} = 1{,}50\times10^{-3}\ \text{m}
$$

b) La velocidad es $p/m_p=1{,}4\times10^{5}$ m/s, mucho menor que $c$:

$$
K = \frac{p^2}{2m_p} = \frac{(2{,}40\times10^{-22})^2}{2\times1{,}673\times10^{-27}} = 1{,}72\times10^{-17}\ \text{J} = 107\ \text{eV}
$$

{{< /details >}}
