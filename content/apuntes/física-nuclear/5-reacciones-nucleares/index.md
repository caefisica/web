---
title: "Reacciones y cinemática relativista"
description:
  "Qué se conserva en una reacción, cuánta energía libera o necesita, y cómo
  pasar del laboratorio al centro de masa."
lead:
  "Qué se conserva en una reacción, cuánta energía libera o necesita, y cómo
  pasar del laboratorio al centro de masa."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 50
types: ["física"]
---

## Escribir una reacción

Un proyectil $a$ choca con un blanco $X$ y salen $b$ e $Y$. Se escribe $X(a,
b)Y$. Rutherford observó la primera en 1919:

$$
^{14}\text{N}(\alpha, p)^{17}\text{O}.
$$

En toda reacción se conservan la energía total, el momento lineal, el momento
angular, la carga y el número de nucleones. La suma de las masas **no** se
conserva.

## La energía de una reacción

El valor $Q$ es la energía cinética que se gana, que es la masa que se pierde:

$$
Q = (m_a + m_X - m_b - m_Y)c^2 = K_b + K_Y - K_a. \tag{1}
$$

Aquí el blanco está en reposo. Con masas atómicas, los electrones se cancelan
siempre que no se creen ni desaparezcan electrones.

- Si $Q > 0$, la reacción es **exotérmica**.
- Si $Q < 0$, es **endotérmica** y necesita una energía mínima.

**Ejemplo.** En la fusión de deuterio y tritio:

$$
^2\text{H} + {}^3\text{H}\to{}^4\text{He} + n
$$

$$
Q = (2.014102 + 3.016049 - 4.002603 - 1.008665)(931.494) = 17.6\ \text{MeV}.
$$

Si los dos núcleos casi están en reposo, los productos salen con momentos
opuestos. La energía se reparte al revés que las masas: el neutrón se lleva
$\frac{4}{5}Q = 14.1$ MeV.

### El neutrón que sale con un ángulo

Con el blanco en reposo, y sin relatividad, la conservación del momento permite
eliminar a $Y$. Si $b$ sale con un ángulo $\theta$,

$$
Q = K_b\left(1 + \frac{m_b}{m_Y}\right) - K_a\left(1 - \frac{m_a}{m_Y}\right) - \frac{2\sqrt{m_am_bK_aK_b}}{m_Y}\cos\theta. \tag{2}
$$

A 90° el último término es cero y $K_b$ se despeja de inmediato.

### La energía umbral

Si $Q < 0$, no basta con $K_a = |Q|$. El momento se conserva, así que los
productos no pueden quedar en reposo. En el mínimo, salen juntos con la
velocidad del centro de masa:

$$
K_{\text{umbral}} = |Q|\,\frac{m_a + m_X}{m_X}. \tag{3}
$$

**Ejemplo.** Para la reacción de Rutherford, $Q = -1.19$ MeV. La alfa necesita
$1.19\times\frac{18}{14} = 1.53$ MeV.

La expresión exacta, que vale también con velocidades relativistas, es

$$
K_{\text{umbral}} = \frac{|Q|}{2m_Xc^2}\sum mc^2, \tag{4}
$$

con la suma sobre **todas** las masas, las iniciales y las finales.

### La barrera de Coulomb

Dos núcleos se repelen hasta que se tocan. Esa energía es

$$
V = \frac{1.44\,Z_1Z_2}{R_1 + R_2}\ \text{MeV}, \tag{5}
$$

con los radios en fm. Por debajo de ella, la reacción solo ocurre por efecto
túnel. Un neutrón no tiene barrera. Por eso los neutrones lentos inician la
fisión del uranio, y la fusión necesita temperaturas de millones de grados.

## Cinemática relativista

Cuando $K$ no es pequeña frente a $mc^2$, usa estas relaciones:

$$
E = K + mc^2, \qquad E^2 = (pc)^2 + (mc^2)^2, \qquad \frac{v}{c} = \frac{pc}{E}. \tag{6}
$$

En unidades de MeV, casi nunca hace falta calcular $\gamma$. Los fundamentos
están en las notas de [relatividad
especial]({{< relref "/apuntes/relatividad-especial" >}}).

### El centro de masa

Es el sistema donde el momento total es cero. Se mueve respecto del laboratorio
con

$$
\frac{V}{c} = \frac{p_{\text{total}}\,c}{E_{\text{total}}}. \tag{7}
$$

{{< svg src="centro-de-masa.typ" alt="Arriba, en el laboratorio, un proyectil se acerca a un blanco en reposo. Abajo, en el centro de masa, los dos se acercan con momentos iguales y opuestos." caption="El mismo choque en el laboratorio y en el centro de masa." >}}

La energía total en ese sistema, $\sqrt{s}$, es la que sirve para crear
partículas. Se calcula con una cantidad que vale lo mismo en los dos sistemas:

$$
s = E_{\text{total}}^2 - (p_{\text{total}}\,c)^2. \tag{8}
$$

Con el blanco en reposo,

$$
s = (m_ac^2)^2 + (m_Xc^2)^2 + 2E_am_Xc^2. \tag{9}
$$

**Ejemplo.** Un protón con $K = m_pc^2$ choca con otro en reposo. Tiene $E =
2m_pc^2$ y $pc = \sqrt{3}\,m_pc^2$. El centro de masa se mueve con $V/c =
\sqrt{3}/3 = 0.58$, y $\sqrt{s} = \sqrt{6}\,m_pc^2 = 2.45\,m_pc^2$. De la
energía cinética $m_pc^2$, solo $0.45\,m_pc^2$ puede crear partículas nuevas.
Por eso los grandes aceleradores hacen chocar dos haces de frente.

## Fisión y fusión

Un neutrón lento parte el $^{235}\text{U}$. Una de las muchas formas es

$$
n + {}^{235}\text{U}\to{}^{141}\text{Ba} + {}^{92}\text{Kr} + 3n, \qquad Q = 173\ \text{MeV}.
$$

Los fragmentos tienen demasiados neutrones y decaen por $\beta^-$. Con esa
energía, cada fisión libera unos 200 MeV. Los neutrones que salen parten otros
núcleos: es la **reacción en cadena**. Se mantiene si, en promedio, uno de cada
fisión provoca otra.

La fusión libera menos por reacción, pero más por kilogramo. El Sol convierte
cuatro protones en un $^4\text{He}$ y libera 26.7 MeV.

## Preguntas

**1.** ¿Qué energía mínima necesita un protón para crear un pion neutro en $p +
p\to p + p + \pi^0$, con el blanco en reposo? Usa $m_pc^2 = 938.3$ y $m_\pi
c^2 = 135.0$ MeV.

{{< details "Solución" >}}

$Q = -135.0$ MeV. La suma de todas las masas de (4) es $4(938.3) + 135.0 = 3888$
MeV:

$$
K = \frac{135.0\times3888}{2\times938.3} = 280\ \text{MeV}.
$$

Hace falta más del doble de la masa del pion.

{{< /details >}}

**2.** ¿Y para crear un antiprotón en $p + p\to p + p + p + \bar{p}$?

{{< details "Solución" >}}

$Q = -2m_pc^2$ y la suma de masas es $6m_pc^2$. Entonces $K = 6m_pc^2 = 5.6$
GeV. El Bevatrón de Berkeley se construyó con unos 6 GeV para eso, y halló el
antiprotón en 1955.

{{< /details >}}

**3.** ¿Cuánta energía libera 1 kg de $^{235}\text{U}$ si se fisiona todo? El
carbón da unos $3\times10^7$ J/kg.

{{< details "Solución" >}}

Hay $1000\times6.022\times10^{23}/235 = 2.56\times10^{24}$ núcleos. Con 200 MeV
$= 3.2\times10^{-11}$ J cada uno, son $8.2\times10^{13}$ J. Equivale a unas 2700
toneladas de carbón.

{{< /details >}}
