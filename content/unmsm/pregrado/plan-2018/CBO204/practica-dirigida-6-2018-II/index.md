---
title: "Cálculo II: práctica dirigida 6, 2018-II"
layout: "exam"
exam: "Práctica dirigida 6"
semester: "2018-II"
original: "https://drive.google.com/file/d/1_gN0YfgwSBCXI_7OMpbuZSDnwdjREm98/view"
date: 2026-12-22
draft: false
math: true
---

Temas: sumas de Riemann, suma superior e inferior, interpretación geométrica y
propiedades de la integral.

## Problema 1

Determine una fórmula en términos de $n$ para cada una de las siguientes
sumatorias.

1. $\sum_{i=1}^{n} \frac{i}{2^i}$
2. $\sum_{i=1}^{n} i\,2^{i-1}$
3. $\sum_{i=1}^{n} \left(\sqrt{2i+1} - \sqrt{2i-1}\right)$
4. $\sum_{i=1}^{n} \frac{4}{(4i-3)(4i+1)}$
5. $\sum_{i=1}^{n} \frac{\sqrt{i+1} - \sqrt{i}}{\sqrt{i^2+1}}$
6. $\sum_{i=1}^{n} \frac{1}{2i^2+6i+4}$
7. $\sum_{i=1}^{n} \frac{2^i+3^i}{6^i}$
8. $\sum_{i=1}^{n} \frac{2i+1}{i^2(i+1)^2}$

**Nota:** en la 5, la suma no es telescópica con $i^2 + 1$ en el denominador. Sí
lo es con $i^2 + i$, que parece ser lo que se quiso escribir. La respuesta usa
$i^2 + i$.

{{< details "Solución" >}}

Casi todas son telescópicas: se escribe cada término como una diferencia y solo
quedan los extremos.

1. $2 - \frac{n+2}{2^n}$
2. $(n-1)\,2^n + 1$
3. $\sqrt{2n+1} - 1$
4. $1 - \frac{1}{4n+1} = \frac{4n}{4n+1}$
5. $1 - \frac{1}{\sqrt{n+1}}$
6. $\frac{n}{4(n+2)}$
7. $\frac{3}{2} - \frac{1}{2 \cdot 3^n} - \frac{1}{2^n}$
8. $1 - \frac{1}{(n+1)^2}$

Las diferencias que se usan son:

- En la 1: $\frac{i}{2^i} = \frac{i+1}{2^{i-1}} - \frac{i+2}{2^i}$
- En la 2: $i\,2^{i-1} = (i-1)2^i - (i-2)2^{i-1}$
- En la 4: $\frac{1}{4i-3} - \frac{1}{4i+1}$
- En la 5: $\frac{1}{\sqrt{i}} - \frac{1}{\sqrt{i+1}}$
- En la 6: $\frac{1}{2}\left(\frac{1}{i+1} - \frac{1}{i+2}\right)$
- En la 8: $\frac{1}{i^2} - \frac{1}{(i+1)^2}$

La 7 es la suma de dos progresiones geométricas de razones $\frac{1}{3}$ y
$\frac{1}{2}$.

{{< /details >}}

## Problema 2

Calcule las siguientes sumatorias.

1. $\sum_{i=1}^{20} 2i(i^2+3)$
2. $\sum_{i=1}^{100} \ln\left(\frac{i}{i+2}\right)$
3. $\sum_{i=1}^{100} \frac{1}{i(i+1)}$
4. $\sum_{i=1}^{100} \frac{i}{5^i}$
5. $\sum_{i=1}^{100} (10^{i+1} - 10^i)$
6. $\sum_{i=1}^{50} \frac{1}{4i^2-1}$
7. $\sum_{i=1}^{50} \operatorname{sen}^{2i}(2x)$
8. $\sum_{i=5}^{400} (\sqrt{i} - \sqrt{i-1} + 4)$

**Nota:** la hoja escribe el índice como $n$ en el límite inferior. Aquí se
escribe $i$, que es la variable de los términos.

{{< details "Solución" >}}

1. $2\left(\frac{20 \cdot 21}{2}\right)^2 + 6\left(\frac{20 \cdot
   21}{2}\right) = 89\,460$
2. $\ln\frac{1 \cdot 2}{101 \cdot 102} = -\ln 5151$
3. $1 - \frac{1}{101} = \frac{100}{101}$
4. $\frac{5}{16} - \frac{405}{16 \cdot 5^{100}} \approx \frac{5}{16}$
5. $10^{101} - 10$
6. $\frac{1}{2}\left(1 - \frac{1}{101}\right) = \frac{50}{101}$
7. $\tan^2(2x)\left(1 - \operatorname{sen}^{100}(2x)\right)$ si $\cos 2x \ne 0$,
   y $50$ si $\cos 2x = 0$
8. $\sqrt{400} - \sqrt{4} + 4 \cdot 396 = 1602$

En la 4, si $S$ es la suma, al restar $S - \frac{S}{5}$ queda una progresión
geométrica. La 7 es una progresión geométrica de razón
$\operatorname{sen}^2(2x)$.

{{< /details >}}

## Problema 3

Usando sumatorias, halle el área de la región limitada por los siguientes
gráficos.

1. $y = x + 1$, el eje $X$ y las rectas $x = 0$, $x = 3$
2. $y = 12 - x - x^2$, el eje $X$ y las rectas $x = -3$, $x = 2$
3. $y = 4 - x^2$, el eje $X$ y las rectas $x = 1$, $x = 2$
4. $y = 2\sqrt{x}$, el eje $X$ y la recta $x = 4$
5. $y = x^2$, $\;y = 4 - 3x^2$
6. $y = 4 - |x|$, el eje $X$
7. $y = \cos x$, el eje $X$ y las rectas $x = -\frac{\pi}{2}$, $x =
   \frac{\pi}{2}$
8. $y = 2^{-x}$, el eje $X$ y las rectas $x = -3$, $x = 0$
9. $y = (x-3)^2 + 2$, el eje $X$ y las rectas $x = 0$, $x = 6$
10. $y = \operatorname{senh} x$, el eje $X$ y las rectas $x = 0$, $x = 1$

{{< details "Solución" >}}

Se divide $[a, b]$ en $n$ partes iguales, con $x_i = a + \frac{(b-a)i}{n}$, y se
calcula

$$
A = \lim_{n \to \infty} \frac{b-a}{n}\sum_{i=1}^{n} f(x_i)
$$

Por ejemplo, en la 1:

$$
A = \lim_{n \to \infty} \frac{3}{n}\sum_{i=1}^{n}\left(\frac{3i}{n} + 1\right) = \lim_{n \to \infty}\left(\frac{9(n+1)}{2n} + 3\right) = \frac{15}{2}
$$

Las respuestas son:

1. $\frac{15}{2}$
2. $\frac{305}{6}$
3. $\frac{5}{3}$
4. $\frac{32}{3}$
5. $\frac{16}{3}$
6. $16$
7. $2$
8. $\frac{7}{\ln 2}$
9. $30$
10. $\cosh 1 - 1$

Las sumas de la 2, 3, 5, 6 y 9 usan las fórmulas de $\sum i$ y $\sum i^2$. Las
otras piden un paso más.

**En la 4** conviene una partición desigual, $x_i = \frac{4i^2}{n^2}$, para
quitar la raíz. Con $\Delta x_i = \frac{4(2i-1)}{n^2}$ y $f(x_i) =
\frac{4i}{n}$,

$$
A = \lim_{n \to \infty}\frac{16}{n^3}\sum_{i=1}^{n}(2i^2 - i) = \frac{32}{3}
$$

**En la 7**, por simetría, se duplica el área de $\left[0,
\frac{\pi}{2}\right]$. Con $h = \frac{\pi}{2n}$,

$$
h\sum_{i=1}^{n}\cos(ih) = \frac{h}{2}\left(\frac{\operatorname{sen}\left(\frac{\pi}{2} + \frac{h}{2}\right)}{\operatorname{sen}\frac{h}{2}} - 1\right) \to 1
$$

**En la 8** la suma es geométrica, de razón $r = 2^{-3/n}$ con $r^n =
\frac{1}{8}$:

$$
\frac{24}{n}\sum_{i=1}^{n} r^i = \frac{21\,r}{n(1-r)} \to \frac{21}{3\ln 2}
$$

**En la 10** se escribe $\operatorname{senh} x = \frac{e^x - e^{-x}}{2}$ y se
suman dos progresiones geométricas.

{{< /details >}}

## Problema 4

Exprese el siguiente límite como una integral definida.

**a)** $\displaystyle\lim_{n \to
\infty}\sum_{i=1}^{n}\left(\frac{n}{n+i}\right)\frac{1}{n}$

**b)** $\displaystyle\lim_{n \to \infty}\sum_{i=1}^{n}\frac{n}{i^2}$ en $[1, 2]$

**c)** $\displaystyle\lim_{n \to
\infty}\sum_{i=1}^{n}\frac{2n+4i}{2n^2+4in+4i^2}$ en $[2, 6]$

**Nota:** el límite de b), tal como está impreso, es infinito, porque el primer
término ya vale $n$. Parece faltar $n + i$ en lugar de $i$. La solución usa
$\frac{n}{(n+i)^2}$.

{{< details "Solución" >}}

**a)** Con $x_i = \frac{i}{n}$ en $[0, 1]$ y $\Delta x = \frac{1}{n}$,

$$
\int_0^1 \frac{dx}{1+x} = \ln 2
$$

**b)** Con $x_i = 1 + \frac{i}{n}$, el término $\frac{n}{(n+i)^2}$ es
$\frac{1}{x_i^2}\,\Delta x$:

$$
\int_1^2 \frac{dx}{x^2} = \frac{1}{2}
$$

**c)** Con $x_i = 2 + \frac{4i}{n}$ y $\Delta x = \frac{4}{n}$, se divide entre
$n^2$ y se reemplaza $\frac{4i}{n} = x_i - 2$. El denominador queda $x_i +
\frac{(x_i-2)^2}{4} = \frac{x_i^2+4}{4}$. Entonces

$$
\int_2^6 \frac{x}{x^2+4}\,dx = \frac{1}{2}\ln\frac{40}{8} = \frac{\ln 5}{2}
$$

{{< /details >}}

## Problema 5

Demuestre usando la definición en cada caso.

**a)** $\displaystyle\int_a^b K\,dx = K(b-a)$

**b)** $\displaystyle\int_a^b x\,dx = \frac{b^2-a^2}{2}$

**c)** $\displaystyle\int_a^b x^2\,dx = \frac{b^3-a^3}{3}$

{{< details "Solución" >}}

Las tres funciones son continuas, así que son integrables y basta una sucesión
de sumas de Riemann. Sean $h = \frac{b-a}{n}$ y $x_i = a + ih$.

**a)** Toda suma vale $\sum_{i=1}^{n} K h = Knh = K(b-a)$.

**b)** La suma es

$$
h\sum_{i=1}^{n}(a+ih) = a(b-a) + (b-a)^2\,\frac{n+1}{2n}
$$

Su límite es $a(b-a) + \frac{(b-a)^2}{2} = \frac{b^2-a^2}{2}$.

**c)** La suma es

$$
h\sum_{i=1}^{n}(a+ih)^2 = a^2(b-a) + a(b-a)^2\,\frac{n+1}{n} + (b-a)^3\,\frac{(n+1)(2n+1)}{6n^2}
$$

Su límite es

$$
a^2(b-a) + a(b-a)^2 + \frac{(b-a)^3}{3} = \frac{b^3-a^3}{3}
$$

{{< /details >}}

## Problema 6

Pruebe los siguientes enunciados.

**a)** Sea $f: [a, b] \to \mathbb{R}$ una función integrable en $[a, b]$. Si
$f(x) \ge 0$ para todo $x \in [a, b]$, entonces

$$
\int_a^b f(x)\,dx \ge 0
$$

**b)** Si $f, g: [a, b] \to \mathbb{R}$ son integrables en $[a, b]$ y se tiene
$f(x) \le g(x)$ para todo $x \in [a, b]$, entonces

$$
\int_a^b f(x)\,dx \le \int_a^b g(x)\,dx
$$

**c)** Si $f$ es integrable en $[a, b]$ y se tiene $m \le f(x) \le M$ para todo
$x \in [a, b]$, entonces

$$
m(b-a) \le \int_a^b f(x)\,dx \le M(b-a)
$$

{{< details "Solución" >}}

**a)** En cualquier partición, el ínfimo de $f$ en cada subintervalo es mayor o
igual que 0. Entonces toda suma inferior es mayor o igual que 0. La integral es
el supremo de las sumas inferiores, así que también lo es.

**b)** La función $g - f$ es integrable y no negativa. Por a) y la linealidad,

$$
\int_a^b g(x)\,dx - \int_a^b f(x)\,dx = \int_a^b (g(x)-f(x))\,dx \ge 0
$$

**c)** Se aplica b) a $m \le f(x)$ y a $f(x) \le M$. La integral de una
constante $K$ es $K(b-a)$.

{{< /details >}}

## Problema 7

Aplicando propiedades de la integral definida, verifique que:

**a)** $\displaystyle\int_0^1 \sqrt{1+x^2}\,dx \le \int_0^1 \sqrt{1+x}\,dx$

**b)** $\displaystyle 2 \le \int_{-1}^1 \sqrt{1+x^2}\,dx \le 2\sqrt{2}$

**c)** $\displaystyle\frac{26}{3} \le \int_1^3 \sqrt{1+x^4}\,dx$

**d)** $\displaystyle\frac{\sqrt{2}\,\pi}{24} \le \int_{\pi/6}^{\pi/4} \cos
x\,dx \le \frac{\sqrt{3}\,\pi}{24}$

**e)** $\displaystyle\int_0^{\pi/2} x\operatorname{sen} x\,dx \le
\frac{\pi^2}{8}$

**f)** $\displaystyle\left|\int_0^{2\pi} f(x)\operatorname{sen} 2x\,dx\right|
\le \int_0^{2\pi} |f(x)|\,dx$

{{< details "Solución" >}}

Se usan las propiedades del problema 6.

**a)** En $[0, 1]$ se cumple $x^2 \le x$. Entonces $\sqrt{1+x^2} \le
\sqrt{1+x}$.

**b)** En $[-1, 1]$ se cumple $1 \le \sqrt{1+x^2} \le \sqrt{2}$, y el intervalo
mide 2.

**c)** Como $\sqrt{1+x^4} \ge x^2$,

$$
\int_1^3 \sqrt{1+x^4}\,dx \ge \int_1^3 x^2\,dx = \frac{27-1}{3} = \frac{26}{3}
$$

**d)** El coseno decrece en el intervalo, así que $\frac{\sqrt{2}}{2} \le \cos x
\le \frac{\sqrt{3}}{2}$. El intervalo mide $\frac{\pi}{4} - \frac{\pi}{6} =
\frac{\pi}{12}$.

**e)** En $\left[0, \frac{\pi}{2}\right]$ se cumple $x\operatorname{sen} x \le
x$, y $\int_0^{\pi/2} x\,dx = \frac{\pi^2}{8}$.

**f)** El valor absoluto de una integral no supera a la integral del valor
absoluto, y $|\operatorname{sen} 2x| \le 1$:

$$
\left|\int_0^{2\pi} f(x)\operatorname{sen} 2x\,dx\right| \le \int_0^{2\pi} |f(x)||\operatorname{sen} 2x|\,dx \le \int_0^{2\pi} |f(x)|\,dx
$$

{{< /details >}}

## Problema 8

Sea una cierta partición $\mathcal{P}$ y sea $\bar{x}_k$ un punto cualquiera en
$[x_{k-1}, x_k]$. Demuestre que, cualquiera que sea la elección de los
$\bar{x}_k$, se tiene

$$
L(f, \mathcal{P}) \le \sum_{k=1}^{n} f(\bar{x}_k)(x_k - x_{k-1}) \le U(f, \mathcal{P})
$$

Concluya que si $f$ es integrable se tiene

$$
\left|\int_a^b f(x)\,dx - \sum_{k=1}^{n} f(\bar{x}_k)(x_k - x_{k-1})\right| \le U(f, \mathcal{P}) - L(f, \mathcal{P})
$$

{{< details "Solución" >}}

Sean $m_k$ y $M_k$ el ínfimo y el supremo de $f$ en $[x_{k-1}, x_k]$. Como
$\bar{x}_k$ está en ese intervalo,

$$
m_k \le f(\bar{x}_k) \le M_k
$$

Se multiplica por $x_k - x_{k-1} \gt 0$ y se suma sobre $k$. Eso da la primera
desigualdad.

Si $f$ es integrable, también $L(f, \mathcal{P}) \le \int_a^b f(x)\,dx \le U(f,
\mathcal{P})$. La integral y la suma de Riemann están en el mismo intervalo $[L,
U]$. Su distancia no puede superar la longitud $U - L$.

{{< /details >}}

## Problema 9

Definimos la función de Dirichlet como

$$
f(x) = \begin{cases} 1 & \text{si } x \in \mathbb{Q} \\ 0 & \text{si } x \notin \mathbb{Q} \end{cases}
$$

¿Será la función de Dirichlet integrable en $[0, 1]$?

{{< details "Solución" >}}

No. Todo subintervalo de cualquier partición contiene racionales e irracionales.
Entonces el supremo de $f$ en él es 1 y el ínfimo es 0. Para toda partición,

$$
U(f, \mathcal{P}) = 1, \qquad L(f, \mathcal{P}) = 0
$$

La integral superior vale 1 y la inferior vale 0. Como son distintas, $f$ no es
integrable.

{{< /details >}}

## Problema 10

Si $f$ es integrable sobre un intervalo $[a, b]$, demuestre que para cualquier
número $c$

$$
\int_a^b f(x)\,dx = \int_{a+c}^{b+c} f(x-c)\,dx
$$

¿Qué significa esto geométricamente?

{{< details "Solución" >}}

Sea $g(x) = f(x-c)$ en $[a+c, b+c]$. A cada partición $\{x_k\}$ de $[a, b]$ le
corresponde la partición $\{x_k + c\}$ de $[a+c, b+c]$, y toda partición de este
intervalo sale así.

Los subintervalos tienen la misma longitud. Además, $g$ toma en $[x_{k-1}+c,\,
x_k+c]$ los mismos valores que $f$ en $[x_{k-1}, x_k]$. Entonces las sumas
superiores e inferiores de $f$ y $g$ son iguales. Por eso $g$ es integrable y
las dos integrales coinciden.

Geométricamente, trasladar horizontalmente una región no cambia su área.

{{< /details >}}

## Problema 11

Demuestre que si $f$ es una función monótona sobre $[a, b]$, entonces $f$ es
integrable sobre $[a, b]$.

{{< details "Solución" >}}

Sea $f$ creciente; si es decreciente se trabaja con $-f$. Está acotada por
$f(a)$ y $f(b)$. Se toma la partición en $n$ partes iguales. En cada
subintervalo el ínfimo es $f(x_{k-1})$ y el supremo es $f(x_k)$:

$$
U - L = \frac{b-a}{n}\sum_{k=1}^{n}\left(f(x_k) - f(x_{k-1})\right) = \frac{(b-a)(f(b)-f(a))}{n}
$$

Dado $\varepsilon \gt 0$, basta un $n$ grande para que $U - L \lt \varepsilon$.
Por el criterio de Riemann, $f$ es integrable.

{{< /details >}}

## Problema 12

Decimos que una función $f: A \to \mathbb{R}$ es lipschitziana cuando existe una
constante $M \ge 0$ que verifica

$$
|f(x) - f(y)| \le M|x-y| \quad \forall x, y \in A
$$

Suponga que $g: [a, b] \to \mathbb{R}$ es una función acotada e integrable.
Defina

$$
\varphi(x) = \int_a^x g(t)\,dt
$$

Pruebe que $\varphi$ es lipschitziana. ¿Será $\varphi$ continua?

{{< details "Solución" >}}

Como $g$ es acotada, existe $M \ge 0$ con $|g(t)| \le M$ en $[a, b]$. Para $y
\le x$,

$$
|\varphi(x) - \varphi(y)| = \left|\int_y^x g(t)\,dt\right| \le \int_y^x |g(t)|\,dt \le M|x-y|
$$

El caso $x \lt y$ es igual. Entonces $\varphi$ es lipschitziana.

Sí es continua. Dado $\varepsilon \gt 0$, se toma $\delta =
\frac{\varepsilon}{M+1}$. Si $|x-y| \lt \delta$, entonces
$|\varphi(x)-\varphi(y)| \le M\delta \lt \varepsilon$.

{{< /details >}}

## Problema 13

Sea $f(x) = e^x$ para todo $x \in [0, 2]$. Demuestre que para todo $\varepsilon
\gt 0$ existen $n = n(\varepsilon) \in \mathbb{N}$ rectángulos $R_1 = [a_1, b_1]
\times [c_1, d_1]$, $R_2 = [a_2, b_2] \times [c_2, d_2]$, …, $R_n = [a_n, b_n]
\times [c_n, d_n]$ tales que

$$
\text{Graf}(f) = \bigcup_{k=1}^{n} R_k \quad \text{y} \quad \sum_{i=1}^{n} \text{Área}(R_i) \lt \varepsilon
$$

**Nota:** la gráfica no puede ser igual a una unión de rectángulos con área. La
condición correcta es que la gráfica esté contenida en la unión, y eso es lo que
se demuestra.

{{< details "Solución" >}}

Se divide $[0, 2]$ en $n$ partes iguales con $x_k = \frac{2k}{n}$, y se toma

$$
R_k = [x_{k-1}, x_k] \times \left[e^{x_{k-1}}, e^{x_k}\right]
$$

Como $e^x$ es creciente, si $x \in [x_{k-1}, x_k]$ entonces $(x, e^x) \in R_k$.
Por eso $\text{Graf}(f) \subset \bigcup R_k$. La suma de las áreas es
telescópica:

$$
\sum_{k=1}^{n}\frac{2}{n}\left(e^{x_k} - e^{x_{k-1}}\right) = \frac{2(e^2-1)}{n}
$$

Es menor que $\varepsilon$ si se elige $n \gt \frac{2(e^2-1)}{\varepsilon}$.

{{< /details >}}

## Problema 14

Sea $f: [a, b] \to \mathbb{R}$ integrable tal que $0 \le m \le f(x) \le M$.
Demuestre que:

**a)** $\displaystyle m \le \left(\frac{1}{b-a}\int_a^b f(x)^2\,dx\right)^{1/2}
\le M$

**b)** Existe $c \in [a, b]$ tal que $\displaystyle f(c) =
\left[\frac{1}{b-a}\int_a^b f(x)^2\,dx\right]^{1/2}$ si $f$ es continua.

{{< details "Solución" >}}

**a)** Como $0 \le m \le f(x) \le M$, se tiene $m^2 \le f(x)^2 \le M^2$, y $f^2$
es integrable. Al integrar,

$$
m^2(b-a) \le \int_a^b f(x)^2\,dx \le M^2(b-a)
$$

Se divide entre $b-a$ y se saca la raíz cuadrada.

**b)** Si $f$ es continua en $[a, b]$, alcanza su mínimo $m_0$ y su máximo
$M_0$. Por a) con esos valores, el número

$$
r = \left[\frac{1}{b-a}\int_a^b f(x)^2\,dx\right]^{1/2}
$$

está entre $m_0$ y $M_0$. Por el teorema del valor intermedio, existe $c$ con
$f(c) = r$.

{{< /details >}}
