---
title: "Física Matemática I: examen sustitutorio 2020-II"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2020-II"
original: "https://drive.google.com/file/d/1r9NyGbVtS3H5Ar2zrCXH9dsc96NowvcP/view"
date: 2026-12-22
draft: false
math: true
---

Examen de Física Matemática I de la malla 2004, enero de 2021. Cada pregunta
vale 5 puntos.

## Problema 1

Sean $F$ y $G$ dos funciones escalares diferenciables de $x$, $y$, $z$.
Demuestre que

$$
\nabla(FG)=F\,\nabla G+G\,\nabla F
$$

{{< details "Solución" >}}

Se escribe el gradiente por componentes y se aplica la regla del producto a cada
derivada parcial:

$$
\frac{\partial(FG)}{\partial x}=F\frac{\partial G}{\partial x}+G\frac{\partial F}{\partial x}
$$

Lo mismo vale para $y$ y para $z$. Se suman las tres componentes con sus
vectores unitarios:

$$
\nabla(FG)=F\left(\frac{\partial G}{\partial x}\hat\imath+\frac{\partial G}{\partial y}\hat\jmath+\frac{\partial G}{\partial z}\hat k\right)+G\left(\frac{\partial F}{\partial x}\hat\imath+\frac{\partial F}{\partial y}\hat\jmath+\frac{\partial F}{\partial z}\hat k\right)
$$

Los paréntesis son $\nabla G$ y $\nabla F$.

{{< /details >}}

## Problema 2

Encuentre la longitud de la curva $\vec
r(t)=\cos3t\,\hat\imath+\operatorname{sen}3t\,\hat\jmath$, para $0\le t\le2\pi$.

{{< details "Solución" >}}

La derivada es $\vec
r\,'(t)=-3\operatorname{sen}3t\,\hat\imath+3\cos3t\,\hat\jmath$, y su norma es
3:

$$
L=\int_0^{2\pi}\left|\vec r\,'(t)\right|dt=\int_0^{2\pi}3\,dt=6\pi
$$

La curva es la circunferencia de radio 1 recorrida tres veces, y
$3\cdot2\pi=6\pi$.

{{< /details >}}

## Problema 3

Sea la operación binaria $(\mathbb N,+)$:

$$
\mathbb N\times\mathbb N\to\mathbb N,\qquad(a,b)\mapsto c=a+b
$$

¿Qué tipo de estructura algebraica es? Indique las propiedades que cumple y las
que no cumple.

{{< details "Solución" >}}

**Cumple:**

- Clausura: la suma de dos naturales es un natural.
- Asociatividad: $(a+b)+c=a+(b+c)$.
- Conmutatividad: $a+b=b+a$.
- Elemento neutro, si $0\in\mathbb N$: $a+0=a$.

**No cumple:**

- Elemento inverso: para $a=1$ no existe un natural $b$ con $1+b=0$.

Por eso no es un grupo. Si $0\in\mathbb N$, es un **monoide conmutativo**. Si
los naturales empiezan en 1, tampoco hay neutro y es un **semigrupo
conmutativo**.

{{< /details >}}

## Problema 4

Calcule la integral

$$
\oint_C\frac{dz}{(z-a)^n},\qquad n=2,3,4,\ldots
$$

donde $z=a$ es un punto interior a la curva cerrada $C$.

{{< details "Solución" >}}

El integrando es analítico en todo punto salvo $z=a$. La curva $C$ se puede
deformar en una circunferencia de centro $a$ y radio $\varepsilon$, contenida en
su interior. Sobre ella $z-a=\varepsilon e^{i\theta}$ y $dz=i\varepsilon
e^{i\theta}d\theta$:

$$
\oint_C\frac{dz}{(z-a)^n}=\frac{i}{\varepsilon^{n-1}}\int_0^{2\pi}e^{i(1-n)\theta}\,d\theta
$$

Como $n\ge2$, el exponente no es cero y la función recorre un número entero de
periodos:

$$
\oint_C\frac{dz}{(z-a)^n}=\frac{i}{\varepsilon^{n-1}}\left[\frac{e^{i(1-n)\theta}}{i(1-n)}\right]_0^{2\pi}=0
$$

Solo el caso $n=1$ da un valor distinto de cero, $2\pi i$.

{{< /details >}}
