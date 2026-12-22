---
title: "Matemática Básica: práctica calificada 1, 2022-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2022-I"
original: "https://drive.google.com/file/d/1ziJcgpMuNPgZIseVrMbjCpPLBfz93APA/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 90 minutos. Solo se responden 5 preguntas.

## Problema 1

(4 puntos) Resuelva:

**a)** Pruebe la tautología de la ley del absurdo, construyendo la tabla de
verdad de

$$
[(p \Rightarrow q) \land (p \Rightarrow {\sim} q)] \Rightarrow {\sim} p
$$

**b)** Se sabe que la proposición $({\sim} p \land q) \Rightarrow r$ es falsa.
Determine el valor de verdad de las siguientes proposiciones:

- I. $(p \land {\sim} q) \Longleftrightarrow (q \lor {\sim} r)$
- II. ${\sim} s \Longrightarrow (q \lor r)$

{{< details "Solución" >}}

**a)** Se llama $C$ a la conjunción $(p \Rightarrow q) \land (p \Rightarrow
{\sim} q)$.

| $p$ | $q$ | $p \Rightarrow q$ | $p \Rightarrow {\sim} q$ | $C$ | ${\sim} p$ | $C \Rightarrow {\sim} p$ |
| :-: | :-: | :---------------: | :----------------------: | :-: | :--------: | :----------------------: |
|  V  |  V  |         V         |            F             |  F  |     F      |            V             |
|  V  |  F  |         F         |            V             |  F  |     F      |            V             |
|  F  |  V  |         V         |            V             |  V  |     V      |            V             |
|  F  |  F  |         V         |            V             |  V  |     V      |            V             |

La última columna solo tiene V, así que la proposición es una tautología.

**b)** Una implicación es falsa solo cuando el antecedente es verdadero y el
consecuente es falso. Entonces ${\sim} p \land q$ es V y $r$ es F. Por lo tanto,
$p$ es F, $q$ es V y $r$ es F.

- I. $p \land {\sim} q$ es F y $q \lor {\sim} r$ es V. La bicondicional es
  **falsa**.
- II. $q \lor r$ es V, porque $q$ es V. La implicación es **verdadera** para
  cualquier valor de $s$.

{{< /details >}}

## Problema 2

(4 puntos) Resuelva:

**a)** Sea $A = \{3; 4; 5; 6; 7\}$. Determine si la siguiente proposición es
verdadera o falsa:

$$
\forall x \in A,\ \exists y \in A \mid 20 \lt x^2 + y \le 52 \Longrightarrow x + y \ge 6
$$

**b)** Si consideramos como universo el conjunto de los números naturales,
determine si la siguiente proposición es verdadera o falsa y escriba su
negación: para todo $x \in \mathbb{N}$, si $x \cdot y$ es múltiplo de 5 y $x$ no
es múltiplo de 5, entonces $y$ es múltiplo de 5.

{{< details "Solución" >}}

**a)** El menor elemento de $A$ es 3. Para todo $x$ y todo $y$ de $A$ se cumple
$x + y \ge 3 + 3 = 6$.

El consecuente siempre es verdadero, así que la implicación también lo es. Para
cada $x$ sirve cualquier $y$ de $A$. La proposición es **verdadera**.

**b)** Es **verdadera**. Como 5 es primo y no divide a $x$, el máximo común
divisor de $x$ y 5 es 1. Entonces existen enteros $m$ y $n$ con $mx + 5n = 1$.
Se multiplica por $y$:

$$
y = m(xy) + 5(ny)
$$

Los dos sumandos son múltiplos de 5, así que $y$ también lo es.

La negación de una implicación afirma el antecedente y niega el consecuente:
existen $x, y \in \mathbb{N}$ tales que $x \cdot y$ es múltiplo de 5, $x$ no es
múltiplo de 5 y $y$ no es múltiplo de 5.

{{< /details >}}

## Problema 3

(4 puntos) Resuelva:

**a)** Para dos conjuntos $A$ y $B$, pruebe que $A = (A \cap B) \cup (A - B)$,
que es la representación de $A$ como unión de dos conjuntos disjuntos.

**b)** Dado un conjunto finito $A$, denotamos con $n(A)$ el número de elementos
del conjunto $A$. Axiomas:

- i) $n(A) \ge 0$
- ii) Si $A = \Phi$, entonces $n(A) = 0$.
- iii) Si $A$ y $B$ son finitos y disjuntos, entonces $n(A \cup B) = n(A) +
  n(B)$.

Pruebe que si $A$ y $B$ son conjuntos finitos tales que $A \cap B \ne \Phi$,
entonces

$$
n(A \cup B) = n(A) + n(B) - n(A \cap B)
$$

{{< details "Solución" >}}

**a)** Con $A - B = A \cap B'$ y la propiedad distributiva,

$$
(A \cap B) \cup (A \cap B') = A \cap (B \cup B') = A \cap U = A
$$

Además son disjuntos, porque un elemento no puede estar en $B$ y en $B'$ a la
vez:

$$
(A \cap B) \cap (A \cap B') = A \cap (B \cap B') = \Phi
$$

**b)** Por la parte a), aplicada a $B$, se tiene $B = (A \cap B) \cup (B - A)$
con los dos conjuntos disjuntos. Por el axioma iii,

$$
n(B) = n(A \cap B) + n(B - A)
$$

También $A \cup B = A \cup (B - A)$, y estos dos conjuntos son disjuntos. Por el
mismo axioma,

$$
n(A \cup B) = n(A) + n(B - A)
$$

De la primera igualdad, $n(B - A) = n(B) - n(A \cap B)$. Al reemplazar en la
segunda queda

$$
n(A \cup B) = n(A) + n(B) - n(A \cap B)
$$

{{< /details >}}

## Problema 4

(4 puntos) Sea $\mathcal{P}(A)$ el conjunto potencia de $A$.

**a)** Pruebe que si $A \subset B$, entonces $\mathcal{P}(A) \subset
\mathcal{P}(B)$.

**b)** Dé un ejemplo de dos conjuntos $A$ y $B$ tales que no se verifique el
contenido

$$
\mathcal{P}(A \cup B) \subset \mathcal{P}(A) \cup \mathcal{P}(B)
$$

{{< details "Solución" >}}

**a)** Sea $X \in \mathcal{P}(A)$. Eso significa que $X \subset A$. Como $A
\subset B$, por transitividad $X \subset B$, es decir, $X \in \mathcal{P}(B)$.
Todo elemento de $\mathcal{P}(A)$ está en $\mathcal{P}(B)$.

**b)** Sean $A = \{1\}$ y $B = \{2\}$. Entonces

$$
\mathcal{P}(A) \cup \mathcal{P}(B) = \{\Phi, \{1\}, \{2\}\}
$$

El conjunto $\{1, 2\}$ está en $\mathcal{P}(A \cup B)$, pero no está en esa
unión. El contenido no se verifica.

{{< /details >}}

## Problema 5

(4 puntos) Pruebe por inducción matemática:

$$
2^{n-1} \le n!, \qquad \forall n \in \mathbb{N}
$$

{{< details "Solución" >}}

**Caso base.** Para $n = 1$: $2^0 = 1 \le 1! = 1$. Se cumple.

**Paso inductivo.** Se supone que $2^{k-1} \le k!$ para algún $k \ge 1$. Se
multiplica por 2 y se usa que $2 \le k + 1$:

$$
2^{k} = 2 \cdot 2^{k-1} \le 2\,k! \le (k+1)\,k! = (k+1)!
$$

La desigualdad vale para $k + 1$. Por inducción, vale para todo $n \in
\mathbb{N}$.

{{< /details >}}

## Problema 6

(4 puntos) ¿Qué término del siguiente desarrollo tiene a $x$ e $y$ con los
mismos exponentes?

$$
\left(\frac{ax^6}{y^2} - \frac{by}{x^3}\right)^{18}
$$

{{< details "Solución" >}}

El término general es

$$
T_{r+1} = \binom{18}{r}\left(\frac{ax^6}{y^2}\right)^{18-r}\left(-\frac{by}{x^3}\right)^{r}
$$

Los exponentes son:

- De $x$: $6(18 - r) - 3r = 108 - 9r$.
- De $y$: $r - 2(18 - r) = 3r - 36$.

Se igualan: $108 - 9r = 3r - 36$, de donde $r = 12$. Es el **término 13**:

$$
T_{13} = \binom{18}{12} a^6 b^{12} = 18\,564\,a^6 b^{12}
$$

Los dos exponentes son 0, así que además es el término independiente de $x$ e
$y$.

{{< /details >}}
