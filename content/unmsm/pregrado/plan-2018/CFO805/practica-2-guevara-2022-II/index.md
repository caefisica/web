---
title: "Astronomía y Astrofísica: práctica 2, 2022-II (Guevara)"
layout: "exam"
exam: "Práctica 2 (Guevara)"
semester: "2022-II"
author: "walter-robert-guevara-day"
original: "https://drive.google.com/file/d/1DrjPGLopHKcuadUMnjSWWutc9dS1uxdU/view"
date: 2026-12-22
draft: false
math: true
---

Los problemas 1 a 8 tratan sobre sistemas de coordenadas locales. Los problemas
9 a 13, sobre transformaciones de coordenadas locales.

En las soluciones, el acimut $A$ se mide desde el norte hacia el este y el
ángulo horario $H$, desde el meridiano superior hacia el oeste. Algunos libros
miden el acimut desde el sur hacia el oeste. Para pasar de una convención a la
otra se suman o se restan $180^\circ $.

En las figuras, el horizonte va en azul; el ecuador celeste y el eje del mundo,
en naranja. El punto grande es el astro. El arco azul grueso es su vertical y el
arco naranja grueso, su círculo horario. La línea punteada queda detrás de la
esfera.

## Problema 1

Defina y grafique sobre una esfera celeste el sistema de coordenadas
**horizontal** e indique:

**a)** el punto de origen de medida, sobre qué círculo máximo y en qué sentido
se mide cada coordenada.

**b)** los valores máximo y mínimo que pueden adoptar las coordenadas.

{{< details "Solución" >}}

El sistema horizontal tiene como plano fundamental el horizonte y como polos el
cenit y el nadir. Sus coordenadas son el acimut $A$ y la altura $h$. La figura
del [problema 10](#problema-10) muestra las dos.

**a)** El **acimut** se mide sobre el horizonte, desde el punto norte y hacia el
este, hasta el pie del vertical del astro. La **altura** se mide sobre ese
vertical, desde el horizonte hasta el astro: es positiva hacia el cenit y
negativa hacia el nadir. En lugar de la altura se puede usar la distancia
cenital, $z = 90^\circ - h$, que se mide desde el cenit.

**b)** Los límites son:

$$
0^\circ  \le A \lt 360^\circ  \qquad -90^\circ  \le h \le 90^\circ  \qquad 0^\circ  \le z \le 180^\circ
$$

{{< /details >}}

## Problema 2

Responda:

**a)** Indique el valor del acimut correspondiente a los puntos cardinales.

**b)** Indique el acimut y la altura de los polos celestes.

**c)** Indique el acimut y la altura del cenit.

{{< details "Solución" >}}

**a)** Norte: $0^\circ $. Este: $90^\circ $. Sur: $180^\circ $. Oeste:
$270^\circ $.

**b)** Para un lugar de latitud $\varphi$, con signo:

- Polo norte celeste: $A = 0^\circ $, $h = \varphi$.
- Polo sur celeste: $A = 180^\circ $, $h = -\varphi$.

En el hemisferio sur $\varphi$ es negativa, así que el polo sur queda sobre el
horizonte y el norte, debajo.

**c)** La altura del cenit es $h = 90^\circ $. Su acimut no está definido,
porque todos los verticales pasan por él.

{{< /details >}}

## Problema 3

Ubique en la esfera celeste un astro con las siguientes coordenadas horizontales
para un observador ubicado a la latitud $\varphi$ dada.

- a) $A = 160^\circ $, $z = 100^\circ $, $\varphi = -30^\circ $
- b) $A = 90^\circ $, $h = 20^\circ $, $\varphi = 60^\circ $
- c) $A = 210^\circ $, $h = 60^\circ $, $\varphi = -45^\circ $
- d) $A = 315^\circ $, $h = 0^\circ $, $\varphi = -10^\circ $

{{< details "Solución" >}}

Primero se ubica el polo elevado, a una altura $|\varphi|$ sobre el punto norte
(si $\varphi \gt 0$) o sobre el punto sur (si $\varphi \lt 0$). Después se
avanza $A$ sobre el horizonte, desde el norte hacia el este, y se sube $h$ por
el vertical.

{{< svg src="astros-horizontales.typ" alt="Cuatro esferas celestes con la posición de cada astro, su vertical y su círculo horario" >}}

- a) $h = 90^\circ - 100^\circ = -10^\circ $: el astro está bajo el horizonte,
  entre el sur y el este.
- b) Está justo sobre el punto este, a $20^\circ $ de altura.
- c) Está alto, entre el sur y el oeste.
- d) Está en el horizonte, en el punto noroeste. En ese instante se pone.

{{< /details >}}

## Problema 4

Defina y grafique sobre una esfera celeste el sistema de coordenadas
**ecuatorial local** e indique:

**a)** el punto de origen de medida, sobre qué círculo y en qué sentido se mide
cada coordenada.

**b)** los valores máximo y mínimo que pueden tomar las coordenadas.

{{< details "Solución" >}}

El sistema ecuatorial local tiene como plano fundamental el ecuador celeste y
como polos los polos celestes. Sus coordenadas son el ángulo horario $H$ y la
declinación $\delta$. La figura del [problema 10](#problema-10) muestra el
círculo horario del astro.

**a)** El **ángulo horario** se mide sobre el ecuador, desde su intersección con
el meridiano superior y hacia el oeste, hasta el círculo horario del astro.
Crece con el tiempo. La **declinación** se mide sobre el círculo horario, desde
el ecuador hasta el astro: es positiva hacia el polo norte y negativa hacia el
polo sur. También se usa la distancia polar norte, $P = 90^\circ - \delta$.

**b)** Los límites son:

$$
0^{\text{h}} \le H \lt 24^{\text{h}} \qquad -90^\circ  \le \delta \le 90^\circ  \qquad 0^\circ  \le P \le 180^\circ
$$

{{< /details >}}

## Problema 5

Ubique en la esfera celeste un astro con las siguientes coordenadas ecuatoriales
locales para un observador ubicado a la latitud $\varphi$ dada.

- a) $H = 6^{\text{h}}$, $\delta = 60^\circ $, $\varphi = 35^\circ $
- b) $H = 11^{\text{h}}$, $\delta = -45^\circ $, $\varphi = 35^\circ $
- c) $H = 20^{\text{h}}$, $\delta = -10^\circ $, $\varphi = -45^\circ $
- d) $H = 0^{\text{h}}$, $\delta = 25^\circ $, $\varphi = -10^\circ $

{{< details "Solución" >}}

Se ubica el polo elevado y se traza el ecuador. Desde el meridiano superior se
avanza $H$ hacia el oeste ($1^{\text{h}} = 15^\circ $) y se recorre $\delta$ por
el círculo horario.

{{< svg src="astros-ecuatoriales.typ" alt="Cuatro esferas celestes con la posición de cada astro, su vertical y su círculo horario" >}}

Las [fórmulas del problema 10](#problema-10) dan la altura y el acimut de cada
uno:

- a) $h = 29^\circ 47'$, $A = 324^\circ 49'$: visible, hacia el noroeste.
- b) $h = -74^\circ 49'$, $A = 224^\circ 19'$: muy por debajo del horizonte.
- c) $h = 28^\circ 6'$, $A = 75^\circ 12'$: visible, del lado este, todavía
  subiendo.
- d) $h = 55^\circ $, $A = 0^\circ $: en su culminación superior, al norte del
  cenit.

{{< /details >}}

## Problema 6

Para observadores ubicados en dos latitudes diferentes, $+40^\circ $ y
$-40^\circ $, determinar los rangos de declinación que tendrán:

**a)** Las estrellas que permanecen sobre el horizonte las 24 horas. ¿Cómo se
llaman estas estrellas?

**b)** Las estrellas que son visibles más de 12 horas pero menos de 24 horas.

**c)** Las estrellas que solo pueden ser visibles menos de 12 horas.

**d)** Las estrellas que para dicho observador nunca son visibles, es decir,
permanecen siempre debajo del horizonte.

{{< details "Solución" >}}

Un astro sale o se pone cuando $h = 0$. Su ángulo horario en ese instante
cumple:

$$
\cos H_0 = -\tan\varphi\,\tan\delta
$$

El astro está $2H_0$ sobre el horizonte. Si $\delta = 0$, son 12 horas. Si
$\delta$ tiene el signo de $\varphi$, son más. Cuando $|\delta| =
90^\circ - |\varphi| = 50^\circ $, el paralelo es tangente al horizonte y ya no
lo corta.

|                        | $\varphi = +40^\circ $              | $\varphi = -40^\circ $              |
| ---------------------- | ----------------------------------- | ----------------------------------- |
| a) Siempre visibles    | $\delta \gt 50^\circ $              | $\delta \lt -50^\circ $             |
| b) Entre 12 y 24 horas | $0^\circ \lt \delta \lt 50^\circ $  | $-50^\circ \lt \delta \lt 0^\circ $ |
| c) Menos de 12 horas   | $-50^\circ \lt \delta \lt 0^\circ $ | $0^\circ \lt \delta \lt 50^\circ $  |
| d) Nunca visibles      | $\delta \lt -50^\circ $             | $\delta \gt 50^\circ $              |

Las estrellas del caso a) se llaman **circumpolares**.

{{< /details >}}

## Problema 7

Determinar desde qué latitudes de la Tierra puede observarse totalmente la Cruz
del Sur. Esta constelación está ubicada entre los límites de declinación
$\delta_1 = -55^\circ $ y $\delta_2 = -64^\circ $.

{{< details "Solución" >}}

Un astro llega a verse si su altura en la culminación superior es positiva:

$$
h = 90^\circ  - |\varphi - \delta| \gt 0
$$

Hacia el norte, la condición más exigente es la del extremo más austral,
$\delta_2 = -64^\circ $:

$$
\varphi \lt 90^\circ  - 64^\circ  = 26^\circ
$$

Hacia el sur no hay límite: en el polo sur la constelación está siempre entre
$55^\circ $ y $64^\circ $ de altura. La Cruz del Sur se puede ver completa desde
todas las latitudes al sur de $26^\circ $ N.

Además, es circumpolar completa donde lo es su extremo más boreal, $\delta_1 =
-55^\circ $. Eso ocurre al sur de $\varphi = -35^\circ $.

{{< /details >}}

## Problema 8

Conociendo que la _distancia polar norte_ de un astro (distancia angular entre
un astro y el Polo Norte celeste) es $P = 20^\circ 15' 43''$, indicar el valor
que tomará su distancia cenital en el instante de su culminación inferior, para
un observador ubicado a una latitud de $\varphi = +73^\circ $.

{{< details "Solución" >}}

El cenit está a $90^\circ - \varphi = 17^\circ $ del polo norte celeste. En la
culminación inferior el astro está sobre el meridiano, al otro lado del polo,
así que las distancias se suman:

$$
z = (90^\circ  - \varphi) + P = 17^\circ  + 20^\circ  15' 43'' = 37^\circ  15' 43''
$$

La altura es $h = 52^\circ 44' 17''$: el astro es circumpolar.

{{< /details >}}

## Problema 9

Dibujar un triángulo esférico indicando sus elementos (arcos y ángulos) y
escribir las fórmulas de trigonometría esférica que los relacionan (teorema del
seno, del coseno y fórmula de los cinco elementos).

{{< details "Solución" >}}

Los lados $a$, $b$, $c$ son arcos de circunferencia máxima, medidos como ángulos
desde el centro. Los ángulos $\hat{A}$, $\hat{B}$, $\hat{C}$ están en los
vértices opuestos a cada lado. La figura muestra el triángulo que más se usa en
astronomía, el de posición, con vértices en el polo elevado, el cenit y el
astro.

{{< svg src="triangulo-de-posicion.typ" alt="Triángulo esférico con vértices en el cenit, el polo elevado y el astro. Los lados son 90° menos el valor absoluto de φ, p y z, y los ángulos son α_Z, H' y q" >}}

Teorema del seno:

$$
\frac{\sin a}{\sin \hat{A}} = \frac{\sin b}{\sin \hat{B}} = \frac{\sin c}{\sin \hat{C}}
$$

Teorema del coseno:

$$
\cos a = \cos b\,\cos c + \sin b\,\sin c\,\cos \hat{A}
$$

Fórmula de los cinco elementos:

$$
\sin a\,\cos \hat{B} = \cos b\,\sin c - \sin b\,\cos c\,\cos \hat{A}
$$

Las demás se obtienen al permutar las letras.

{{< /details >}}

## Problema 10

Responda:

**a)** Dibujar la esfera celeste para un observador que se encuentra en un lugar
de latitud $\varphi$ del hemisferio sur y marque en ella la posición de un astro
con acimut $A$ y altura $h$ sobre el horizonte. Luego indique sus coordenadas
ecuatoriales locales, $\delta$ y $H$.

**b)** A partir del triángulo de posición, deduzca las expresiones que le
permitan transformar las coordenadas horizontales locales acimut y altura de
este astro en sus correspondientes coordenadas ecuatoriales locales, ángulo
horario ($H$) y declinación ($\delta$).

{{< details "Solución" >}}

**a)** La figura usa $\varphi = -35^\circ $, $A = 75^\circ $ y $h = 35^\circ $.

{{< svg src="astro-hemisferio-sur.typ" alt="Esfera celeste de un observador del hemisferio sur con un astro al este, su vertical desde el cenit y su círculo horario desde el polo sur celeste" >}}

El acimut es el arco de horizonte desde N hasta el pie del vertical (azul) y la
altura, el arco de vertical desde el horizonte hasta el astro. La declinación es
el arco de círculo horario (naranja) entre el ecuador y el astro. El ángulo
horario es el arco de ecuador desde el meridiano superior, hacia el oeste, hasta
ese círculo.

**b)** Se toma el triángulo con vértices en el cenit, el PSC y el astro. El lado
entre el cenit y el PSC mide $90^\circ + \varphi$, porque $\varphi$ es negativa.
El lado entre el cenit y el astro mide $90^\circ - h$ y el lado entre el PSC y
el astro, $90^\circ + \delta$. El ángulo en el cenit es $180^\circ - A$ y el
ángulo en el polo es $360^\circ - H$, para un astro al este.

El teorema del coseno para el lado $90^\circ + \delta$ da $-\sin\delta =
-\sin\varphi\,\sin h - \cos\varphi\,\cos h\,\cos A$, es decir:

$$
\sin\delta = \sin\varphi\,\sin h + \cos\varphi\,\cos h\,\cos A
$$

El teorema del seno da:

$$
\cos\delta\,\sin H = -\cos h\,\sin A
$$

La fórmula de los cinco elementos da:

$$
\cos\delta\,\cos H = \cos\varphi\,\sin h - \sin\varphi\,\cos h\,\cos A
$$

La primera ecuación da $\delta$. Las otras dos, juntas, dan $H$ sin ambigüedad
de cuadrante. Valen también en el hemisferio norte y para un astro al oeste.

La transformación inversa tiene la misma forma:

$$
\sin h = \sin\varphi\,\sin\delta + \cos\varphi\,\cos\delta\,\cos H
$$

$$
\cos h\,\sin A = -\cos\delta\,\sin H
$$

$$
\cos h\,\cos A = \cos\varphi\,\sin\delta - \sin\varphi\,\cos\delta\,\cos H
$$

{{< /details >}}

## Problema 11

Se observaron los siguientes astros desde distintas ubicaciones sobre la
superficie terrestre, resultando las coordenadas horizontales que se expresan en
la siguiente tabla:

| Astro      | Latitud ($\varphi$) | Acimut ($A$)    | Altura ($h$)   | Distancia cenital ($z$) |
| ---------- | ------------------- | --------------- | -------------- | ----------------------- |
| Estrella 1 | $-52^\circ $        | $44^\circ 23'$  | $35^\circ 28'$ |                         |
| Estrella 2 | $15^\circ $         | $133^\circ 28'$ |                | $30^\circ 35'$          |
| Estrella 3 | $-25^\circ $        | $220^\circ 10'$ | $53^\circ 42'$ |                         |

**a)** Graficar, para cada caso, la esfera celeste correspondiente al observador
y la posición del astro en dicha esfera.

**b)** Calcular sus coordenadas ecuatoriales locales, utilizando el triángulo de
posición definido entre el astro, el cenit y el polo celeste elevado.

{{< details "Solución" >}}

**a)** Las tres esferas son:

{{< svg src="estrellas-horizontales.typ" alt="Tres esferas celestes con las estrellas 1, 2 y 3 y sus triángulos de posición" >}}

**b)** Se usan las [fórmulas del problema 10](#problema-10). Para la estrella 1:

$$
\sin\delta = \sin(-52^\circ )\sin 35^\circ  28' + \cos(-52^\circ )\cos 35^\circ  28'\cos 44^\circ  23' = -0{,}0989
$$

De ahí $\delta = -5^\circ 40'$. Para el ángulo horario:

$$
\cos\delta\,\sin H = -\cos 35^\circ  28'\,\sin 44^\circ  23' = -0{,}5697
$$

$$
\cos\delta\,\cos H = \cos(-52^\circ )\sin 35^\circ  28' - \sin(-52^\circ )\cos 35^\circ  28'\cos 44^\circ  23' = 0{,}8159
$$

El seno es negativo y el coseno positivo, así que $H = -34^\circ 55' =
21^{\text{h}}\,40^{\text{m}}\,18^{\text{s}}$. La estrella está al este.

Para la estrella 2 se usa $h = 90^\circ - 30^\circ 35' = 59^\circ 25'$. Los
resultados son:

| Astro      | $\delta$        | $H$                                           |
| ---------- | --------------- | --------------------------------------------- |
| Estrella 1 | $-5^\circ 40'$  | $21^{\text{h}}\,40^{\text{m}}\,18^{\text{s}}$ |
| Estrella 2 | $-6^\circ 37'$  | $22^{\text{h}}\,32^{\text{m}}\,42^{\text{s}}$ |
| Estrella 3 | $-48^\circ 39'$ | $2^{\text{h}}\,21^{\text{m}}\,13^{\text{s}}$  |

{{< /details >}}

## Problema 12

En la tabla siguiente se listan las coordenadas ecuatoriales locales de tres
astros para distintas ubicaciones del observador.

| Astro      | Latitud ($\varphi$) | Ángulo horario ($H$)           | Declinación ($\delta$) | Distancia polar ($P$) |
| ---------- | ------------------- | ------------------------------ | ---------------------- | --------------------- |
| Estrella 1 | $43^\circ $         | $4^{\text{h}}\,30^{\text{m}}$  | $62^\circ 17'$         |                       |
| Estrella 2 | $-15^\circ $        | $22^{\text{h}}\,16^{\text{m}}$ | $11^\circ 09'$         |                       |
| Estrella 3 | $-45^\circ $        | $15^{\text{h}}\,34^{\text{m}}$ |                        | $145^\circ $          |

**a)** Graficar, para cada caso, la esfera celeste correspondiente al observador
y la posición del astro en dicha esfera.

**b)** Calcular sus coordenadas horizontales, utilizando el triángulo de
posición definido entre el astro, el cenit y el polo celeste elevado.

**c)** En el caso de la estrella 1, realizar el cálculo inverso. Es decir, con
los valores hallados del acimut y la altura obtener las coordenadas ecuatoriales
locales originales, de modo de verificar el resultado obtenido.

{{< details "Solución" >}}

**a)** Las tres esferas son:

{{< svg src="estrellas-ecuatoriales.typ" alt="Tres esferas celestes con las estrellas 1, 2 y 3 y sus triángulos de posición" >}}

**b)** La distancia polar se toma desde el polo norte, como en el
[problema 8](#problema-8). Para la estrella 3, $\delta = 90^\circ - 145^\circ =
-55^\circ $. Los ángulos horarios en grados son $67{,}5^\circ $, $334^\circ $ y
$233{,}5^\circ $.

Para la estrella 1, con las fórmulas inversas del [problema 10](#problema-10):

$$
\sin h = \sin 43^\circ \sin 62^\circ  17' + \cos 43^\circ \cos 62^\circ  17'\cos 67{,}5^\circ  = 0{,}7339
$$

$$
\cos h\,\sin A = -\cos 62^\circ  17'\,\sin 67{,}5^\circ  = -0{,}4297
$$

$$
\cos h\,\cos A = \cos 43^\circ \sin 62^\circ  17' - \sin 43^\circ \cos 62^\circ  17'\cos 67{,}5^\circ  = 0{,}5261
$$

De ahí $h = 47^\circ 13'$ y $A = 320^\circ 45'$. Los resultados son:

| Astro      | $h$            | $A$             |
| ---------- | -------------- | --------------- |
| Estrella 1 | $47^\circ 13'$ | $320^\circ 45'$ |
| Estrella 2 | $53^\circ 18'$ | $46^\circ 1'$   |
| Estrella 3 | $19^\circ 45'$ | $150^\circ 40'$ |

**c)** Con $h = 47^\circ 13'$ y $A = 320^\circ 45'$:

$$
\sin\delta = \sin 43^\circ \sin 47^\circ  13' + \cos 43^\circ \cos 47^\circ  13'\cos 320^\circ  45' = 0{,}8852
$$

$$
\cos\delta\,\sin H = -\cos 47^\circ  13'\,\sin 320^\circ  45' = 0{,}4298
$$

$$
\cos\delta\,\cos H = \cos 43^\circ \sin 47^\circ  13' - \sin 43^\circ \cos 47^\circ  13'\cos 320^\circ  45' = 0{,}1780
$$

Resulta $\delta = 62^\circ 17'$ y $H = 67{,}5^\circ =
4^{\text{h}}\,30^{\text{m}}$, los valores originales.

{{< /details >}}

## Problema 13

Responda:

**a)** Determinar cuál es el rango de declinaciones de los astros que culminan
superiormente y tienen un acimut $A = 0^\circ $, en un lugar de latitud
$\varphi$ negativa.

**b)** Determinar cuál es el rango de declinaciones de los astros que culminan
superiormente y tienen un acimut $A = 180^\circ $, en un lugar de latitud
$\varphi$ negativa.

{{< details "Solución" >}}

El cenit tiene declinación $\delta = \varphi$. En la culminación superior, un
astro está al norte del cenit si $\delta \gt \varphi$ y al sur si $\delta \lt
\varphi$.

**a)** Culminan al norte, con $A = 0^\circ $, los astros con:

$$
\varphi \lt \delta \le 90^\circ
$$

Su altura es $h = 90^\circ + \varphi - \delta$. Solo se ven los que cumplen
$\delta \lt 90^\circ + \varphi = 90^\circ - |\varphi|$.

**b)** Culminan al sur, con $A = 180^\circ $, los astros con:

$$
\delta \lt \varphi, \qquad \delta \ge -90^\circ
$$

Su altura es $h = 90^\circ - \varphi + \delta$, siempre positiva: todos se ven
al culminar. Un astro con $\delta = \varphi$ culmina en el cenit, donde el
acimut no está definido.

{{< /details >}}
