---
title: "Física Estadística: práctica calificada 2, 2015-II"
layout: "exam"
exam: "Práctica calificada 2"
semester: "2015-II"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/15FWCzGbVNhQWA0xm7CNdB6ABS5B84uNk/view"
date: 2026-12-22
draft: false
math: true
---

Práctica del 23 de noviembre de 2015.

## Problema 1

Suponga que pueden caer partículas aleatoriamente en un cuadrado de lado $d$ y
que la distribución de probabilidades es $P(x)=C$, donde $C$ es una constante,
para $0\lt x\lt d$, y $P(x)=0$ para $x\lt0$ o $x\gt d$. Calcule $\langle
x\rangle$ y $\sigma^2=\langle x^2\rangle-\langle x\rangle^2$. Recuerde que

$$
\int_{-\infty}^{\infty}P(x)\,dx=1
$$

{{< details "Solución" >}}

La normalización da $Cd=1$, o sea $C=1/d$. Los promedios son

$$
\langle x\rangle=\frac1d\int_0^dx\,dx=\frac d2,\qquad\langle x^2\rangle=\frac1d\int_0^dx^2dx=\frac{d^2}{3}
$$

$$
\sigma^2=\frac{d^2}{3}-\frac{d^2}{4}=\frac{d^2}{12}
$$

La desviación estándar es $\sigma=d/\sqrt{12}\approx0{,}29\,d$.

{{< /details >}}

## Problema 2

La distribución gaussiana está dada por

$$
P(x)\propto e^{-x^2/2\sigma^2},\qquad\text{es decir}\qquad P(x)=Ce^{-x^2/2\sigma^2}
$$

Calcule $C$. Ya que

$$
\int_{-\infty}^{\infty}P(x)\,dx
$$

no puede escribirse de forma simple, considere

$$
P(x)P(y)=C^2e^{-x^2/2\sigma^2}e^{-y^2/2\sigma^2}
$$

y que

$$
\int_{-\infty}^{\infty}\int_{-\infty}^{\infty}P(x)P(y)\,dx\,dy=1
$$

{{< details "Solución" >}}

El producto sólo depende de $r^2=x^2+y^2$. En coordenadas polares,
$dx\,dy=r\,dr\,d\theta$ y

$$
1=C^2\int_0^{2\pi}d\theta\int_0^\infty e^{-r^2/2\sigma^2}r\,dr=C^2(2\pi)\left[-\sigma^2e^{-r^2/2\sigma^2}\right]_0^\infty=2\pi\sigma^2C^2
$$

$$
C=\frac{1}{\sqrt{2\pi\sigma^2}}
$$

{{< /details >}}

## Problema 3

Sea $x$ una variable aleatoria continua que puede tomar cualquier valor $x\ge0$.
Una cantidad se dice que tiene una distribución exponencial si toma valores
entre $x$ y $x+dx$ con probabilidad

$$
P(x)\,dx=Ae^{-x/\lambda}dx
$$

donde $\lambda$ y $A$ son constantes.

- (a) Calcule la constante $A$.
- (b) Demuestre que el valor medio de la distribución de probabilidad es

$$
\langle x\rangle=\int_{-\infty}^{\infty}P(x)\,dx=\lambda
$$

**Nota:** la integral está escrita así en la copia. Le falta el factor $x$: el
valor medio es $\langle x\rangle=\int xP(x)\,dx$.

{{< details "Solución" >}}

**(a) Normalización.** La variable sólo toma valores $x\ge0$:

$$
1=A\int_0^\infty e^{-x/\lambda}dx=A\lambda\quad\Longrightarrow\quad A=\frac1\lambda
$$

**(b) Valor medio.** Se integra por partes:

$$
\langle x\rangle=\frac1\lambda\int_0^\infty xe^{-x/\lambda}dx=\left[-xe^{-x/\lambda}\right]_0^\infty+\int_0^\infty e^{-x/\lambda}dx=\lambda
$$

{{< /details >}}

## Problema 4

Considere un sistema de $N$ partículas distinguibles, que pueden ser encontradas
en dos estados (por ejemplo, niveles de energía), con energía nula o con energía
igual a $\varepsilon\gt0$, respectivamente. Dada la energía total $E$ de este
sistema, obtenga una expresión del número de maneras en que se distribuyen
dichas partículas en los dos estados. Determine todos los posibles microestados
accesibles para un sistema de tres partículas.

{{< details "Solución" >}}

Con $n=E/\varepsilon$ partículas en el nivel superior, el número de maneras es

$$
\Omega(E,N)=\frac{N!}{\left(\dfrac E\varepsilon\right)!\left(N-\dfrac E\varepsilon\right)!}
$$

Para $N=3$, cada microestado se indica con la energía de las partículas 1, 2 y
3:

| Energía total  | Microestados                                                                                | Número |
| -------------- | ------------------------------------------------------------------------------------------- | ------ |
| $0$            | $(0,0,0)$                                                                                   | $1$    |
| $\varepsilon$  | $(\varepsilon,0,0)$, $(0,\varepsilon,0)$, $(0,0,\varepsilon)$                               | $3$    |
| $2\varepsilon$ | $(\varepsilon,\varepsilon,0)$, $(\varepsilon,0,\varepsilon)$, $(0,\varepsilon,\varepsilon)$ | $3$    |
| $3\varepsilon$ | $(\varepsilon,\varepsilon,\varepsilon)$                                                     | $1$    |

En total hay $2^3=8$ microestados. Si la energía está fijada, sólo son
accesibles los de la fila correspondiente.

{{< /details >}}
