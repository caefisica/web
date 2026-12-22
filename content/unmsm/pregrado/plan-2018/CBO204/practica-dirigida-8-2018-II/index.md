---
title: "Cálculo II: práctica dirigida 8, 2018-II"
layout: "exam"
exam: "Práctica dirigida 8"
semester: "2018-II"
original: "https://drive.google.com/file/d/1cEhdDS4jvTgO9ifiR_NesvA5kvBl7SBW/view"
date: 2026-12-22
draft: false
math: true
---

Temas: cambio de variable en la integral definida e integración por partes en
una integral definida.

## Problema 1

Calcular:

- a) $\int_{-1}^0 \frac{dx}{4x^2+8x+8}$
- b) $\int_1^2 \frac{dx}{x^2-4x-5}$
- c) $\int_0^{\sqrt{2}} \frac{dx}{\sqrt{2-x^2}}$
- d) $\int_0^{\pi/2} x^2\cos x\,dx$
- e) $\int_2^{\pi/2} x^2\operatorname{sen} x\,dx$
- f) $\int_0^1 (x^3-x)e^{-x}\,dx$
- g) $\int_0^1 \frac{\operatorname{arcsen} x}{\sqrt{1-x^2}}\,dx$
- h) $\int_2^3 \frac{x^2}{(1+x^3)^3}\,dx$

**Nota:** en la e) el límite inferior impreso es 2, que es mayor que
$\frac{\pi}{2}$. Es probable que sea 0. La solución da los dos resultados.

{{< details "Solución" >}}

- a) $4x^2+8x+8=4[(x+1)^2+1]$. El resultado es $\frac{\pi}{16}$.
- b) $\frac{1}{6}\ln|\frac{x-5}{x+1}|$ entre 1 y 2 da $-\frac{\ln 2}{6}$.
- c) $\operatorname{arcsen}\frac{x}{\sqrt{2}}$ entre 0 y $\sqrt{2}$ da
  $\frac{\pi}{2}$.
- d) $\frac{\pi^2}{4}-2$
- e) $\pi-4\operatorname{sen} 2+2\cos 2\approx -1{,}33$. Con límite inferior 0
  el resultado es $\pi-2$.
- f) $5-\frac{14}{e}\approx -0{,}150$
- g) Con $u=\operatorname{arcsen} x$ queda $\int_0^{\pi/2}
  u\,du=\frac{\pi^2}{8}$.
- h) Con $u=1+x^3$ queda
  $\frac{1}{6}(\frac{1}{9^2}-\frac{1}{28^2})=\frac{703}{381\,024}$.

En la c) y la g) el integrando no está acotado cerca del límite superior. Son
integrales impropias que convergen a esos valores.

Las primitivas por partes de la d), la e) y la f) son:

$$
\int x^2\cos x\,dx = x^2\operatorname{sen} x+2x\cos x-2\operatorname{sen} x+C
$$

$$
\int x^2\operatorname{sen} x\,dx = -x^2\cos x+2x\operatorname{sen} x+2\cos x+C
$$

$$
\int (x^3-x)e^{-x}\,dx = -e^{-x}(x^3+3x^2+5x+5)+C
$$

{{< /details >}}

## Problema 2

Calcular:

- a) $\int_0^{\pi/4} \frac{dx}{a^2\cos^2 x+b^2\operatorname{sen}^2 x}$
- b) $\int_0^{\pi/4} \frac{dx}{a^2\cos^2 x-b^2\operatorname{sen}^2 x}$
- c) $\int_0^{\pi/2} \frac{\cos x}{6-5\operatorname{sen} x+\operatorname{sen}^2
  x}\,dx$
- d) $\int_0^{\pi^2/4} \operatorname{sen}\sqrt{x}\,dx$
- e) $\int_0^{\pi^2/4} \cos\sqrt{x}\,dx$
- f) $\int_0^{\pi/2} \frac{dx}{5\operatorname{sen} x+12\cos x}$
- g) $\int_0^{\pi} \frac{x\operatorname{sen} x}{1+\cos^2 x}\,dx$
- h) $\int_0^1 x^2\arctan x\,dx$
- i) $\int_{-\pi/2}^{-\pi/4} \frac{\cos^3 x}{\sqrt[3]{\operatorname{sen}
  x}}\,dx$
- j) $\int_0^1 \frac{\ln(x+1)}{x^2+1}\,dx$
- k) $\int_1^3 \frac{dx}{\sqrt{x}(1+x)}$
- l) $\int_{-3}^1 x\sqrt{1-x}\,dx$
- m) $\int_{-3}^0 \sqrt{9-x^2}\,dx$
- n) $\int_0^{3/5} \sqrt{\frac{1+x}{1-x}}\,dx$
- o) $\int_1^2 \frac{\sqrt{4-x^2}}{x^4}\,dx$

{{< details "Solución" >}}

- a) Con $t=\tan x$: $\frac{1}{ab}\arctan\frac{b}{a}$, para $a$ y $b$ distintos
  de cero.
- b) Con $t=\tan x$: $\frac{1}{2ab}\ln\frac{a+b}{a-b}$, para $0 \lt b \lt a$.
- c) Con $u=\operatorname{sen} x$: $\ln\frac{4}{3}$
- d) Con $x=t^2$: $2\int_0^{\pi/2} t\operatorname{sen} t\,dt=2$
- e) Con $x=t^2$: $2\int_0^{\pi/2} t\cos t\,dt=\pi-2$
- f) $\frac{1}{13}\ln\frac{15}{2}$
- g) $\frac{\pi^2}{4}$
- h) Por partes: $\frac{\pi}{12}-\frac{1}{6}+\frac{\ln 2}{6}$
- i) Con $u=\operatorname{sen} x$: $\frac{21}{16\sqrt[3]{2}}-\frac{9}{8}\approx
  -0{,}0833$
- j) $\frac{\pi}{8}\ln 2$
- k) Con $x=t^2$: $2(\arctan\sqrt{3}-\arctan 1)=\frac{\pi}{6}$
- l) Con $u=1-x$: $\int_0^4 (1-u)\sqrt{u}\,du=-\frac{112}{15}$
- m) Es la cuarta parte del área de un círculo de radio 3: $\frac{9\pi}{4}$
- n) $\operatorname{arcsen}\frac{3}{5}+\frac{1}{5}\approx 0{,}844$
- o) $\frac{\sqrt{3}}{4}$

**Integral f.** Se escribe $5\operatorname{sen} x+12\cos x=13\cos(x-\varphi)$,
con $\tan\varphi=\frac{5}{12}$, y se integra la secante:

$$
\frac{1}{13}\ln|\sec(x-\varphi)+\tan(x-\varphi)|\Big|_0^{\pi/2}=\frac{1}{13}\left(\ln 5-\ln\frac{2}{3}\right)=\frac{1}{13}\ln\frac{15}{2}
$$

**Integral g.** Sea $I$ su valor. El cambio $x\to\pi-x$ da la misma integral con
$\pi-x$ en lugar de $x$. Al sumar las dos:

$$
2I=\pi\int_0^{\pi}\frac{\operatorname{sen} x}{1+\cos^2 x}\,dx=\pi\cdot\frac{\pi}{2}
$$

**Integral j.** Con $x=\tan\theta$ queda
$I=\int_0^{\pi/4}\ln(1+\tan\theta)\,d\theta$. El cambio
$\theta\to\frac{\pi}{4}-\theta$ da:

$$
I=\int_0^{\pi/4}\ln\frac{2}{1+\tan\theta}\,d\theta=\frac{\pi}{4}\ln 2-I
$$

**Integral n.** Se multiplican el numerador y el denominador por $\sqrt{1+x}$:

$$
\int_0^{3/5}\frac{1+x}{\sqrt{1-x^2}}\,dx=\left[\operatorname{arcsen} x-\sqrt{1-x^2}\right]_0^{3/5}
$$

**Integral o.** Con $x=2\operatorname{sen}\theta$ se llega a la primitiva:

$$
\int\frac{\sqrt{4-x^2}}{x^4}\,dx=-\frac{(4-x^2)^{3/2}}{12x^3}+C
$$

{{< /details >}}

## Problema 3

Calcular:

- a) $\int_{-1}^1 \frac{2x^7+3x^6-10x^5-48x^2+x+1}{x^2+4}\,dx$
- b) $\int_{-2}^0 \frac{x^3}{(x^2+2x+2)^2}\,dx$
- c) $\int_{-1}^1 \sqrt{\frac{1-x}{3+x}}\,dx$

{{< details "Solución" >}}

**Parte a.** El denominador es par y el intervalo es simétrico. Los términos
impares del numerador, $2x^7-10x^5+x$, aportan cero. En el resto:

$$
3x^6-48x^2+1=3x^2(x^2-4)(x^2+4)+1
$$

$$
\int_{-1}^1\left(3x^4-12x^2+\frac{1}{x^2+4}\right)dx=\arctan\frac{1}{2}-\frac{34}{5}
$$

**Parte b.** Con $u=x+1$ el denominador es $(u^2+1)^2$ y el intervalo es
$[-1,1]$. Del numerador $(u-1)^3$ solo queda la parte par:

$$
-2\int_0^1\frac{3u^2+1}{(u^2+1)^2}\,du=-2\int_0^1\left(\frac{3}{u^2+1}-\frac{2}{(u^2+1)^2}\right)du
$$

Como $\int_0^1\frac{du}{(u^2+1)^2}=\frac{\pi}{8}+\frac{1}{4}$, el resultado es:

$$
-2\left(\frac{3\pi}{4}-\frac{\pi}{4}-\frac{1}{2}\right)=1-\pi
$$

**Parte c.** Se multiplican el numerador y el denominador por $\sqrt{1-x}$, y se
toma $u=x+1$:

$$
\int_{-1}^1\frac{1-x}{\sqrt{4-(x+1)^2}}\,dx=\int_0^2\frac{2-u}{\sqrt{4-u^2}}\,du=\pi-2
$$

{{< /details >}}

## Problema 4

Resuelva:

- a) Pruebe que $\int_a^b f(x)\,dx=\int_a^b f(a+b-x)\,dx$.
- b) Demostrar $\int_a^b f(x)\,dx=(b-a)\int_0^1 f(a+(b-a)x)\,dx$; donde
  $x\in[a,b]$; $a$, $b$ son constantes.
- c) Sea $f:\mathbb{R}\to\mathbb{R}$ continua y tal que $f(x^3+3x)=x^2-3x$.
  Calcular $\int_0^4 f(x)\,dx$.
- d) Demostrar que $\int_0^{\pi} xf(\operatorname{sen}
  x)\,dx=\frac{\pi}{2}\int_0^{\pi} f(\operatorname{sen} x)\,dx$.

{{< details "Solución" >}}

**Parte a.** Con $u=a+b-x$ se tiene $du=-dx$, y los límites $a$ y $b$ pasan a
ser $b$ y $a$:

$$
\int_a^b f(a+b-x)\,dx=-\int_b^a f(u)\,du=\int_a^b f(u)\,du
$$

**Parte b.** Con $u=a+(b-a)x$ se tiene $du=(b-a)\,dx$. Cuando $x$ va de 0 a 1,
$u$ va de $a$ a $b$:

$$
(b-a)\int_0^1 f(a+(b-a)x)\,dx=\int_a^b f(u)\,du
$$

**Parte c.** Se cambia $x=t^3+3t$, que es creciente. Los límites 0 y 4
corresponden a $t=0$ y $t=1$:

$$
\int_0^4 f(x)\,dx=\int_0^1 (t^2-3t)(3t^2+3)\,dt=3\int_0^1 (t^4-3t^3+t^2-3t)\,dt
$$

$$
=3\left(\frac{1}{5}-\frac{3}{4}+\frac{1}{3}-\frac{3}{2}\right)=-\frac{103}{20}
$$

**Parte d.** Sea $I$ la integral de la izquierda. Por la parte a), y como
$\operatorname{sen}(\pi-x)=\operatorname{sen} x$:

$$
I=\int_0^{\pi}(\pi-x)f(\operatorname{sen} x)\,dx=\pi\int_0^{\pi} f(\operatorname{sen} x)\,dx-I
$$

Al despejar $I$ se obtiene la igualdad.

{{< /details >}}
