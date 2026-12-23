---
title: "Física Estadística: examen parcial 2015-II"
layout: "exam"
exam: "Examen parcial"
semester: "2015-II"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/1iu0PKOjSm1lih-4TCYpzmxaJyTsKK5XH/view"
date: 2026-12-22
draft: false
math: true
---

Primer examen, 28 de octubre de 2015. El examen recuerda la relación

$$\left(\frac{\partial x}{\partial y}\right)_z\left(\frac{\partial y}{\partial z}\right)_x\left(\frac{\partial z}{\partial x}\right)_y=-1.$$

## Problema 1

Para una banda elástica se encuentra experimentalmente que

$$
\left(\frac{\partial J}{\partial L}\right)_T=\frac{aT}{L_0}\left[1+2\left(\frac{L_0}L\right)^3\right],
\qquad
\left(\frac{\partial J}{\partial T}\right)_L=\frac{aL}{L_0}\left[1-\left(\frac{L_0}L\right)^3\right],
$$

donde $J$ es la tensión, $a=1{,}0\times10^3$ dinas/K y $L_0=0{,}5$ m es la
longitud de la banda sin tensión.

1. Calcule $(\partial L/\partial T)_J$ y discuta su significado físico.
2. Halle la ecuación de estado $J(T,L)$ y demuestre que $dJ$ es una diferencial
   exacta.

En el original, la segunda derivada tiene el factor $aT/L_0$. Es una errata: con
ese factor $dJ$ no es exacta.

{{< details "Solución" >}}

**1.** De la relación cíclica,

$$
\left(\frac{\partial L}{\partial T}\right)_J
=-\frac{(\partial J/\partial T)_L}{(\partial J/\partial L)_T}
=-\frac LT\,\frac{1-(L_0/L)^3}{1+2(L_0/L)^3}.
$$

Para una banda estirada, $L>L_0$, la derivada es negativa: a tensión constante,
la banda se acorta cuando se calienta. Es lo contrario de lo que hace un metal.
Al calentarse, las cadenas del caucho se enredan más y tiran con más fuerza.

**2.** Las derivadas cruzadas deben ser iguales:

$$
\frac\partial{\partial T}\left(\frac{\partial J}{\partial L}\right)_T
=\frac a{L_0}\left[1+2\left(\frac{L_0}L\right)^3\right],
$$

$$
\frac\partial{\partial L}\left(\frac{\partial J}{\partial T}\right)_L
=\frac a{L_0}\frac\partial{\partial L}\left[L-\frac{L_0^3}{L^2}\right]
=\frac a{L_0}\left[1+2\left(\frac{L_0}L\right)^3\right].
$$

Son iguales, así que $dJ$ es exacta. Se integra la primera derivada respecto de
$L$ a temperatura constante:

$$J=aT\left[\frac L{L_0}-\left(\frac{L_0}L\right)^2\right]+\varphi(T).$$

Al derivar respecto de $T$ y comparar con el dato se obtiene $\varphi'(T)=0$.
Como $J=0$ en $L=L_0$, la constante es cero:

$$J(T,L)=aT\left[\frac L{L_0}-\left(\frac{L_0}L\right)^2\right].$$

{{< /details >}}

## Problema 2

¿De cuántas maneras se pueden colocar seis objetos en dos cajas, A y B, si cada
una debe tener al menos dos objetos?

{{< details "Solución" >}}

Con objetos distinguibles, la caja A puede tener 2, 3 o 4 objetos y el resto va
a la caja B:

$$\binom62+\binom63+\binom64=15+20+15=50.$$

Otra forma: de las $2^6=64$ distribuciones se quitan las que dejan 0 o 1 objeto
en alguna caja, $2(1+6)=14$, y quedan 50.

Si los objetos fueran idénticos, solo importaría cuántos hay en cada caja y
habría 3 maneras.

{{< /details >}}

## Problema 3

Se lanzan tres monedas.

1. ¿Cuál es la probabilidad de no obtener ningún sello?
2. ¿Cuál es la probabilidad de obtener al menos un sello?

{{< details "Solución" >}}

**1.** Hay $2^3=8$ resultados igualmente probables y solo uno no tiene sellos:
$P=\dfrac18$.

**2.** Es el suceso contrario: $P=1-\dfrac18=\dfrac78$.

{{< /details >}}

## Problema 4

La distribución binomial es

$$P_N(n)=\frac{N!}{n!\,(N-n)!}\,p^n(1-p)^{N-n}.$$

Demuestre que, si $p\ll1$ y $n\ll N$, se convierte en la distribución de Poisson

$$P_N(n)=\frac{a^n}{n!}\,e^{-a},$$

donde $a=Np$ es el número medio de sucesos. Grafique para $a=1$ y $N=6$.

{{< details "Solución" >}}

Se aproxima cada factor. Como $n\ll N$,

$$\frac{N!}{(N-n)!}=N(N-1)\cdots(N-n+1)\approx N^n.$$

Como $p\ll1$, $\ln(1-p)\approx-p$, y

$$(1-p)^{N-n}\approx e^{-p(N-n)}\approx e^{-Np}=e^{-a}.$$

Al juntar los factores,

$$P_N(n)\approx\frac{N^np^n}{n!}\,e^{-a}=\frac{a^n}{n!}\,e^{-a}.$$

Para $a=1$ y $N=6$ se tiene $p=1/6$:

| $n$ | Binomial | Poisson |
| --- | -------- | ------- |
| 0   | 0,3349   | 0,3679  |
| 1   | 0,4019   | 0,3679  |
| 2   | 0,2009   | 0,1839  |
| 3   | 0,0536   | 0,0613  |
| 4   | 0,0080   | 0,0153  |
| 5   | 0,0006   | 0,0031  |
| 6   | 0,0000   | 0,0005  |

{{< svg src="poisson.typ" alt="Distribución binomial con N igual a 6 y distribución de Poisson, ambas con media 1" >}}

La forma ya es parecida, aunque $N=6$ es pequeño y $p=1/6$ no es mucho menor
que 1.

{{< /details >}}
