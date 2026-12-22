---
title: "Cálculo II: práctica dirigida 14, 2018-II"
layout: "exam"
exam: "Práctica dirigida 14"
semester: "2018-II"
original: "https://drive.google.com/file/d/1_5BGA81O77zkgDxEj02HoPAAy7F5JtKo/view"
date: 2026-12-22
draft: false
math: true
---

Temas: función gamma y beta. Propiedades.

Las soluciones usan las definiciones $\Gamma(x) = \int_0^{+\infty}
t^{x-1}e^{-t}\,dt$, con $x \gt 0$, y $B(m, n) = \int_0^1
x^{m-1}(1-x)^{n-1}\,dx$, con $m \gt 0$ y $n \gt 0$.

## Problema 1

Demuestre: $\Gamma(x+1) = x\Gamma(x)$, $\;\Gamma(1) = 1$.

{{< details "Solución" >}}

Se integra por partes, con $u = t^x$ y $dv = e^{-t}\,dt$:

$$
\Gamma(x+1) = \int_0^{+\infty} t^xe^{-t}\,dt = \left[-t^xe^{-t}\right]_0^{+\infty} + x\int_0^{+\infty} t^{x-1}e^{-t}\,dt = x\Gamma(x)
$$

El corchete es cero porque $x \gt 0$ y la exponencial domina a la potencia.
Además,

$$
\Gamma(1) = \int_0^{+\infty} e^{-t}\,dt = 1
$$

De ambas resulta $\Gamma(n+1) = n!$ para $n$ entero no negativo.

{{< /details >}}

## Problema 2

Sabiendo que $\Gamma\left(\frac{1}{2}\right) = \sqrt{\pi}$, calcule las
siguientes integrales:

**a)** $\int_0^{+\infty} \sqrt{x}\,e^{-x}\,dx$

**b)** $\int_0^{+\infty} x^{3/2}e^{-9x}\,dx$

**c)** $\int_0^{+\infty} \sqrt{x}\,e^{-8x^3}\,dx$

**d)** $\int_0^{+\infty} x^{3/2}e^{-3x}\,dx$

**e)** $\int_0^{+\infty} x^3e^{-2x^2}\,dx$

**f)** $\int_0^{+\infty} (x+1)^2e^{-x^2}\,dx$

**g)** $\int_0^{+\infty} x^2e^{-2x^2}\,dx$

**h)** $\int_0^1 \frac{dx}{\sqrt{-2\ln x}}$

{{< details "Solución" >}}

**a)** $\Gamma\left(\frac{3}{2}\right) =
\frac{1}{2}\Gamma\left(\frac{1}{2}\right) = \frac{\sqrt{\pi}}{2}$

**b)** Con $u = 9x$: $\frac{1}{9^{5/2}}\Gamma\left(\frac{5}{2}\right) =
\frac{1}{243} \cdot \frac{3\sqrt{\pi}}{4} = \frac{\sqrt{\pi}}{324}$

**c)** Con $u = 8x^3$: $\frac{1}{6\sqrt{2}}\int_0^{+\infty} u^{-1/2}e^{-u}\,du =
\frac{\sqrt{\pi}}{6\sqrt{2}} = \frac{\sqrt{2\pi}}{12}$

**d)** Con $u = 3x$: $\frac{1}{3^{5/2}}\Gamma\left(\frac{5}{2}\right) =
\frac{1}{9\sqrt{3}} \cdot \frac{3\sqrt{\pi}}{4} = \frac{\sqrt{3\pi}}{36}$

**e)** Con $u = 2x^2$: $\frac{1}{8}\int_0^{+\infty} ue^{-u}\,du =
\frac{1}{8}\Gamma(2) = \frac{1}{8}$

**f)** Se desarrolla el cuadrado y se usa $u = x^2$ en cada término:

$$
\int_0^{+\infty} (x^2+2x+1)e^{-x^2}\,dx = \frac{\sqrt{\pi}}{4} + 1 + \frac{\sqrt{\pi}}{2} = 1 + \frac{3\sqrt{\pi}}{4}
$$

**g)** Con $u = 2x^2$: $\frac{1}{4\sqrt{2}}\Gamma\left(\frac{3}{2}\right) =
\frac{\sqrt{\pi}}{8\sqrt{2}} = \frac{\sqrt{2\pi}}{16}$

**h)** Con $x = e^{-u}$: $\frac{1}{\sqrt{2}}\int_0^{+\infty}
u^{-1/2}e^{-u}\,du = \frac{\sqrt{\pi}}{\sqrt{2}} = \sqrt{\frac{\pi}{2}}$

{{< /details >}}

## Problema 3

Demuestre:

$$
\int_0^{+\infty} x^pe^{-x^2}\,dx = \frac{1}{2}\,\Gamma\left(\frac{p+1}{2}\right), \quad p \gt -1
$$

{{< details "Solución" >}}

Con $u = x^2$, $x = u^{1/2}$ y $dx = \frac{1}{2}u^{-1/2}\,du$:

$$
\int_0^{+\infty} x^pe^{-x^2}\,dx = \frac{1}{2}\int_0^{+\infty} u^{\frac{p-1}{2}}e^{-u}\,du = \frac{1}{2}\,\Gamma\left(\frac{p+1}{2}\right)
$$

La condición $p \gt -1$ hace que el argumento de $\Gamma$ sea positivo.

{{< /details >}}

## Problema 4

Demuestre:

$$
\int_0^1 x^m(\ln x)^n\,dx = \frac{(-1)^nn!}{(m+1)^{n+1}}, \quad n \in \mathbb{Z},\; m \gt -1
$$

**Nota:** la fórmula necesita $n \ge 0$, porque $n!$ no está definido para
enteros negativos.

{{< details "Solución" >}}

Con $x = e^{-t}$, $\ln x = -t$ y $dx = -e^{-t}\,dt$:

$$
\int_0^1 x^m(\ln x)^n\,dx = (-1)^n\int_0^{+\infty} t^ne^{-(m+1)t}\,dt
$$

Ahora se cambia $u = (m+1)t$, con $m+1 \gt 0$:

$$
(-1)^n\frac{1}{(m+1)^{n+1}}\int_0^{+\infty} u^ne^{-u}\,du = \frac{(-1)^n\,\Gamma(n+1)}{(m+1)^{n+1}} = \frac{(-1)^nn!}{(m+1)^{n+1}}
$$

{{< /details >}}

## Problema 5

Si $m$, $n$ y $a$ son constantes positivas, demuestre:

$$
\int_0^1 x^me^{-ax^n}\,dx = \frac{1}{na^{(m+1)/n}}\,\Gamma\left(\frac{m+1}{n}\right)
$$

**Nota:** el límite superior debe ser $+\infty$. Con 1, como está en la hoja, la
igualdad es falsa.

{{< details "Solución" >}}

Se demuestra con límite superior $+\infty$. Sea $u = ax^n$. Entonces $x =
\left(\frac{u}{a}\right)^{1/n}$ y

$$
x^m\,dx = \frac{1}{na^{(m+1)/n}}\,u^{\frac{m+1}{n}-1}\,du
$$

Por lo tanto,

$$
\int_0^{+\infty} x^me^{-ax^n}\,dx = \frac{1}{na^{(m+1)/n}}\int_0^{+\infty} u^{\frac{m+1}{n}-1}e^{-u}\,du = \frac{1}{na^{(m+1)/n}}\,\Gamma\left(\frac{m+1}{n}\right)
$$

El integrando es positivo, así que la integral hasta 1 es menor que ese valor.

{{< /details >}}

## Problema 6

Verifique que

$$
\int_0^{+\infty} \frac{(t-1)^p}{t^2}\,dt = \Gamma(1+p)\,\Gamma(1-p), \quad |p| \lt 1
$$

**Nota:** el límite inferior debe ser 1. Desde 0, como está en la hoja, la
integral diverge en $t = 0$.

{{< details "Solución" >}}

Se verifica con límite inferior 1. Con $t = \frac{1}{u}$, $\frac{dt}{t^2} = -du$
y $t - 1 = \frac{1-u}{u}$:

$$
\int_1^{+\infty} \frac{(t-1)^p}{t^2}\,dt = \int_0^1 u^{-p}(1-u)^p\,du = B(1-p,\,1+p)
$$

Por la relación entre beta y gamma,

$$
B(1-p,\,1+p) = \frac{\Gamma(1-p)\,\Gamma(1+p)}{\Gamma(2)} = \Gamma(1+p)\,\Gamma(1-p)
$$

La condición $|p| \lt 1$ hace que los dos argumentos sean positivos.

{{< /details >}}

## Problema 7

Pruebe los siguientes enunciados:

**a)** $B(m, n) = B(n, m)$

**b)** $\int_0^{\pi/2}
\operatorname{sen}^{2m-1}\theta\cos^{2n-1}\theta\,d\theta = \frac{1}{2}B(m, n)$,
$\;\forall m \gt 0$, $n \gt 0$

{{< details "Solución" >}}

**a)** Con $u = 1 - x$:

$$
B(m, n) = \int_0^1 x^{m-1}(1-x)^{n-1}\,dx = \int_0^1 (1-u)^{m-1}u^{n-1}\,du = B(n, m)
$$

**b)** Con $x = \operatorname{sen}^2\theta$, $1 - x = \cos^2\theta$ y $dx =
2\operatorname{sen}\theta\cos\theta\,d\theta$:

$$
B(m, n) = 2\int_0^{\pi/2} \operatorname{sen}^{2m-2}\theta\cos^{2n-2}\theta\,\operatorname{sen}\theta\cos\theta\,d\theta = 2\int_0^{\pi/2} \operatorname{sen}^{2m-1}\theta\cos^{2n-1}\theta\,d\theta
$$

{{< /details >}}

## Problema 8

Sabiendo que $B(m, n) = \frac{\Gamma(m)\,\Gamma(n)}{\Gamma(m+n)}$, $m \gt 0$, $n
\gt 0$, calcule las siguientes integrales:

**a)** $\int_0^1 x^3(1-x)^2\,dx$

**b)** $\int_0^1 x^4(1-x)^8\,dx$

**c)** $\int_0^1 \frac{dx}{\sqrt{1-x^4}}$

**d)** $\int_0^1 \left(1-\frac{1}{x}\right)^{1/3}dx$

**e)** $\int_0^1 \frac{dx}{\sqrt{1-\sqrt[4]{x}}}$

**f)** $\int_0^a \frac{dx}{\sqrt{a^4-x^4}}$

**g)** $\int_0^{\pi/2} \operatorname{sen}^8 x\,dx$

**h)** $\int_0^{2\pi} \cos^7 x\,dx$

**i)** $\int_0^{\pi/2} \operatorname{sen}^5 x\cos^6 x\,dx$

**j)** $\int_0^{\pi/2} \operatorname{sen}^6 x\cos^6 x\,dx$

{{< details "Solución" >}}

**a)** $B(4, 3) = \frac{3!\,2!}{6!} = \frac{1}{60}$

**b)** $B(5, 9) = \frac{4!\,8!}{13!} = \frac{1}{6435}$

**c)** Con $u = x^4$:

$$
\frac{1}{4}B\left(\frac{1}{4}, \frac{1}{2}\right) = \frac{\sqrt{\pi}\,\Gamma(1/4)}{4\,\Gamma(3/4)} \approx 1{,}311
$$

**d)** Para $0 \lt x \lt 1$ la base es negativa y la raíz cúbica también: el
integrando es $-x^{-1/3}(1-x)^{1/3}$. Entonces la integral es

$$
I = -B\left(\frac{2}{3}, \frac{4}{3}\right) = -\frac{1}{3}\,\Gamma\left(\frac{1}{3}\right)\Gamma\left(\frac{2}{3}\right) = -\frac{2\pi}{3\sqrt{3}} \approx -1{,}209
$$

Se usó $\Gamma(z)\,\Gamma(1-z) = \frac{\pi}{\operatorname{sen} \pi z}$.

**e)** Con $x = u^4$:

$$
4\int_0^1 u^3(1-u)^{-1/2}\,du = 4B\left(4, \frac{1}{2}\right) = \frac{128}{35}
$$

**f)** Con $x = au$, $a \gt 0$, es $\frac{1}{a}$ por la integral de la parte c:

$$
\frac{\sqrt{\pi}\,\Gamma(1/4)}{4a\,\Gamma(3/4)} \approx \frac{1{,}311}{a}
$$

Las partes g, i y j usan el [problema 7](#problema-7) b.

**g)** $\frac{1}{2}B\left(\frac{9}{2}, \frac{1}{2}\right) = \frac{35\pi}{256}$

**h)** Es cero. Como $\cos(\pi - x) = -\cos x$, la parte de 0 a $\pi$ se anula,
y lo mismo pasa de $\pi$ a $2\pi$.

**i)** $\frac{1}{2}B\left(3, \frac{7}{2}\right) = \frac{8}{693}$

**j)** $\frac{1}{2}B\left(\frac{7}{2}, \frac{7}{2}\right) = \frac{5\pi}{2048}$

{{< /details >}}

## Problema 9

Demuestre los siguientes enunciados:

**a)** $B(m, 1) = \frac{1}{m}$, $\;m \gt 0$

**b)** $B(m+1, n) + B(m, n+1) = B(m, n)$, $\;m \gt 0$, $n \gt 0$

**c)** $B(m+1, n) = \frac{m}{m+n}B(m, n)$, $\;m \gt 0$, $n \gt 0$

**d)** $B(m, m) = 2^{1-2m}B\left(m, \frac{1}{2}\right)$, $\;m \gt 0$

{{< details "Solución" >}}

**a)** $B(m, 1) = \int_0^1 x^{m-1}\,dx = \frac{1}{m}$

**b)** Se suman los integrandos:

$$
x^m(1-x)^{n-1} + x^{m-1}(1-x)^n = x^{m-1}(1-x)^{n-1}\left[x + (1-x)\right] = x^{m-1}(1-x)^{n-1}
$$

**c)** Con la función gamma y $\Gamma(x+1) = x\Gamma(x)$:

$$
B(m+1, n) = \frac{\Gamma(m+1)\,\Gamma(n)}{\Gamma(m+n+1)} = \frac{m\,\Gamma(m)\,\Gamma(n)}{(m+n)\,\Gamma(m+n)} = \frac{m}{m+n}B(m, n)
$$

**d)** Por el [problema 7](#problema-7) b y
$\operatorname{sen}\theta\cos\theta = \frac{1}{2}\operatorname{sen} 2\theta$:

$$
B(m, m) = 2\int_0^{\pi/2} (\operatorname{sen}\theta\cos\theta)^{2m-1}\,d\theta = 2 \cdot 2^{1-2m}\int_0^{\pi/2} \operatorname{sen}^{2m-1} 2\theta\,d\theta
$$

Con $\varphi = 2\theta$ y la simetría del seno respecto a $\frac{\pi}{2}$:

$$
B(m, m) = 2^{1-2m}\int_0^{\pi} \operatorname{sen}^{2m-1}\varphi\,d\varphi = 2^{1-2m} \cdot 2\int_0^{\pi/2} \operatorname{sen}^{2m-1}\varphi\,d\varphi = 2^{1-2m}B\left(m, \frac{1}{2}\right)
$$

{{< /details >}}

## Problema 10

Demuestre:

$$
\int_0^1 \frac{dx}{\sqrt{1-x^n}} = \frac{1}{n} \cdot \frac{\sqrt{\pi}\,\Gamma\left(\frac{1}{n}\right)}{\Gamma\left(\frac{1}{n}+\frac{1}{2}\right)}, \quad n \gt 0
$$

{{< details "Solución" >}}

Con $u = x^n$, $dx = \frac{1}{n}u^{\frac{1}{n}-1}\,du$:

$$
\int_0^1 \frac{dx}{\sqrt{1-x^n}} = \frac{1}{n}\int_0^1 u^{\frac{1}{n}-1}(1-u)^{-1/2}\,du = \frac{1}{n}B\left(\frac{1}{n}, \frac{1}{2}\right)
$$

Se escribe beta con gamma y se usa $\Gamma\left(\frac{1}{2}\right) =
\sqrt{\pi}$.

{{< /details >}}

## Problema 11

Demuestre:

$$
\int_0^1 x^{m-1}(1-x^r)^{n-1}\,dx = \frac{1}{r}B\left(\frac{m}{r}, n\right), \quad m \gt 0,\; n \gt 0,\; r \gt 0
$$

{{< details "Solución" >}}

Con $u = x^r$, $x = u^{1/r}$ y $dx = \frac{1}{r}u^{\frac{1}{r}-1}\,du$:

$$
\int_0^1 x^{m-1}(1-x^r)^{n-1}\,dx = \frac{1}{r}\int_0^1 u^{\frac{m-1}{r}+\frac{1}{r}-1}(1-u)^{n-1}\,du = \frac{1}{r}\int_0^1 u^{\frac{m}{r}-1}(1-u)^{n-1}\,du
$$

La última integral es $B\left(\frac{m}{r}, n\right)$.

{{< /details >}}

## Problema 12

Demuestre:

$$
\int_a^b (x-a)^m(b-x)^n\,dx = (b-a)^{m+n+1}B(m+1, n+1)
$$

con $m \gt -1$, $n \gt -1$ y $b \gt a$.

{{< details "Solución" >}}

Con $x = a + (b-a)u$, $x - a = (b-a)u$, $b - x = (b-a)(1-u)$ y $dx = (b-a)\,du$:

$$
\int_a^b (x-a)^m(b-x)^n\,dx = (b-a)^{m+n+1}\int_0^1 u^m(1-u)^n\,du = (b-a)^{m+n+1}B(m+1, n+1)
$$

{{< /details >}}

## Problema 13

Demuestre la fórmula de duplicación de Legendre:

$$
2^{2p-1}\,\Gamma(p)\,\Gamma\left(p+\frac{1}{2}\right) = \sqrt{\pi}\,\Gamma(2p), \quad p \gt 0
$$

{{< details "Solución" >}}

Por el [problema 9](#problema-9) d, $B(p, p) = 2^{1-2p}B\left(p,
\frac{1}{2}\right)$. Con la función gamma:

$$
\frac{\Gamma(p)\,\Gamma(p)}{\Gamma(2p)} = 2^{1-2p}\,\frac{\Gamma(p)\sqrt{\pi}}{\Gamma\left(p+\frac{1}{2}\right)}
$$

Se cancela $\Gamma(p)$, que es positivo, y se multiplica en cruz:

$$
2^{2p-1}\,\Gamma(p)\,\Gamma\left(p+\frac{1}{2}\right) = \sqrt{\pi}\,\Gamma(2p)
$$

{{< /details >}}
