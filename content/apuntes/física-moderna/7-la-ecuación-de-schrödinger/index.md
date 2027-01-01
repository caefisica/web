---
title: "La ecuación de Schrödinger"
description:
  "La función de onda y su interpretación, la ecuación de Schrödinger, la
  partícula libre, la partícula en una caja y los niveles del oscilador."
lead:
  "La función de onda y su interpretación, la ecuación de Schrödinger, la
  partícula libre, la partícula en una caja y los niveles del oscilador."
date: 2026-12-31T22:00:00-05:00
draft: false
weight: 70
types: ["física"]
---

De Broglie dio a cada partícula una longitud de onda, y los experimentos de
difracción confirmaron que la onda es real. Pero una longitud de onda no es una
teoría. Falta la ley que diga cómo es la onda en cada situación: qué forma toma
cuando el electrón está en un átomo, en una molécula o en un metal, y por qué
solo ciertas energías aparecen.

Esa ley es la ecuación de Schrödinger. No se deduce de la mecánica clásica: es
una ley nueva, del mismo rango que las de Newton, y su justificación es que sus
consecuencias coinciden con la naturaleza. En una dimensión, para un estado de
energía $E$ definida, se escribe

$$
\boxed{
-\frac{\hbar^2}{2m}\frac{d^2\psi}{dx^2}+U(x)\,\psi=E\psi
} \tag{1}
$$

donde $U(x)$ es la energía potencial y $\psi(x)$ es la **función de onda**.
Todas las soluciones de este capítulo salen de aplicarla a un potencial
concreto.

## Qué es la función de onda

La $\psi$ no es una onda de materia como el agua es una onda de agua. Su
interpretación, debida a Born, es probabilística:

La cantidad $|\psi(x)|^2\,dx$ es la probabilidad de encontrar la partícula en el
intervalo pequeño $dx$ en torno a $x$. Como la partícula está en alguna parte,
la probabilidad total es uno:

$$
\int_{-\infty}^{\infty}|\psi(x)|^2\,dx=1. \tag{2}
$$

Esta condición de **normalización** fija la escala de $\psi$. La fase, en
cambio, es libre: multiplicar $\psi$ por $i$ o por cualquier factor de módulo
uno no cambia $|\psi|^2$ y por tanto no cambia nada observable. Una función
característica como

$$
\psi_1(x)=i\sqrt{\frac2L}\,\operatorname{sen}\frac{\pi x}{L} \tag{3}
$$

tiene densidad de probabilidad $\tfrac2L\operatorname{sen}^2(\pi x/L)$: el
factor $i$ desaparece al multiplicar por el conjugado.

La interpretación probabilística no es una confesión de ignorancia. La teoría no
dice "la partícula está en un punto pero no sabemos cuál". Dice que antes de la
medida no hay cuál: solo hay distribución de probabilidades.

## Cómo se lee la ecuación

La ecuación (1) parece críptica, pero se lee como una frase sobre la energía. El
primer término representa la energía cinética, porque $-i\hbar\,d/dx$ mide el
momento y su cuadrado da $\hat p^2/2m$. El segundo es la potencial. La suma,
aplicada a $\psi$, debe dar la energía total por $\psi$: un estado de energía
definida es aquel en que la cuenta cierra en cada punto.

Hay una lectura geométrica todavía más útil. Despejando la curvatura,

$$
\frac{d^2\psi}{dx^2}=\frac{2m}{\hbar^2}\,(U-E)\,\psi. \tag{4}
$$

Donde la energía alcanza, $E>U$, el lado derecho tiene signo opuesto a $\psi$:
la curva se dobla hacia el eje y la función **oscila**. Donde no alcanza, $E<U$,
la curvatura tiene el signo de $\psi$: la curva se aleja del eje y la función
crece o decae exponencialmente, y solo la solución que **decae** es admisible.
Casi toda la física de este capítulo está en esa frase: las regiones permitidas
oscilan, las prohibidas decaen.

## La partícula libre

El caso más simple es $U=0$: ninguna fuerza actúa. La ecuación queda
$\psi''=-k^2\psi$ con $k^2=2mE/\hbar^2$, y sus soluciones son las ondas planas

$$
\psi=Ae^{ikx}+Be^{-ikx},
\qquad
E=\frac{\hbar^2k^2}{2m}. \tag{5}
$$

El momento es $p=\hbar k$, así que $\lambda=2\pi/k=h/p$: la ecuación devuelve a
De Broglie. Cualquier energía positiva es posible —el espectro de la partícula
libre es continuo— y la onda plana se extiende por todo el espacio. No se puede
normalizar, por la misma razón del capítulo anterior: una partícula localizada
no es una onda plana sino un paquete de ellas.

## La partícula en una caja

El primer potencial interesante es el pozo infinito de ancho $L$. Dentro, $U=0$.
Fuera, el potencial es infinito: la partícula no puede estar ahí, así que
$\psi=0$ fuera de la caja. La continuidad de la función impone las condiciones
de contorno

$$
\psi(0)=0,
\qquad
\psi(L)=0. \tag{6}
$$

Dentro rige la ecuación de la partícula libre, cuyas soluciones son senos y
cosenos de $kx$. La condición en $x=0$ elimina el coseno; la de $x=L$ exige
$kL=n\pi$. Solo quedan las funciones

$$
\boxed{
\psi_n(x)=\sqrt{\frac2L}\,\operatorname{sen}\frac{n\pi x}{L},
\qquad n=1,2,3,\ldots
} \tag{7}
$$

ya normalizadas: el factor $\sqrt{2/L}$ sale de imponer (2). Son las mismas
formas que los armónicos de una cuerda de guitarra fija por sus extremos, y la
razón es la misma: solo las ondas que anulan en los bordes sobreviven. La
longitud de onda permitida obedece $L=n\lambda/2$ —un número entero de medias
longitudes cabe en la caja— y esa condición es la versión en línea recta de la
onda que cierra sobre la órbita de Bohr.

Como $k_n=n\pi/L$, las energías salen de (5):

$$
\boxed{
E_n=\frac{\hbar^2k_n^2}{2m}=\frac{n^2h^2}{8mL^2},
\qquad n=1,2,3,\ldots
} \tag{8}
$$

Aquí aparece la cuantización sin ningún postulado extra: no se cuantiza la
energía porque sí, sino porque solo ciertas ondas caben. El estado fundamental
es $n=1$ y no puede ser $n=0$, porque $\psi_0=0$ en todas partes no describe
ninguna partícula. Por eso existe la energía de punto cero: ni siquiera en su
estado más bajo la partícula está en reposo. Es exactamente el precio del
confinamiento que el principio de incertidumbre anticipaba.

**Ejemplo.** Un electrón en una caja algo mayor que un átomo,
$L=5\times10^{-10}\ \text m$, tiene

$$
E_1=\frac{h^2}{8m_eL^2}
=\frac{(6{,}626\times10^{-34})^2}{8\times9{,}11\times10^{-31}\times(5\times10^{-10})^2}
=1{,}5\ \text{eV}. \tag{9}
$$

La escala es la de las energías atómicas: los electronvoltios salen solos al
meter en la caja una partícula ligera en distancias atómicas. Las transiciones
también son calculables. Entre el segundo y el primer nivel, $\Delta
E=E_2-E_1=3E_1=4{,}5\ \text{eV}$, un fotón ultravioleta de $\lambda=hc/\Delta
E=275\ \text{nm}$.

{{< svg src="caja.typ" alt="Un pozo infinito con tres niveles de energía. En cada nivel se dibuja su función de onda: medio arco de seno en el primero, un arco completo en el segundo, arco y medio en el tercero." caption="Los tres primeros estados de la partícula en una caja, cada uno dibujado a la altura de su energía. Las energías crecen como $n^2$ y las ondas son los armónicos de la caja." >}}

La figura muestra otra predicción sin análogo clásico. La densidad $|\psi_n|^2$
no es uniforme: en el estado fundamental la partícula prefiere el centro de la
caja, y en el primer excitado tiene un **nodo** exacto en el centro —ahí no
aparece nunca— con dos lóbulos a los lados. Una partícula clásica pasaría por el
centro igual que por cualquier punto.

## El pozo finito deja escapar la cola

En un pozo real las paredes no son infinitas. Fuera de la caja la energía no
alcanza, $E<U$, y la lectura geométrica de la ecuación dice lo que pasa: la
función no se anula de golpe en la pared, porque un escalón sería una pendiente
infinita, y la pendiente al cuadrado mide energía cinética. Lo que hace es
decaer exponencialmente dentro de la región prohibida.

La consecuencia es extraña y medible: hay probabilidad de encontrar la partícula
donde la mecánica clásica la prohíbe, en la cola que penetra la pared. Si la
barrera es delgada, la cola llega viva al otro lado y la partícula tiene
probabilidad de atravesar una barrera que no tiene energía para saltar: el
efecto túnel. No es un truco matemático — es como emite el núcleo las partículas
alfa y cómo el microscopio de efecto túnel mira átomos uno a uno.

## El oscilador armónico

Cambiando el pozo cuadrado por el potencial elástico $U=\tfrac12m\omega^2x^2$,
la misma ecuación da los niveles del oscilador. La deducción completa requiere
más herramientas, pero el resultado es de una simplicidad memorable:

$$
\boxed{
E_n=\left(n+\frac12\right)\hbar\omega,
\qquad n=0,1,2,\ldots
} \tag{10}
$$

Niveles igualmente espaciados, separados $\hbar\omega$, contados desde $n=0$. El
estado de energía más baja no es cero sino $\tfrac12\hbar\omega$: el mismo valor
que el principio de incertidumbre estimó en el capítulo anterior, minimizando la
suma de las dos energías. Lo que allí fue una estimación afortunada aquí es
exacto, porque el estado fundamental del oscilador es precisamente el paquete
que satura la incertidumbre.

El oscilador aparece por todas partes porque casi todo mínimo de potencial es
cuadrático cerca del fondo: vibraciones de moléculas, átomos en un cristal,
campos cuantizados. La transición entre niveles vecinos absorbe o emite un solo
cuanto $\hbar\omega$.

## En las clases

Este capítulo sigue el hilo de la unidad
[La función de onda de Schrödinger](https://drive.google.com/file/d/1DN7pHb9KYZPBZlmcaZnvnCsDTSVQjD80/view)
de Sthy Flores Daorta: la ecuación para la partícula libre, la partícula en una
caja con sus condiciones de contorno, la normalización y la probabilidad, y el
pozo de potencial finito. Las aplicaciones a nanoestructuras que cierran la
unidad corresponden a cursos posteriores.

## Problemas de práctica

- [Examen final 2020-I
  B]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-b-2020-I#problema-16" >}}),
  problema 16: la densidad de probabilidad de una función con factor de fase.
- [Examen final 2020-I
  B]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-b-2020-I#problema-15" >}}),
  problema 15: la energía del oscilador en el estado $n=3$.
- [Práctica dirigida 10,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-dirigida-10-2020-I#problema-7" >}}),
  problema 7: los niveles de energía de un electrón en una caja de
  $2{,}0\ \text{Å}$ y el fotón de la transición.
- [Práctica dirigida 10,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-dirigida-10-2020-I#problema-8" >}}),
  problema 8: el momento mínimo y su incertidumbre porcentual en la caja.
- [Práctica dirigida 10,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-dirigida-10-2020-I#problema-9" >}}),
  problema 9: un grano de arena en una caja de un milímetro, o por qué el mundo
  clásico no ve la cuantización.

## Preguntas

**1.** Si $\psi$ se multiplica por $e^{i\pi/3}$, ¿qué cambia en las
predicciones? ¿Y si se multiplica por 2?

**2.** ¿Por qué la partícula libre no tiene energías discretas aunque obedece la
misma ecuación que la partícula en la caja?

**3.** ¿Cuántos medios ciclos de la onda caben en la caja para el estado $n=4$?
¿Cuántos nodos tiene dentro?

**4.** La energía de punto cero de la caja crece cuando la caja se achica. ¿Qué
relación tiene esto con el principio de incertidumbre?

**5.** En el estado $n=2$ la partícula nunca aparece en el centro. ¿Cómo puede
pasar de un lado al otro sin estar nunca en el medio?

**6.** ¿Por qué la función de onda no puede tener un escalón en la pared del
pozo finito?

**7.** ¿En qué se diferencia el conteo de niveles del oscilador, que empieza en
$n=0$, del de la caja, que empieza en $n=1$? ¿Qué tienen en común sus energías
mínimas?
