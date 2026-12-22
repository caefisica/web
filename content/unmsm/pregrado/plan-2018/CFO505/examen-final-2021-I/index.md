---
title: "Física Moderna I: examen final 2021-I"
layout: "exam"
exam: "Examen final"
semester: "2021-I"
author: "maximo-poma-torres"
original: "https://drive.google.com/file/d/1BGZ4B8tlq3KhXH7fWdanKKIp8-dQlSP_/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 7 de septiembre de 2021. Duración: 3 horas.

## Problema 1

(3 puntos) Describa el espectro de rayos X blandos (generación y aplicaciones).

{{< details "Solución" >}}
**Espectro.** Los rayos X blandos son los de menor energía, desde unos
$100\ \text{eV}$ hasta unos pocos keV. Con $\lambda = hc/E$, eso corresponde a
longitudes de onda de unos $10\ \text{nm}$ a unas décimas de nanómetro. La
materia los absorbe con facilidad, incluso el aire, así que suelen usarse en
vacío.

**Generación.** En un tubo con voltaje bajo, el frenado de los electrones en el
blanco da un espectro continuo. Su longitud de onda mínima es $\lambda_{\min} =
hc/(eV)$, y con un voltaje menor el espectro se desplaza hacia longitudes de
onda mayores. Los elementos ligeros también emiten líneas características en
este rango, como la línea K del carbono, cerca de $280\ \text{eV}$. Otras
fuentes son la radiación de sincrotrón y los plasmas calientes, como la corona
solar.

**Aplicaciones.** Microscopía de células, porque entre $284$ y $543\ \text{eV}$
el carbono absorbe mucho más que el agua. Espectroscopía de fotoelectrones y de
absorción, para estudiar la composición de superficies. Astronomía de rayos X.
{{< /details >}}

## Problema 2

(3 puntos) Describa el espectro de rayos X característicos (generación y
aplicaciones).

{{< details "Solución" >}}

**Generación.** En un tubo de rayos X, un electrón acelerado arranca a otro de
una capa interna de un átomo del blanco. Un electrón de una capa externa ocupa
el hueco y el átomo emite un fotón con la diferencia de energía entre las dos
capas. El espectro tiene líneas finas sobre el fondo continuo. Las líneas K
terminan en la capa K: Kα viene de la capa L y Kβ de la capa M.

La posición de las líneas depende solo del elemento del blanco. Para la línea
Kα, la ley de Moseley da de forma aproximada

$$
E_{K\alpha} \approx \frac34\,(13{,}6\ \text{eV})\,(Z-1)^2
$$

**Aplicaciones.** Las líneas identifican qué elementos hay en una muestra, como
en la fluorescencia de rayos X. Una línea intensa y casi monocromática, como la
Kα del cobre, sirve para estudiar cristales por difracción.

{{< /details >}}

## Problema 3

(3 puntos) Características y aplicaciones del efecto fotoeléctrico.

{{< details "Solución" >}}

**Características.** La luz arranca electrones de un metal. Cada electrón
absorbe un solo fotón, y la energía máxima con la que sale es

$$
K_\text{máx} = h\nu-\phi
$$

- Por debajo de la frecuencia umbral, $\nu_0=\phi/h$, no salen electrones, por
  intensa que sea la luz.
- $K_\text{máx}$ depende de la frecuencia y del metal, no de la intensidad.
- El número de electrones por segundo es proporcional a la intensidad.
- La emisión no tiene un retraso apreciable.

**Aplicaciones.** Los fotomultiplicadores, las fotoceldas y la espectroscopía de
fotoelectrones, que mide las energías de enlace de los electrones en un
material.

{{< /details >}}

## Problema 4

(3 puntos) Características y aplicaciones del efecto Compton.

{{< details "Solución" >}}

**Características.** Un fotón de rayos X o gamma choca con un electrón casi
libre y le cede parte de su energía y de su momento. El fotón sale con una
longitud de onda mayor:

$$
\lambda'-\lambda = \frac{h}{m_ec}(1-\cos\theta)
$$

El corrimiento depende solo del ángulo, no de la longitud de onda incidente ni
del material. Su máximo es 4,85 pm, a $\theta=180^\circ$. Por eso no se nota con
luz visible y sí con rayos X. El efecto muestra que el fotón lleva momento
$p=h/\lambda$.

**Aplicaciones.** Los telescopios Compton de rayos gamma, la inspección de
materiales con radiación retrodispersada y el cálculo de dosis en radioterapia,
donde es la interacción principal de los fotones de unos pocos MeV con el
tejido.

{{< /details >}}

## Problema 5

(4 puntos) El litio, el berilio y el mercurio tienen funciones de trabajo de
2,30 eV, 3,90 eV y 4,50 eV, respectivamente. Si la luz de 400 nm incide sobre
cada uno de los metales, determine:

a) Cuál de ellas exhibe el efecto fotoeléctrico.

b) La energía cinética máxima para los fotoelectrones en cada caso.

{{< details "Solución" >}}

a) La energía de cada fotón es

$$
h\nu = \frac{1239{,}8\ \text{eV·nm}}{400\ \text{nm}} = 3{,}10\ \text{eV}
$$

Solo supera la función de trabajo del litio. El berilio y el mercurio no emiten
electrones.

b) Para el litio, $K_\text{máx}=3{,}10-2{,}30=0{,}80$ eV. En los otros dos
metales no hay fotoelectrones.

{{< /details >}}

## Problema 6

(4 puntos) Un fotón de 0,00160 nm se dispersa a partir de un electrón libre.
¿Para qué ángulo de dispersión (fotón) el electrón dispersado tiene la misma
energía cinética que la energía del fotón dispersado?

Sugerencia:

a) Muestre en forma gráfica la interacción del fotón con el electrón.

b) Exprese la ecuación para la conservación de la cantidad de movimiento.

c) Exprese la ecuación para la conservación de la energía total relativista.

d) Aplique la condición del problema.

e) Obtenga la expresión para el $\cos\theta$, donde $\theta$ es el ángulo de
dispersión del fotón incidente.

{{< details "Solución" >}}

a) El fotón llega por el eje $x$ y el electrón está en reposo.

{{< img src="compton.png" alt="El fotón incidente, de longitud de onda λ, choca con un electrón en reposo. El fotón dispersado, de longitud de onda λ', sale hacia arriba con un ángulo θ, y el electrón sale hacia abajo con un ángulo φ." >}}

b) La cantidad de movimiento se conserva en los dos ejes:

$$
\frac h\lambda = \frac h{\lambda'}\cos\theta+p_e\cos\varphi, \qquad 0 = \frac h{\lambda'}\operatorname{sen}\theta-p_e\operatorname{sen}\varphi
$$

c) La energía total también, con $E_e^2=(p_ec)^2+(m_ec^2)^2$:

$$
\frac{hc}{\lambda}+m_ec^2 = \frac{hc}{\lambda'}+E_e, \qquad K = E_e-m_ec^2 = \frac{hc}\lambda-\frac{hc}{\lambda'}
$$

De b) y c), al eliminar $\varphi$ y $p_e$, sale la fórmula de Compton:

$$
\lambda'-\lambda = \frac{h}{m_ec}(1-\cos\theta)
$$

d) La condición es $K=hc/\lambda'$. Entonces $hc/\lambda=2hc/\lambda'$, es
decir, $\lambda'=2\lambda$.

e) Al reemplazar en la fórmula de Compton:

$$
\cos\theta = 1-\frac{\lambda}{h/m_ec} = 1-\frac{1{,}60\ \text{pm}}{2{,}426\ \text{pm}} = 0{,}341, \qquad \theta = 70{,}1^\circ
$$

Se comprueba: el fotón incidente tiene 775 keV, y el fotón dispersado y el
electrón se llevan 387 keV cada uno.

{{< /details >}}
