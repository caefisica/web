---
title: "El átomo de helio"
description:
  "El estado fundamental del helio: la antisimetría de los dos electrones, la
  integral de repulsión 5/8, la perturbación de primer orden y la carga efectiva
  variacional."
lead:
  "El estado fundamental del helio: la antisimetría de los dos electrones, la
  integral de repulsión 5/8, la perturbación de primer orden y la carga efectiva
  variacional."
date: 2026-12-31T15:30:00-05:00
draft: false
weight: 60
contributors: ["andrea-palacios"]
types: ["física"]
---

El helio es el átomo más simple que la mecánica cuántica no resuelve
exactamente: dos electrones que se repelen entre sí mientras caen hacia el
núcleo. No hace falta resolverlo exactamente para entenderlo. La teoría de
perturbaciones ya da su energía con un error de unos por ciento, y una sola idea
variacional — la carga efectiva — lo reduce a la mitad. El camino pasa por la
integral de repulsión más famosa de la física atómica.

## Dos electrones idénticos

Los electrones son fermiones: el estado total de los dos debe ser antismétrico
ante el intercambio. En el estado fundamental ambos ocupan el orbital $1s$, así
que la parte espacial es simétrica y la de espín debe ser el singlete
antisimétrico,

$$
|s=0\rangle=\frac{{|\uparrow\downarrow\rangle}-{|\downarrow\uparrow\rangle}}{\sqrt2}. \tag{1}
$$

El estado fundamental del helio es el **parahelio**: espín total cero. Los
estados excitados con un electrón en otro orbital admiten también el triplete
simétrico de espín con parte espacial antisimétrica, el **orthohelio**, cuya
energía es menor porque la antisimetría espacial mantiene los electrones
apartados y reduce su repulsión. Esa diferencia es un efecto de intercambio: no
hay ninguna interacción magnética detrás, solo la estadística.

## El hamiltoniano y el punto de partida

En unidades atómicas el hamiltoniano es

$$
\hat H=-\frac12\nabla_1^2-\frac12\nabla_2^2-\frac{Z}{r_1}-\frac{Z}{r_2}+\frac1{r_{12}}, \tag{2}
$$

con $Z=2$ y $r_{12}=|\vec r_1-\vec r_2|$. Sin el último término los electrones
serían independientes, cada uno en un orbital $1s$ hidrogenoide de carga $Z$, y
la energía del par sería el doble de la de un electrón:

$$
E^{(0)}=2\left(-\frac{Z^2}{2}\right)=-Z^2=-4\ \text{Hartree}=-108{,}8\ \text{eV}. \tag{3}
$$

El valor experimental es $-79{,}0$ eV: la repulsión desliga unos 30 eV. El
término $1/r_{12}$ no es pequeño, pero la teoría de perturbaciones de primer
orden ya acerca bastante la respuesta.

## La integral de repulsión

La corrección de primer orden es el valor esperado de $1/r_{12}$ en el estado de
los orbitales independientes. Con orbitales $1s$ de carga efectiva $\tilde Z$ —
que luego servirá para el cálculo variacional — la densidad de cada electrón es
$|\psi_{1s}|^2=(\tilde Z^3/\pi a_0^3)e^{-2\tilde Zr/a_0}$ y la corrección es

$$
F=\frac{e^2}{4\pi\varepsilon_0}\iint\mathrm d^3r_1\,\mathrm d^3r_2\,
\frac{|\psi_{1s}(\vec r_1)|^2|\psi_{1s}(\vec r_2)|^2}{|\vec r_1-\vec r_2|}. \tag{4}
$$

La expansión multipolar del Coulombiano,

$$
\frac1{|\vec r_1-\vec r_2|}=4\pi\sum_{l=0}^\infty\sum_{m=-l}^l\frac1{2l+1}
\frac{r_<^l}{r_>^{l+1}}Y_{lm}^\ast(\theta_2,\phi_2)Y_{lm}(\theta_1,\phi_1), \tag{5}
$$

se simplifica de inmediato: las densidades son esféricas y la integral angular
de un $Y_{lm}$ con $l\neq0$ es cero, así que solo sobrevive el término $l=m=0$,
que vale $1/r_>$. La energía queda en la integral radial

$$
F=\frac{e^2}{4\pi\varepsilon_0}\left(\frac{\tilde Z^3}{\pi a_0^3}\right)^2(4\pi)^2
\int_0^\infty\!\!\mathrm dr_1\int_0^\infty\!\!\mathrm dr_2\,
\frac{r_1^2r_2^2}{r_>}e^{-2\tilde Z(r_1+r_2)/a_0}. \tag{6}
$$

La integral se parte en las regiones $r_1<r_2$ y $r_2<r_1$, iguales por
simetría, y las integrales de exponenciales se hacen por partes. El resultado
exacto es

$$
\boxed{F=\frac58\,\frac{\tilde Z}{a_0}\,\frac{e^2}{4\pi\varepsilon_0}
=\frac58\,\tilde Z\,\alpha^2m_ec^2.} \tag{7}
$$

El factor $5/8$ es la respuesta del problema: cada electrón ve la carga del otro
repartida en una nube esférica, y el promedio de $1/r_{12}$ sobre dos nubes $1s$
es $5/8$ del de dos cargas puntuales a distancia $a_0/\tilde Z$.

## Perturbación de primer orden

Para el helio con los orbitales de carga $Z=2$, la corrección es
$F=(5/8)(2)=1{,}25$ Hartree y la energía total

$$
E=-Z^2+\frac{5Z}{8}=-4+1{,}25=-2{,}75\ \text{Hartree}=-74{,}8\ \text{eV}, \tag{8}
$$

contra los $-79{,}0$ eV experimentales. El error es del 5 %: nada mal para una
perturbación nada pequeña.

## La carga efectiva variacional

Un electrón apantalla parcialmente el núcleo para el otro: cada uno debería ver
una carga menor que $Z$. La idea variacional es tomar la carga del orbital
$\tilde Z$ como parámetro libre y minimizar el valor esperado del hamiltoniano
exacto (2). El cinético y la atracción nuclear se calculan como antes pero
separando $\tilde Z$ de la carga verdadera:

$$
E(\tilde Z)=\tilde Z^2-2Z\tilde Z+\frac58\tilde Z\quad\text{Hartree}. \tag{9}
$$

El primer término es la energía cinética del par — cada electrón en un orbital
de carga $\tilde Z$ aporta $\tilde Z^2/2$ —, el segundo la atracción hacia el
núcleo real de carga $Z$, y el tercero la repulsión (7). El mínimo está en

$$
\frac{\mathrm dE}{\mathrm d\tilde Z}=2\tilde Z-2Z+\frac58=0
\quad\Longrightarrow\quad
\tilde Z=Z-\frac5{16}. \tag{10}
$$

Para el helio, $\tilde Z=27/16\approx1{,}69$: el apantallamiento quita $5/16$ de
carga nuclear. La energía mínima es

$$
E_{\mathrm{var}}=-\left(Z-\frac5{16}\right)^2=-2{,}85\ \text{Hartree}=-77{,}5\ \text{eV}, \tag{11}
$$

a menos de 2 eV del valor experimental, con una sola integral y una sola
derivada. El principio variacional garantiza que el resultado es una cota
superior: ningún estado de prueba da una energía menor que la verdadera, y la
mejora sobre la perturbación de primer orden muestra cuánto del error venía de
usar la carga desnuda.

## Problemas de práctica

Los exámenes del curso trabajan las mismas herramientas:

- [Examen final
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2022-I" >}}),
  problema 4: el valor esperado de la interacción coulombiana de dos fermiones
  en segunda cuantización, con las integrales directa y de intercambio.
- [Examen final
  2015-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2015-II" >}}),
  problemas 1 y 2: autoestados de varios fermiones.
- [Examen parcial
  2012-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2012-I" >}}),
  problema 4: el vector de estado de partículas indistinguibles.
