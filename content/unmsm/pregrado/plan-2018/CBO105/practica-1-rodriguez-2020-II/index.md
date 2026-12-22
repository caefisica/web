---
title: "Matemática Básica: práctica calificada 1, 2020-II (Rodríguez)"
layout: "exam"
exam: "Práctica calificada 1 (Rodríguez)"
semester: "2020-II"
author: "renzo-emerson-rodriguez-calderon"
original: "https://drive.google.com/file/d/1jYzMpet4yaXxUDPT72M7sXIFtvJRWev-/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 60 minutos. Las respuestas sin la debida justificación se califican
con puntuación nula.

## Problema 1

(3 puntos) Si la siguiente proposición es verdadera, determine el valor de
verdad de $({\sim} p \,\Delta\, q) \to {\sim} r$.

$$
{\sim}[({\sim} p \lor q) \lor (r \to q)] \land [({\sim} p \lor q) \to (q \land {\sim} p)]
$$

{{< details "Solución" >}}

Las dos partes de la conjunción son verdaderas. De la primera, $({\sim} p \lor
q) \lor (r \to q)$ es F, así que sus dos partes son falsas:

- ${\sim} p \lor q$ es F: $p$ es V y $q$ es F.
- $r \to q$ es F: $r$ es V y $q$ es F.

La segunda parte es V con esos valores, porque su antecedente ${\sim} p \lor q$
es F. No hay contradicción.

Ahora, ${\sim} p$ es F y $q$ es F. La disyunción exclusiva ${\sim} p \,\Delta\,
q$ es F, porque los dos valores son iguales. Una implicación con antecedente
falso es verdadera, así que $({\sim} p \,\Delta\, q) \to {\sim} r$ es
**verdadera**.

{{< /details >}}

## Problema 2

(3 puntos) Determine si el siguiente argumento es válido: _Si acepto este
trabajo o dejo de pintar por falta de tiempo, entonces no realizaré mis sueños.
Debo dejar de pintar o aceptar el trabajo. Por lo tanto, mis sueños no se
cumplirán._

{{< details "Solución" >}}

Se definen las proposiciones:

- $p$: acepto este trabajo.
- $q$: dejo de pintar por falta de tiempo.
- $r$: realizaré mis sueños.

El argumento es

$$
\{[(p \lor q) \to {\sim} r] \land (q \lor p)\} \to {\sim} r
$$

Por la ley conmutativa, $q \lor p \equiv p \lor q$. Las premisas son una
implicación y su antecedente, y la conclusión es el consecuente. Es la regla
_modus ponens_, así que el argumento es **válido**.

{{< /details >}}

## Problema 3

(4 puntos) Sean las siguientes proposiciones:

- $p$: Mi Perú será mejor.
- $q$: Aprobaré la práctica calificada.

Luego de simplificar mediante las leyes lógicas, exprese en lenguaje formal la
siguiente estructura molecular:

$$
q \land \{[({\sim} p \land {\sim} q) \lor (p \to q)] \land [(p \leftarrow q) \lor ({\sim} p \land {\sim} q) \lor p]\}
$$

{{< details "Solución" >}}

En el primer corchete, por la ley del condicional y la de absorción,

$$
({\sim} p \land {\sim} q) \lor ({\sim} p \lor q) \equiv {\sim} p \lor q
$$

En el segundo, $p \leftarrow q$ equivale a $p \lor {\sim} q$. De nuevo por
absorción,

$$
(p \lor {\sim} q) \lor ({\sim} p \land {\sim} q) \lor p \equiv p \lor {\sim} q
$$

Queda $q \land ({\sim} p \lor q) \land (p \lor {\sim} q)$. Por absorción, $q
\land ({\sim} p \lor q) \equiv q$. Entonces

$$
q \land (p \lor {\sim} q) \equiv (q \land p) \lor (q \land {\sim} q) \equiv p \land q
$$

La estructura se reduce a $p \land q$: "Mi Perú será mejor y aprobaré la
práctica calificada".

{{< /details >}}

## Problema 4

(4 puntos) En un Congreso Internacional de Medicina se debatió el problema de la
eutanasia y se planteó una moción. 115 europeos votaron a favor de la moción, 75
cardiólogos votaron en contra, 60 europeos votaron en contra y 80 cardiólogos
votaron a favor. El número de cardiólogos europeos excede en 30 al número de
americanos de otras especialidades, y no hubo abstenciones. ¿Cuántos médicos
participaron en el congreso?

{{< details "Solución" >}}

Se supone, como sugiere el enunciado, que todos los médicos son europeos o
americanos. Como no hubo abstenciones:

- Europeos: $115 + 60 = 175$.
- Cardiólogos: $75 + 80 = 155$.

Sea $x$ el número de cardiólogos europeos. Los americanos de otras
especialidades son $x - 30$.

El total es la unión de europeos y cardiólogos, más los que no son ni lo uno ni
lo otro:

$$
175 + 155 - x + (x - 30) = 300
$$

Participaron **300 médicos**.

{{< /details >}}

## Problema 5

(6 puntos) Si $\{a, b, c\} \subset \mathbb{Z} - \{-1, 1\}$ y se definen los
siguientes conjuntos, calcule $P[M \cup N]$.

$$
M = \{a + b - c \mid \{a^2 + b^2 - 5;\ -3;\ -4a\} = \{b - 2c - 8;\ a^2 + 4\}\}
$$

$$
N = \{-x \mid x \in M \land -x^2 \in M\}
$$

{{< details "Solución" >}}

**Conjunto $M$.** Los dos conjuntos de la condición son iguales, así que cada
elemento de uno está en el otro.

- El elemento $-3$ no puede ser $a^2 + 4$, que es positivo. Entonces $b - 2c -
  8 = -3$.
- El elemento $-4a$ no puede ser $-3$, porque $a$ es entero. Entonces $-4a =
  a^2 + 4$, es decir, $(a + 2)^2 = 0$ y $a = -2$.

Con $a = -2$, los conjuntos quedan $\{b^2 - 1;\ -3;\ 8\}$ y $\{-3;\ 8\}$. Como
$b^2 - 1$ no puede ser $-3$, debe ser 8, y $b = \pm 3$.

De $b - 2c - 8 = -3$ se obtiene $c = (b - 5)/2$:

- Si $b = 3$, $c = -1$, que no está permitido.
- Si $b = -3$, $c = -4$.

Entonces $a + b - c = -2 - 3 + 4 = -1$ y $M = \{-1\}$.

**Conjunto $N$.** El único elemento de $M$ es $x = -1$, y $-x^2 = -1$ sí está en
$M$. Entonces $N = \{1\}$.

**Conjunto potencia.** $M \cup N = \{-1, 1\}$ y

$$
P[M \cup N] = \{\Phi,\ \{-1\},\ \{1\},\ \{-1, 1\}\}
$$

{{< /details >}}
