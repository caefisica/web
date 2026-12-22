---
title: "Propiedades del núcleo y energía de enlace"
description:
  "El tamaño, la masa y el isospín de un núcleo, y cuánta energía hace falta
  para separar sus nucleones."
lead:
  "El tamaño, la masa y el isospín de un núcleo, y cuánta energía hace falta
  para separar sus nucleones."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 10
types: ["física"]
---

## De qué está hecho

Un núcleo tiene $Z$ protones y $N$ neutrones, que juntos se llaman
**nucleones**. El número másico es $A = Z + N$. Un núcleo concreto es un
**nucleído** y se escribe $^A_Z\text{X}$.

| Nombre         | Igual en los dos          | Ejemplo                           |
| -------------- | ------------------------- | --------------------------------- |
| Isótopos       | $Z$                       | $^{12}\text{C}$ y $^{14}\text{C}$ |
| Isótonos       | $N$                       | $^{14}\text{C}$ y $^{16}\text{O}$ |
| Isóbaros       | $A$                       | $^{14}\text{C}$ y $^{14}\text{N}$ |
| Núcleos espejo | $Z$ y $N$ se intercambian | $^{15}\text{O}$ y $^{15}\text{N}$ |

La **fuerza nuclear** los mantiene juntos. Es mucho más intensa que la repulsión
eléctrica entre protones, pero solo actúa a 1 o 2 fm. Es casi la misma entre dos
protones, dos neutrones o un protón y un neutrón. Por eso los núcleos espejo se
parecen tanto.

## El tamaño

Los experimentos de dispersión de electrones dan un radio

$$
R = r_0A^{1/3}, \qquad r_0\approx1.2\ \text{fm}. \tag{1}
$$

El volumen es proporcional a $A$, así que todos los núcleos tienen casi la misma
densidad:

$$
\rho = \frac{Am_u}{\frac{4}{3}\pi r_0^3A} \approx 2.3\times10^{17}\ \text{kg/m}^3.
$$

Un nucleón solo atrae a sus vecinos. Si atrajera a todos los demás, los núcleos
grandes serían más densos.

## La energía de enlace

Un núcleo pesa menos que sus nucleones por separado. La diferencia, por $c^2$,
es la **energía de enlace** $B$: lo que cuesta desarmarlo. Con masas
**atómicas**, que son las de las tablas,

$$
B = \left[Zm_{\text{H}} + Nm_n - M\right]c^2. \tag{2}
$$

$m_{\text{H}}$ es la masa del átomo de hidrógeno. Así, los $Z$ electrones están
en los dos lados y se cancelan. Los valores que más usarás:

| Masa                   | Valor       |
| ---------------------- | ----------- |
| $m_{\text{H}}$         | 1.007825 u  |
| $m_n$                  | 1.008665 u  |
| $M(^4\text{He})$       | 4.002603 u  |
| $1\ \text{u}\cdot c^2$ | 931.494 MeV |

Muchas tablas dan el **exceso de masa**, $M - A$, en μu. Restas y sumas los
excesos igual que las masas.

**Ejemplo.** Para $^{56}\text{Fe}$, con $M = 55.934936$ u:

$$
B = \left[26(1.007825) + 30(1.008665) - 55.934936\right](931.494) = 492.3\ \text{MeV}.
$$

Por nucleón, $B/A = 8.79$ MeV. No redondees las masas: el resultado sale de una
diferencia de 0.5 u entre números de 56 u.

{{< svg src="enlace.typ" alt="Energía de enlace por nucleón contra el número másico. Sube rápido en los núcleos ligeros, con un pico en el helio 4, llega a 8.8 MeV cerca del hierro 56 y baja despacio hasta 7.6 MeV en el uranio 238." caption="La energía de enlace por nucleón. La fusión sube por la izquierda y la fisión, por la derecha." >}}

La curva dice de dónde sale la energía nuclear. Una reacción libera energía si
sus productos están más ligados que los núcleos iniciales. Al unir núcleos
ligeros (**fusión**) o partir uno muy pesado (**fisión**) te acercas al máximo.

En casi toda la curva, $B/A$ está cerca de 8 MeV. Si cada nucleón atrajera a
todos los demás, $B$ crecería como $A^2$. Que crezca como $A$ muestra que la
fuerza nuclear **se satura**.

### El último nucleón

La energía para sacar un solo neutrón es

$$
S_n = \left[M(A - 1, Z) + m_n - M(A, Z)\right]c^2. \tag{3}
$$

No es lo mismo que $B/A$, que es un promedio. Para sacar el último neutrón de
$^{41}\text{Ca}$ hacen falta 8.4 MeV, y para sacarlo de $^{40}\text{Ca}$, 15.6
MeV. En $^{40}\text{Ca}$ ese neutrón está en una pareja y en una capa llena. El
[capítulo 3]({{< relref "/apuntes/física-nuclear/3-modelos-nucleares" >}})
explica las dos cosas.

## El isospín

Para la fuerza nuclear, el protón y el neutrón son dos estados de una misma
partícula, el nucleón. Se describen como un espín $\frac{1}{2}$, pero en un
espacio abstracto: el **isospín** $T$. En estas notas el protón tiene $T_3 =
+\frac{1}{2}$ y el neutrón, $-\frac{1}{2}$. Muchos libros de física nuclear usan
el signo contrario. Para un núcleo,

$$
T_3 = \frac{Z - N}{2}. \tag{4}
$$

El isospín total cumple $T\geq|T_3|$. En el estado fundamental casi siempre es
el menor posible, $T = |T_3|$.

**El deuterón.** Dos nucleones forman un solo sistema ligado, $^2\text{H}$. Su
función de onda total debe cambiar de signo al intercambiarlos. Con $\ell = 0$,
la parte espacial no cambia, así que una sola de las otras dos debe cambiar:

- Espín $S = 1$ con isospín $T = 0$: es el deuterón.
- Espín $S = 0$ con isospín $T = 1$: serían dos protones, dos neutrones o un par
  protón-neutrón.

La fuerza nuclear es algo más intensa con $S = 1$. Alcanza para ligar el primer
caso y no el segundo. Por eso no existen núcleos de dos protones ni de dos
neutrones.

## Preguntas

**1.** Halla el radio de $^{208}\text{Pb}$ y compáralo con el de
$^{26}\text{Al}$. ¿Cuánto más grande es su volumen?

{{< details "Solución" >}}

$R = 1.2(208)^{1/3} = 7.1$ fm. Como $208 = 8\times26$, el radio del plomo es el
doble del radio del aluminio, 3.6 fm, y su volumen es ocho veces mayor.

{{< /details >}}

**2.** Halla la energía para sacar el último neutrón de $^{17}\text{O}$. Usa
$M(^{16}\text{O}) = 15.994915$ u y $M(^{17}\text{O}) = 16.999132$ u. Compárala
con $B/A = 7.98$ MeV de $^{16}\text{O}$.

{{< details "Solución" >}}

$$
S_n = (15.994915 + 1.008665 - 16.999132)(931.494) = 4.1\ \text{MeV}.
$$

Es la mitad del promedio. Los 8 protones y 8 neutrones de $^{16}\text{O}$ llenan
sus capas, y el neutrón que sobra queda fuera, poco ligado.

{{< /details >}}

**3.** ¿Puede $^{12}\text{C}$ partirse solo en tres partículas alfa?

{{< details "Solución" >}}

La masa de tres alfas es $3(4.002603) = 12.007809$ u, mayor que 12 u. Harían
falta $(0.007809)(931.494) = 7.3$ MeV. El $^{12}\text{C}$ es estable. La
reacción contraria libera esa energía y ocurre en estrellas que ya agotaron su
hidrógeno.

{{< /details >}}
