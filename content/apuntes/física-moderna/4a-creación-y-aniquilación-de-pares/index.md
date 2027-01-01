---
title: "Creación y aniquilación de pares"
description:
  "La conversión de un fotón en un electrón y un positrón, el papel del núcleo,
  el umbral de 1,022 MeV y la radiación de aniquilación de 0,511 MeV."
lead:
  "La conversión de un fotón en un electrón y un positrón, el papel del núcleo,
  el umbral de 1,022 MeV y la radiación de aniquilación de 0,511 MeV."
date: 2027-01-01T12:00:00-05:00
draft: false
weight: 45
types: ["física"]
---

El efecto fotoeléctrico y el efecto Compton muestran cómo un fotón entrega
energía a un electrón. Falta una posibilidad más radical: que la energía del
fotón no se reparta entre partículas ya existentes, sino que se convierta en
partículas nuevas.

La conversión es posible, pero no de cualquier manera. Un fotón no puede
convertirse en un solo electrón, porque la carga eléctrica se conserva. La
partícula compañera debe tener la misma masa y carga opuesta: el **positrón**.
Dirac predijo su existencia al estudiar las soluciones relativistas del
electrón, y Anderson lo identificó en 1932 en las trazas de una cámara de
niebla: se curvaban como las de un electrón, pero en el sentido contrario dentro
del campo magnético.

## Un fotón sí puede crear materia

El proceso es la **creación de pares**:

$$
\boxed{\gamma \rightarrow e^- + e^+} \tag{1}
$$

No ocurre en el vacío como la ecuación sugiere a simple vista. Ocurre cuando el
fotón atraviesa la materia y siente el campo eléctrico intenso de un núcleo.
Antes hay un fotón con energía $E_\gamma=h\nu$; después hay un electrón, un
positrón y un núcleo que retrocede ligeramente:

$$
E_\gamma = E_{e^-} + E_{e^+} + K_N. \tag{2}
$$

El núcleo apenas cambia la cuenta de energía. Su masa es miles o decenas de
miles de veces la del electrón, así que puede llevarse un momento apreciable con
una energía cinética muy pequeña. Su papel no es energético, sino de momento.

### Por qué el vacío no basta

Imaginemos el proceso en el sistema en que el par creado no tiene momento total.
Ese sistema siempre existe para dos partículas con masa: allí el electrón y el
positrón salen en direcciones opuestas y sus momentos se cancelan.

Un solo fotón no tiene ese sistema. Su momento es $p=E/c$ en todo sistema
inercial; no hay transformación de Lorentz que lo reduzca a cero. Por eso la
reacción (1), sin ningún otro participante, no puede conservar simultáneamente
la energía y el momento. El núcleo cercano recibe la diferencia de momento y
hace posible el proceso.

La probabilidad crece con la energía del fotón y con la carga nuclear $Ze$,
porque el campo que media la conversión es más intenso cerca de un núcleo
pesado. En un haz de rayos gamma, la creación de pares domina la absorción a
energías altas, después del efecto fotoeléctrico a bajas energías y del efecto
Compton en la zona intermedia.

## El umbral de 1,022 MeV

La energía mínima aparece cuando el electrón y el positrón se crean casi sin
energía cinética y el retroceso del núcleo se desprecia. Entonces el fotón debe
pagar dos masas en reposo:

$$
\boxed{
E_{\gamma,\text{mín}} = 2m_ec^2 = 1{,}022\ \text{MeV}
} \tag{3}
$$

La longitud de onda máxima del fotón corresponde a ese umbral:

$$
\lambda_\text{máx}
=\frac{hc}{2m_ec^2}
=\frac{h}{2m_ec}
=1{,}213\times10^{-12}\ \text{m}. \tag{4}
$$

Un gamma de mayor energía reparte el exceso como energía cinética del par:

$$
K_{e^-}+K_{e^+}\simeq E_\gamma-1{,}022\ \text{MeV}. \tag{5}
$$

No hay una regla única para el reparto: una misma energía inicial admite
electrones rápidos con positrones lentos y la configuración simétrica. En la
cámara de niebla las dos trazas se curvan en sentidos opuestos. Si el campo
magnético es $B$ y una traza tiene radio $r$, su momento es

$$
p=eBr, \tag{6}
$$

y la energía total de la partícula se calcula con

$$
E=\sqrt{(pc)^2+(m_ec^2)^2}. \tag{7}
$$

## El positrón no vive mucho

El positrón es estable si está aislado, pero la materia ordinaria está llena de
electrones. Al atravesarla pierde energía por colisiones, se frena y acaba cerca
de un electrón. Los dos pueden formar por un instante el **positronio**, un
sistema ligado parecido al hidrógeno pero sin protón: dos partículas de masa
igual giran alrededor de su centro de masa común.

El final es la **aniquilación de pares**:

$$
\boxed{e^- + e^+ \rightarrow \gamma + \gamma} \tag{8}
$$

¿Por qué dos fotones? Uno solo vuelve a chocar con la conservación del momento.
En el sistema del centro de masa del par el momento inicial es cero; un único
fotón final tendría momento distinto de cero. Dos fotones sí pueden salir en
direcciones opuestas con momentos que se cancelan. También hay aniquilaciones
con tres fotones, menos frecuentes, y una aniquilación junto a un núcleo puede
producir un solo fotón porque el núcleo recibe el momento faltante.

## Los dos fotones de 0,511 MeV

Cuando el electrón y el positrón están casi en reposo, la energía inicial es
solo la de sus dos masas, $2m_ec^2$. Si los dos fotones salen en direcciones
opuestas, la simetría impone que tengan la misma energía:

$$
2m_ec^2 = 2E_\gamma
\quad\Longrightarrow\quad
\boxed{E_\gamma=m_ec^2=0{,}511\ \text{MeV}}. \tag{9}
$$

La longitud de onda de cada fotón es la longitud de onda de Compton del
electrón:

$$
\lambda=\frac{hc}{m_ec^2}=\frac{h}{m_ec}
=2{,}426\times10^{-12}\ \text{m}. \tag{10}
$$

Si el par se aniquila en movimiento, el total sigue siendo el mismo, pero los
fotones no tienen por qué ser iguales en el laboratorio. El que sale hacia
adelante se desplaza al azul y el que sale hacia atrás al rojo. La conservación
de la energía no exige dos energías iguales en un sistema arbitrario; exige que
la suma, junto con el momento, sea correcta.

El fotón de aniquilación puede volver a interactuar. En una dispersión de
Compton hacia atrás, su energía final cumple

$$
\frac1{E'}=\frac1{E}+\frac{1-\cos180^\circ}{m_ec^2}
=\frac1{E}+\frac2{m_ec^2}. \tag{11}
$$

Si el fotón incidente es precisamente el de aniquilación, $E=m_ec^2$, entonces
$E'=m_ec^2/3=0{,}170\ \text{MeV}$. Este número aparece una y otra vez en los
exámenes porque conecta tres hechos del mismo fenómeno: masa en reposo,
aniquilación y dispersión de Compton.

## La señal médica del positrón

La pareja de fotones de 0,511 MeV que salen en sentidos opuestos es una firma
tan característica que se usa para localizar la aniquilación. En la tomografía
por emisión de positrones (PET) se introduce un radioisótopo que emite
positrones; cada positrón se aniquila muy cerca del lugar donde se produjo. Dos
detectores opuestos registran los fotones casi simultáneamente y la línea que
los une reconstruye la posición de la fuente. La imagen no usa una radiación
externa: la geometría misma de la aniquilación es el instrumento.

## Problemas de práctica

- [Examen final 2020-I
  A]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-a-2020-I#problema-9" >}}),
  problema 9: la longitud de onda máxima para crear un par.
- [Examen final 2020-I
  A]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-a-2020-I#problema-2" >}}),
  problema 2: la longitud de onda de los fotones de aniquilación.
- [Examen final 2020-I
  A]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-a-2020-I#problema-1" >}}),
  problema 1: un fotón de aniquilación después de una dispersión de Compton.
- [Práctica 2,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-2-2020-I#problema-2" >}}),
  problema 2: la aniquilación de un electrón y un positrón que llegan a
  $0{,}80c$ en direcciones opuestas.

## Preguntas

**1.** ¿Qué ley de conservación prohíbe convertir un fotón en un solo electrón?
¿Qué ley impide convertirlo en un par en el vacío?

**2.** ¿Por qué el núcleo puede recibir bastante momento sin llevarse mucha
energía?

**3.** Un fotón de 3,0 MeV crea un par. ¿Cuánta energía cinética total,
aproximadamente, se reparten el electrón y el positrón?

**4.** ¿Por qué las trazas del electrón y del positrón se curvan en sentidos
opuestos en una cámara de niebla?

**5.** ¿Por qué la aniquilación en reposo produce dos fotones de energías
iguales? ¿Sigue siendo necesario que sean iguales si el par se mueve?

**6.** ¿Qué relación hay entre la longitud de onda de un fotón de aniquilación y
la longitud de onda de Compton del electrón?

## Bibliografía

- Vicente Acosta, Clyde L. Cowan y B. J. Graham, _Essentials of Modern Physics_,
  Harper & Row. Capítulo 9.
- Stephen T. Thornton y Andrew Rex, _Modern Physics for Scientists and
  Engineers_, 4.ª edición, Cengage. Sección 3.9.
- Arthur Beiser, _Conceptos de física moderna_, McGraw-Hill. Sección 2.6.
