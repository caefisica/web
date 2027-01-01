---
title: "Física Nuclear I: asignación 4 2017-II (Bravo)"
layout: "exam"
exam: "Asignación 4 (Bravo)"
semester: "2017-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/1K61SqXr6WBGhyanifPZenQ10w3mLUiHi/view"
date: 2027-01-01
draft: false
math: true
---

La versión de 2017 de la última asignación: la gota líquida, el modelo de capas
y el muón dentro del núcleo. Para entregar hasta el 27 de noviembre del 2017.

## Problema 1

Calcule la energía de enlace de los nucleídos $^{88}$Kr y $^{142}$Ba usando el
modelo de la gota líquida y compare los resultados con los valores
experimentales.

{{< details "Solución" >}}

La fórmula de Weizsäcker con los coeficientes estándar $a_v=15.8$, $a_s=18.3$,
$a_c=0.714$, $a_a=23.2$ y apareamiento $\delta=12/\sqrt{A}$ MeV:

$$
B=a_vA-a_sA^{2/3}-a_c\frac{Z^2}{A^{1/3}}-a_a\frac{(A-2Z)^2}{A}+\delta
$$

Para el $^{88}$Kr ($Z=36$, par-par): el modelo da $B\approx754$ MeV, es decir
$B/A\approx8.6$ MeV por nucleón, contra el experimental $\approx757$ MeV. Para
el $^{142}$Ba ($Z=56$, par-par): el modelo da $B\approx1170$ MeV contra el
experimental $\approx1175$ MeV.

El acuerdo vuelve a ser del orden del medio por ciento —y esta vez sin números
mágicos de por medio: ni el kriptón-88 ni el bario-142 cierran cascarón, así que
la gota los describe sin los residuos reveladores que mostró el $^{88}$Sr de la
asignación de 2019. La comparación enseña la táctica completa del modelo: donde
acierta es masa líquida, donde falla hay estructura.

{{< /details >}}

## Problema 2

Usando la regla de Schmidt calcule el momento dipolar magnético de $^{137}$Ba.

{{< details "Solución" >}}

El $^{137}$Ba tiene $Z=56$ par y $N=81$ impar: el momento lo lleva el neutrón
desapareado, y como 81 es uno menos que el número mágico 82, el neutrón vive en
la parte alta de la capa —el estado fundamental medido del núcleo es $3/2^+$, es
decir un neutrón $d_{3/2}$. La regla de Schmidt para un neutrón sin momento
orbital propio ($g_l=0$, $g_s=-3.82$) en el caso $j=l-\frac12$:

$$
\mu=\frac{1.91\,j}{j+1}\,\mu_N=\frac{1.91\times1.5}{2.5}\,\mu_N\approx+1.15\,\mu_N
$$

El valor experimental es $+0.94\,\mu_N$. La regla acierta el signo y la escala
pero no el número —exactamente lo esperado de Schmidt: el nucleón desapareado no
vive solo, arrastra al resto del núcleo en su movimiento, y la distancia del
momento medido a las líneas de Schmidt fue históricamente la primera evidencia
cuantitativa de que el núcleo es un sistema de muchos cuerpos correlacionado, no
una suma de partículas independientes.

{{< /details >}}

## Problema 3

Sobre la base del modelo de Bohr deduzca el radio de la primera órbita de un
muón en el caso que esta órbita yazca dentro del volumen nuclear.

{{< details "Solución" >}}

El punto del problema es que dentro del núcleo el potencial ya no es de carga
puntual: la carga está repartida en el volumen, y por el teorema de las capas
esféricas solo actúa la carga interior a la órbita. Para un núcleo de carga $Ze$
uniforme en el radio $R$, la fuerza a distancia $r<R$ del centro es la de la
carga encerrada $Ze(r/R)^3$:

$$
\frac{m_\mu v^2}{r}=\frac{Ze^2}{4\pi\varepsilon_0R^3}\,r
$$

y la regla de Bohr $m_\mu v r=\hbar$ completa el sistema. Despejando:

$$
r^4=\frac{4\pi\varepsilon_0\hbar^2R^3}{m_\mu Ze^2}=\frac{a_0R^3}{207Z}
\quad\Rightarrow\quad
r=\left(\frac{a_0R^3}{207Z}\right)^{1/4}
$$

La órbita interior escala como $R^{3/4}$ en vez de encogerse como $1/Z$: dentro
del núcleo el muón no orbita un punto sino un oscilador —la fuerza proporcional
a $r$ es la del pozo armónico. Es la transición de régimen que el cálculo de la
asignación 2 de 2019 solo rozaba: para $Z\gtrsim47$ la órbita vive dentro de la
carga nuclear y el modelo de Bohr puntual hay que reemplazarlo por este, que es
la primera aproximación real de cómo se miden los radios nucleares con átomos
muónicos.

{{< /details >}}
