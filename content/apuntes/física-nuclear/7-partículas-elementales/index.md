---
title: "Partículas elementales"
description:
  "Los quarks, los leptones y los bosones del modelo estándar, y las leyes que
  deciden qué procesos son posibles."
lead:
  "Los quarks, los leptones y los bosones del modelo estándar, y las leyes que
  deciden qué procesos son posibles."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 70
types: ["física"]
---

## El modelo estándar

Hasta donde se sabe, la materia está hecha de dos familias de partículas de
espín $\frac{1}{2}$ y sin partes: los **quarks** y los **leptones**. Hay tres
generaciones de cada una:

|                   | Carga           | 1.ª generación | 2.ª generación | 3.ª generación |
| ----------------- | --------------- | -------------- | -------------- | -------------- |
| Quarks            | $+\frac{2}{3}e$ | $u$            | $c$            | $t$            |
| Quarks            | $-\frac{1}{3}e$ | $d$            | $s$            | $b$            |
| Leptones cargados | $-e$            | $e^-$          | $\mu^-$        | $\tau^-$       |
| Neutrinos         | 0               | $\nu_e$        | $\nu_\mu$      | $\nu_\tau$     |

La materia de todos los días usa solo la primera. Cada partícula tiene su
**antipartícula**, con la misma masa y las cargas opuestas.

Las partículas interactúan al intercambiar **bosones**:

| Interacción      | Bosón                     | Actúa sobre                 | Alcance          |
| ---------------- | ------------------------- | --------------------------- | ---------------- |
| Fuerte           | 8 gluones                 | Quarks y gluones            | $\sim10^{-15}$ m |
| Electromagnética | Fotón $\gamma$            | Partículas con carga        | Infinito         |
| Débil            | $W^+$, $W^-$, $Z^0$       | Todos los quarks y leptones | $\sim10^{-18}$ m |
| Gravitatoria     | No forma parte del modelo | Todo                        | Infinito         |

El **bosón de Higgs**, hallado en 2012, está ligado al mecanismo que da masa a
los bosones $W$ y $Z$, a los quarks y a los leptones cargados.

### El alcance y la masa

En 1935, Yukawa relacionó el alcance de una fuerza con la masa del bosón que la
transmite. Crear una partícula de masa $m$ exige una energía $mc^2$ que el
principio de incertidumbre solo permite durante $\hbar/mc^2$. En ese tiempo
avanza como mucho

$$
R \approx \frac{\hbar}{mc} = \frac{197\ \text{MeV fm}}{mc^2}. \tag{1}
$$

Con un alcance de 1.4 fm, la fuerza entre nucleones necesita una partícula de
unos 140 MeV. Es la masa del pion, que se halló en 1947.

La relación no sirve para los **gluones**: no tienen masa y, aun así, la
interacción fuerte es de corto alcance. Los gluones también tienen carga de
color y se atraen entre ellos. Esa es la razón de que los quarks queden
encerrados.

## Los hadrones

Nadie ha visto un quark solo. Aparecen en grupos llamados **hadrones**:

- **Bariones**: tres quarks. El protón es $uud$ y el neutrón, $udd$.
- **Mesones**: un quark y un antiquark. El $\pi^+$ es $u\bar{d}$ y el $K^0$,
  $d\bar{s}$.

Las cargas suman lo correcto: en el protón, $\frac{2}{3} + \frac{2}{3} -
\frac{1}{3} = 1$. Un núcleo con $Z$ protones y $N$ neutrones tiene $2Z + N$
quarks $u$ y $Z + 2N$ quarks $d$, $3A$ en total.

Los quarks llevan una carga más, el **color**, con tres valores. Hizo falta para
explicar la $\Delta^{++}$, que es $uuu$ con los tres espines paralelos: sin otra
diferencia, violaría el principio de Pauli. Todo hadrón es neutro en color.

Los quarks son una parte pequeña de la masa del protón. Casi toda es energía de
movimiento y de los gluones.

## Qué procesos son posibles

Un proceso ocurre solo si respeta las leyes de conservación. Revísalas en orden:

1. **Carga eléctrica.**
2. **Número bariónico** $B$: $+1$ para cada barión, $-1$ para cada antibarión.
3. **Número leptónico**: $+1$ para cada leptón y $-1$ para cada antileptón. En
   estos procesos se conserva por separado para $e$, $\mu$ y $\tau$.
4. **Energía y momento.** Una partícula solo decae en otras cuya masa total sea
   menor.
5. **Momento angular.** El número de partículas de espín semientero es par en
   los dos lados o impar en los dos.

Las interacciones fuerte y electromagnética conservan también la **extrañeza**
$S$, que vale $-1$ por cada quark $s$ y $+1$ por cada $\bar{s}$. La débil puede
cambiarla en una unidad.

| Interacción      | Pista                                           | Tiempo típico             |
| ---------------- | ----------------------------------------------- | ------------------------- |
| Fuerte           | Solo hadrones, y ningún quark cambia de tipo    | $10^{-23}$ s              |
| Electromagnética | Aparecen fotones, y ningún quark cambia de tipo | $10^{-20}$ a $10^{-16}$ s |
| Débil            | Aparece un neutrino, o un quark cambia de tipo  | Más de $10^{-13}$ s       |

Los tiempos son para los hadrones ligeros.

## El decaimiento del neutrón

Un neutrón libre vive en promedio unos 15 minutos:

$$
n\to p + e^- + \bar{\nu}_e. \tag{2}
$$

Es posible porque pesa más que un protón y un electrón juntos. Sobran 0.78 MeV.
Con quarks, un $d$ se convierte en un $u$ y emite un $W^-$, que da el electrón y
el antineutrino:

{{< svg src="neutron.typ" alt="Diagrama del decaimiento del neutrón. Entran los quarks u, d, d. Un quark d se convierte en u y emite un bosón W menos, que se convierte en un electrón y un antineutrino. Salen los quarks u, d, u de un protón." caption="El decaimiento del neutrón con quarks. El tiempo avanza hacia la derecha." >}}

Dentro de un núcleo estable, el neutrón no decae: el protón que resultaría
tendría que ocupar un nivel más alto, y no alcanza la energía. Un protón libre
no decae en un neutrón, porque pesa menos.

## Preguntas

**1.** ¿Cuáles de estos procesos son posibles? Di qué ley viola cada uno de los
otros.

- a) $p\to e^+ + \pi^0$
- b) $\mu^-\to e^- + \gamma$
- c) $\pi^- + p\to K^0 + \Lambda$
- d) $\Lambda\to p + \pi^-$
- e) $n\to p + e^-$

El $\Lambda$ es $uds$.

{{< details "Solución" >}}

- **a) No.** El número bariónico pasa de 1 a 0. Además, cambia el número
  leptónico.
- **b) No.** Los números leptónicos de $\mu$ y de $e$ cambian. Nunca se ha
  observado.
- **c) Sí.** Se conservan la carga y $B$. La extrañeza es 0 al inicio, y $+1 -
  1 = 0$ al final. Es fuerte.
- **d) Sí.** La extrañeza pasa de $-1$ a 0, así que es débil. Por eso el
  $\Lambda$ vive $2.6\times10^{-10}$ s, mucho para un hadrón.
- **e) No.** Falta un antineutrino: el número leptónico pasa de 0 a 1, y el
  espín pasa de semientero a entero.

{{< /details >}}

**2.** El bosón $W$ tiene una masa de 80.4 GeV$/c^2$. ¿Qué alcance tiene la
interacción débil?

{{< details "Solución" >}}

De (1), $R = 197/80\,400 = 2.5\times10^{-3}$ fm $= 2.5\times10^{-18}$ m, unas
350 veces menor que un protón. Por eso parece tan débil a energías bajas.

{{< /details >}}

**3.** Halla los quarks de un barión con carga $-e$ y extrañeza $-3$. ¿Cuántos
quarks $u$ y $d$ tiene un núcleo de $^{14}\text{C}$?

{{< details "Solución" >}}

Extrañeza $-3$ significa tres quarks $s$: es $sss$, con carga
$3(-\frac{1}{3})e = -e$. Es la $\Omega^-$, que Gell-Mann predijo antes de que se
observara en 1964.

El $^{14}\text{C}$ tiene 6 protones y 8 neutrones: $2(6) + 8 = 20$ quarks $u$ y
$6 + 2(8) = 22$ quarks $d$. Son $3\times14 = 42$.

{{< /details >}}
