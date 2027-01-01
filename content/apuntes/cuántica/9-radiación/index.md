---
title: "Radiación y transiciones atómicas"
description:
  "La cuantización del campo electromagnético, la interacción dipolar entre la
  luz y un átomo, los coeficientes de Einstein, las reglas de selección y el
  efecto fotoeléctrico."
lead:
  "La cuantización del campo electromagnético, la interacción dipolar entre la
  luz y un átomo, los coeficientes de Einstein, las reglas de selección y el
  efecto fotoeléctrico."
date: 2026-12-31T17:20:00-05:00
draft: false
weight: 90
types: ["física"]
---

Un átomo excitado puede emitir luz aunque no haya ningún fotón incidente que lo
empuje a hacerlo. Ese hecho no se entiende si el campo electromagnético es solo
una fuerza externa clásica: hace falta tratar la radiación como un sistema
cuántico con sus propios grados de libertad. La descripción completa tiene dos
partes: el campo es una colección de osciladores y el átomo se acopla a ellos
sobre todo por su momento dipolar eléctrico.

## El campo como osciladores

En el gauge de Coulomb, $\nabla\cdot\vec A=0$, el potencial vector en un volumen
de cuantización $V$ se expande en modos de vectores de onda $\vec k$ y
polarización $\lambda$:

$$
\hat{\vec A}(\vec r)=\sum_{\vec k,\lambda}\sqrt{\frac{\hbar}{2\epsilon_0\omega_{\vec k}V}}
\left(\hat a_{\vec k,\lambda}\hat\varepsilon_{\vec k,\lambda}e^{i\vec k\cdot\vec r}
+\hat a_{\vec k,\lambda}^\dagger\hat\varepsilon_{\vec k,\lambda}^*e^{-i\vec k\cdot\vec r}\right). \tag{1}
$$

La transversalidad de la radiación libre exige $\vec k\cdot\hat\varepsilon_{\vec
k,\lambda}=0$. Los operadores de cada modo cumplen las reglas del oscilador
armónico,

$$
[\hat a_{\vec k,\lambda},\hat a_{\vec k',\lambda'}^\dagger]
=\delta_{\vec k,\vec k'}\delta_{\lambda,\lambda'}, \tag{2}
$$

y el hamiltoniano del campo libre es

$$
\hat H_{\mathrm{rad}}=\sum_{\vec k,\lambda}\hbar\omega_{\vec k}
\left(\hat a_{\vec k,\lambda}^\dagger\hat a_{\vec k,\lambda}+\frac12\right). \tag{3}
$$

El número de fotones del modo es el valor de $\hat N_{\vec k,\lambda}=\hat
a_{\vec k,\lambda}^\dagger\hat a_{\vec k,\lambda}$. Cada fotón transporta
energía $\hbar\omega$ y momento $\hbar\vec k$. Un campo clásico intenso y
monocromático es un estado coherente con muchos fotones en el mismo modo; una
sola emisión atómica, en cambio, suele producir un fotón en una superposición de
direcciones y polarizaciones.

La energía de punto cero no desaparece cuando el número de fotones es cero. Las
fluctuaciones del vacío actúan sobre el átomo y son la causa profunda de la
emisión espontánea: en el lenguaje de la teoría de perturbaciones, el estado
inicial «átomo excitado y vacío» está acoplado al estado final «átomo de menor
energía y un fotón».

## La aproximación dipolar

Para una partícula de carga $q$ en un potencial vector,

$$
\hat H=\frac{(\hat{\vec p}-q\hat{\vec A})^2}{2m}+V(\hat{\vec r})+\hat H_{\mathrm{rad}}. \tag{4}
$$

En el gauge de Coulomb la interacción lineal en el campo es $-(q/m)\hat{\vec
A}\cdot\hat{\vec p}$. La longitud de onda de la luz visible, cientos de
nanómetros, es mucho mayor que el tamaño atómico, del orden de $a_0$. Por eso el
campo puede evaluarse en la posición del núcleo en vez de variar dentro del
átomo. Es la **aproximación dipolar**. Reescribiendo el operador de momento en
términos de la posición, la perturbación toma la forma del momento dipolar
$\hat{\vec d}=q\hat{\vec r}$ en el campo eléctrico:

$$
\hat H_1(t)=-\hat{\vec d}\cdot\vec E(t). \tag{5}
$$

El término cuadrático $q^2\hat A^2/2m$ es más pequeño para intensidades
ordinarias y domina solo en procesos de dispersión de luz o de fotones
múltiples.

Para un campo polarizado linealmente,

$$
\vec E(t)=\mathcal E_0\hat\varepsilon\cos\omega t,
\qquad
\hat H_1(t)=-(\hat{\vec d}\cdot\hat\varepsilon)\mathcal E_0\cos\omega t. \tag{6}
$$

La amplitud de transición a primer orden es la de una perturbación armónica del
capítulo de [perturbaciones dependientes del
tiempo]({{< relref "/apuntes/cuántica/4-perturbaciones-dependientes-del-tiempo" >}}).
El elemento de matriz relevante es el **momento dipolar de transición**

$$
\vec d_{fi}=\langle f|\hat{\vec d}|i\rangle. \tag{7}
$$

El término resonante de absorción sube al sistema de $i$ a $f$ cuando
$E_f-E_i\approx\hbar\omega$; el de emisión estimulada lo baja cuando
$E_i-E_f\approx\hbar\omega$. Si no hay resonancia, la amplitud oscila y no crece
de manera sostenida.

## Oscilaciones de Rabi

Cerca de la resonancia, un sistema de dos niveles puede tratarse sin la serie
perturbativa. En la aproximación de onda rotante, la probabilidad de encontrar
el átomo excitado después de un tiempo $t$ es

$$
P_e(t)=\frac{\Omega_0^2}{\Omega_0^2+\Delta^2}
\operatorname{sen}^2\left(\frac12\sqrt{\Omega_0^2+\Delta^2}\,t\right), \tag{8}
$$

donde el desajuste es $\Delta=\omega-\omega_{21}$ y la **frecuencia de Rabi** es

$$
\Omega_0=\frac{|\hat\varepsilon\cdot\vec d_{21}|\mathcal E_0}{\hbar}. \tag{9}
$$

En resonancia, $\Delta=0$, el átomo pasa del estado inferior al superior y
regresa periódicamente: la emisión estimulada es la mitad del mismo ciclo. La
fórmula también muestra por qué una perturbación débil y un tiempo corto
reproducen la regla de oro, mientras que un campo intenso puede invertir la
población.

## Los coeficientes de Einstein

En un ensemble de muchos átomos no interesa una sola amplitud sino las
poblaciones $N_1$ y $N_2$ de dos niveles. Einstein separó tres procesos:
absorción, emisión estimulada y emisión espontánea. Si $\rho(\omega)$ es la
densidad espectral de energía de la radiación,

$$
\dot N_2=-A_{21}N_2-B_{21}\rho(\omega_{21})N_2+B_{12}\rho(\omega_{21})N_1. \tag{10}
$$

El detalle microscópico exige que las transiciones de subida y de bajada estén
relacionadas por las degeneraciones $g_i$ de los niveles:

$$
g_1B_{12}=g_2B_{21},
\qquad
A_{21}=\frac{\hbar\omega_{21}^3}{\pi^2c^3}B_{21}, \tag{11}
$$

cuando $\rho$ se mide por unidad de frecuencia angular. La dependencia
$\omega^3$ explica por qué los niveles ultravioleta y de rayos X suelen vivir
mucho menos que una transición visible o infrarroja de momento dipolar parecido.

En el vacío $\rho=0$, pero la ecuación sigue teniendo el término $A_{21}$. La
teoría del campo calcula ese coeficiente como una tasa de emisión hacia todos
los modos del espacio libre. Para un dipolo eléctrico,

$$
\boxed{A_{21}=\frac{\omega_{21}^3}{3\pi\epsilon_0\hbar c^3}
\left|\vec d_{21}\right|^2.} \tag{12}
$$

La vida media del nivel es $\tau=1/\sum_fA_{fi}$, donde la suma recorre todos
los canales de decaimiento abiertos.

## Reglas de selección

La tasa de una transición depende de si $\vec d_{fi}$ se anula. En un átomo con
interacción espín-órbita débil, la posición es un operador vectorial de paridad
impar. Sus componentes se escriben como armónicos esféricos de orden uno:

$$
z=r\sqrt{\frac{4\pi}{3}}Y_1^0,
\qquad
x\pm iy=\mp r\sqrt{\frac{8\pi}{3}}Y_1^{\pm1}. \tag{13}
$$

Para estados $|n,l,m\rangle$ del hidrógeno, la integral angular impone

$$
\boxed{\Delta m=0,\pm1,
\qquad
\Delta l=\pm1.} \tag{14}
$$

La primera condición es la regla general de un operador vectorial; la segunda
combina esa regla de momento angular con la paridad. La transición eléctrica
dipolar también conserva el espín total en la aproximación no relativista,
porque el operador dipolar no actúa sobre el espín.

El ejemplo canónico es $2p\to1s$ del hidrógeno. Su momento dipolar no se anula y
su tasa espontánea es

$$
A_{2p\to1s}\approx6{,}3\times10^8\ \mathrm{s^{-1}},
\qquad
\tau_{2p}\approx1{,}6\ \mathrm{ns}. \tag{15}
$$

En cambio, $2s\to1s$ tiene $\Delta l=0$: es una transición dipolar prohibida. El
nivel $2s$ decae sobre todo por emisión de dos fotones y vive del orden de
$0{,}12\ \mathrm s$, unas ocho órdenes de magnitud más que $2p$. Las reglas de
selección no son prohibiciones absolutas; dicen qué canal domina. Momentos
cuadrupolares, campos externos o efectos relativistas pueden abrir transiciones
mucho más lentas.

## Ionización y efecto fotoeléctrico

Si el estado final está en el continuo, el átomo no emite sino que absorbe un
fotón y pierde un electrón. La regla de oro de Fermi da la tasa hacia los
estados libres de momento $\hbar\vec k$:

$$
w=\frac{2\pi}{\hbar}
|\langle\vec k|\hat H_1|i\rangle|^2\rho(E_{\vec k}), \tag{16}
$$

con la conservación de energía

$$
\frac{\hbar^2k^2}{2m}=\hbar\omega-E_{\mathrm{enlace}}. \tag{17}
$$

Aquí $E_{\mathrm{enlace}}$ es la energía necesaria para arrancar el electrón, o
la función de trabajo en un sólido. La ecuación explica los rasgos esenciales
del efecto fotoeléctrico: hay una frecuencia mínima, la energía cinética máxima
crece linealmente con $\omega$ y aumentar la intensidad aumenta el número de
electrones, no la energía de cada uno. La amplitud depende del momento dipolar
entre el orbital inicial y la onda libre final; la densidad de estados del
continuo convierte esa amplitud en una tasa.

La misma estructura aparece en la fotoproducción de partículas o en la
ionización multielectrónica: una transición resonante a un continuo, con la
energía total conservada solo entre el estado inicial y el final del proceso.

## Problemas de práctica

- [Examen final
  2019-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2019-I" >}}),
  problema 1: el hamiltoniano del campo de radiación y la cancelación de sus
  términos oscilantes.
- [Examen final
  2015-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2015-II" >}}),
  problema 3: la vida media del estado $2p$ del hidrógeno a partir del momento
  dipolar de transición.
