---
title: "Matemática Básica: examen parcial 2020-II (Rodríguez)"
layout: "exam"
exam: "Examen parcial (Rodríguez)"
semester: "2020-II"
author: "renzo-emerson-rodriguez-calderon"
original: "https://drive.google.com/file/d/17_hAzMA3Bm5-7DhQDrAcRL4VsWYPlEss/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 90 minutos. Las respuestas sin la debida justificación se califican
con puntuación nula.

## Problema 1

(3 puntos) Dadas las siguientes proposiciones:

- $p$: Jorge estudia matemática.
- $q$: Jorge recibirá un premio.

Después de simplificar mediante las leyes lógicas, exprese en lenguaje formal la
siguiente estructura molecular:

$$
\{[({\sim} p \land {\sim} q) \lor (p \to q)] \land [(p \leftarrow q) \lor ({\sim} p \land {\sim} q)]\} \land {\sim}(q \lor {\sim} p)
$$

{{< details "Solución" >}}

Se simplifica cada parte:

- Primer corchete: $({\sim} p \land {\sim} q) \lor ({\sim} p \lor q) \equiv
  {\sim} p \lor q$, por absorción.
- Segundo corchete: $(p \lor {\sim} q) \lor ({\sim} p \land {\sim} q) \equiv p
  \lor {\sim} q$, por absorción.
- Última parte: ${\sim}(q \lor {\sim} p)$ es la negación del primer resultado.

La conjunción contiene una proposición y su negación:

$$
({\sim} p \lor q) \land (p \lor {\sim} q) \land {\sim}({\sim} p \lor q) \equiv F
$$

La estructura es una **contradicción**: es falsa para cualquier valor de $p$ y
$q$.

{{< /details >}}

## Problema 2

(3 puntos) De un grupo de mujeres, se sabe lo siguiente:

- El 24 % de ellas tienen ojos azules pero no tienen 15 años.
- El 8 % no tienen ojos negros ni azules y son mayores de 18 años.
- El 14 % no tienen ojos negros ni azules y no son mayores de 18 años.

¿Qué porcentaje son quinceañeras de ojos azules, si ellas son la quinta parte de
todas las que tienen ojos negros?

{{< details "Solución" >}}

Sea $x$ el porcentaje de quinceañeras de ojos azules. Las que tienen ojos negros
son $5x$. Se separa el grupo por color de ojos:

- Azules: $24 + x$.
- Negros: $5x$.
- Otro color: $8 + 14 = 22$.

La suma es 100:

$$
24 + x + 5x + 22 = 100 \quad\Longrightarrow\quad x = 9
$$

Son el **9 %** del grupo.

{{< /details >}}

## Problema 3

(4 puntos) Aplicando inducción matemática, demuestre que si $x \gt 0$ y $n \in
\mathbb{N}$, entonces

$$
(1 + x)^n \ge 1 + nx
$$

{{< details "Solución" >}}

**Caso base.** Para $n = 1$, los dos lados son $1 + x$. Se cumple la igualdad.

**Paso inductivo.** Se supone que $(1 + x)^k \ge 1 + kx$. Como $1 + x \gt 0$, al
multiplicar por ese factor se conserva el sentido de la desigualdad:

$$
(1 + x)^{k+1} \ge (1 + kx)(1 + x) = 1 + (k+1)x + kx^2
$$

El término $kx^2$ es positivo. Al quitarlo,

$$
(1 + x)^{k+1} \ge 1 + (k + 1)x
$$

Por inducción, la desigualdad vale para todo $n \in \mathbb{N}$.

{{< /details >}}

## Problema 4

(4 puntos) Demuestre que

$$
\frac{(1+i)^n}{(1-i)^{n-1}} = i^n(1 - i)
$$

{{< details "Solución" >}}

Primero se calcula el cociente de las bases:

$$
\frac{1+i}{1-i} = \frac{(1+i)^2}{(1-i)(1+i)} = \frac{2i}{2} = i
$$

Se escribe el denominador como $(1-i)^{n-1} = (1-i)^n/(1-i)$. Entonces

$$
\frac{(1+i)^n}{(1-i)^{n-1}} = \left(\frac{1+i}{1-i}\right)^n (1-i) = i^n(1-i)
$$

{{< /details >}}

## Problema 5

(6 puntos) Si $a_n \in \mathbb{R}^+$, $n \in \mathbb{N}$, y $A$ es un conjunto
acotado superiormente, pruebe que $B$ es un conjunto acotado superiormente,
donde

$$
A = \{a_1 + a_2 + \cdots + a_n \mid n \in \mathbb{N}\}
$$

$$
B = \left\{\frac{\sqrt{a_1}}{1} + \frac{\sqrt{a_2}}{2} + \cdots + \frac{\sqrt{a_n}}{n} \;\middle|\; n \in \mathbb{N}\right\}
$$

{{< details "Solución" >}}

Sea $M$ una cota superior de $A$. Para dos reales cualesquiera, $(u - v)^2 \ge
0$ implica $uv \le \frac12(u^2 + v^2)$. Con $u = \sqrt{a_k}$ y $v = 1/k$,

$$
\frac{\sqrt{a_k}}{k} \le \frac12\left(a_k + \frac{1}{k^2}\right)
$$

Se suma desde $k = 1$ hasta $n$:

$$
\sum_{k=1}^{n} \frac{\sqrt{a_k}}{k} \le \frac12\sum_{k=1}^{n} a_k + \frac12\sum_{k=1}^{n}\frac{1}{k^2}
$$

La primera suma es un elemento de $A$, así que no pasa de $M$. La segunda
también está acotada, porque para $k \ge 2$ se cumple $k^2 \gt k(k-1)$:

$$
\sum_{k=1}^{n}\frac{1}{k^2} \le 1 + \sum_{k=2}^{n}\left(\frac{1}{k-1} - \frac1k\right) = 2 - \frac1n \lt 2
$$

Por lo tanto, todo elemento de $B$ es menor que $\frac12 M + 1$, y $B$ está
acotado superiormente.

{{< /details >}}
