---
title: "Física Moderna II: práctica calificada 1 2022-II"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2022-II"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/149WqXfEnOB_4mtZBYaiOT1t3VFUc-ECb/view"
date: 2026-12-22
draft: false
math: true
---

Práctica del 21 de octubre de 2022. Duró 2 horas y cada pregunta valía 4 puntos.

## Problema 1

Obtener la ley de desplazamiento de Wien y la constante que en ella aparece a
partir de la densidad espectral de energía de Planck.

{{< details "Solución" >}}

La densidad de energía por unidad de longitud de onda es

$$
u(\lambda, T) = \frac{8\pi hc}{\lambda^5}\,\frac{1}{e^{hc/\lambda k_B T} - 1}
$$

Con $x = hc/(\lambda k_B T)$ queda, a temperatura fija,

$$
u \propto \frac{x^5}{e^x - 1}
$$

El máximo cumple $du/dx = 0$:

$$
5\,(e^x - 1) = x\,e^x \quad\Rightarrow\quad x = 5\,(1 - e^{-x})
$$

La raíz distinta de cero se halla por iteración. Al empezar con $x = 5$ se
obtiene 4.9663, luego 4.9652 y converge a $x = 4.9651$. Como $x$ es un número
fijo, el producto $\lambda_{\text{máx}} T$ también lo es:

$$
\lambda_{\text{máx}}\,T = \frac{hc}{4.9651\,k_B} = 2.898 \times 10^{-3}\ \text{m K}
$$

{{< /details >}}

## Problema 2

1. Luz de longitud de onda 4000 Å ilumina una superficie de litio, cuya función
   trabajo es $W_0 = 2.13\ \text{eV}$. Hallar la energía cinética de los
   fotoelectrones.
2. ¿Cuál es la máxima longitud de onda capaz de extraer fotoelectrones del litio
   a la velocidad de $0.95c$?

{{< details "Solución" >}}

**1.** La energía del fotón es

$$
E = \frac{hc}{\lambda} = \frac{12398\ \text{eV Å}}{4000\ \text{Å}} = 3.10\ \text{eV}
$$

La energía cinética máxima de los fotoelectrones es entonces

$$
K = E - W_0 = 3.10 - 2.13 = 0.97\ \text{eV}
$$

**2.** A $0.95c$ hay que usar la energía cinética relativista:

$$
\gamma = \frac{1}{\sqrt{1 - 0.95^2}} = 3.203
$$

$$
K = (\gamma - 1)\,m_e c^2 = 2.203 \times 0.511\ \text{MeV} = 1.126\ \text{MeV}
$$

Los 2.13 eV de la función trabajo son despreciables frente a esa energía. La
longitud de onda debe ser, a lo más,

$$
\lambda = \frac{hc}{K + W_0} = \frac{0.012398\ \text{MeV Å}}{1.126\ \text{MeV}} = 0.0110\ \text{Å} = 1.10\ \text{pm}
$$

Es un fotón de rayos gamma.

{{< /details >}}

## Problema 3

Un electrón se mueve en una órbita circular de 0.5 cm de radio en un campo
magnético uniforme $B = 46$ gauss. ¿Cuál es la longitud de onda asociada al
electrón?

{{< details "Solución" >}}

La fuerza magnética es la fuerza centrípeta, $evB = mv^2/r$, y de ahí sale el
momento lineal:

$$
p = eBr = (1.602 \times 10^{-19})(46 \times 10^{-4})(5 \times 10^{-3}) = 3.69 \times 10^{-24}\ \text{kg m/s}
$$

La longitud de onda de De Broglie es

$$
\lambda = \frac{h}{p} = \frac{6.626 \times 10^{-34}}{3.69 \times 10^{-24}} = 1.80 \times 10^{-10}\ \text{m} = 1.80\ \text{Å}
$$

La relación $p = eBr$ también vale en relatividad. Aquí $v = p/m = 4.0 \times
10^6\ \text{m/s}$, cerca del 1 % de $c$.

{{< /details >}}

## Problema 4

¿Cuánto aumenta el radio del átomo de hidrógeno en el estado fundamental si
absorbe fotones de 12.09 eV?

{{< details "Solución" >}}

La energía final es

$$
E_n = -13.6 + 12.09 = -1.51\ \text{eV}
$$

En el modelo de Bohr $E_n = -13.6\ \text{eV}/n^2$, así que

$$
n = \sqrt{\frac{13.6}{1.51}} = 3
$$

El radio de la órbita es $r_n = n^2 a_0$ y pasa de $a_0$ a $9a_0$. El aumento es

$$
\Delta r = 8a_0 = 8 \times 0.529\ \text{Å} = 4.23\ \text{Å}
$$

{{< /details >}}

## Problema 5

Los estados monoparticulares de dos electrones vienen descritos por las
funciones de onda espaciales

$$
\psi_1 = A\,e^{-r_1/a_0}, \qquad \psi_2 = B\,r_2 \cos\theta\, e^{-2r_2/a_0}
$$

1. Calcular $A$ y $B$ para que estén debidamente normalizadas.
2. ¿Son ortogonales $\psi_1$ y $\psi_2$?

{{< details "Solución" >}}

Usamos la integral

$$
\int_0^\infty r^n e^{-br}\,dr = \frac{n!}{b^{n+1}}
$$

**1.** Para $\psi_1$ la integral angular vale $4\pi$:

$$
1 = 4\pi A^2 \int_0^\infty r^2 e^{-2r/a_0}\,dr = 4\pi A^2\,\frac{2a_0^3}{8} = \pi a_0^3 A^2
$$

$$
A = \frac{1}{\sqrt{\pi a_0^3}}
$$

Para $\psi_2$ la integral angular de $\cos^2\theta$ vale $4\pi/3$:

$$
1 = \frac{4\pi}{3} B^2 \int_0^\infty r^4 e^{-4r/a_0}\,dr = \frac{4\pi}{3} B^2\,\frac{24\,a_0^5}{1024} = \frac{\pi a_0^5}{32}\,B^2
$$

$$
B = \sqrt{\frac{32}{\pi a_0^5}}
$$

**2.** El producto interno se toma sobre la misma coordenada $\vec{r}$:

$$
\langle \psi_1 | \psi_2 \rangle = 2\pi AB \int_0^\infty r^3 e^{-3r/a_0}\,dr \int_0^\pi \cos\theta \sin\theta\,d\theta
$$

La integral en $\theta$ es cero, así que las dos funciones son ortogonales. La
causa es la paridad: $\psi_1$ es par y $\psi_2$ es impar al cambiar $\vec{r}$
por $-\vec{r}$.

{{< /details >}}
