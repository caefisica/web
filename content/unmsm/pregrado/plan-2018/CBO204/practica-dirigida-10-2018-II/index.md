---
title: "Cálculo II: práctica dirigida 10, 2018-II"
layout: "exam"
exam: "Práctica dirigida 10"
semester: "2018-II"
original: "https://drive.google.com/file/d/1O7FXUCxXyAjP3SjbqDM5VBTZyKidWgS6/view"
date: 2026-12-22
draft: false
math: true
---

Tema: longitud de arco y áreas de superficies de revolución.

## Problema 1

Encuentre la longitud de arco de la curva $y = 2x$ de $(1, 2)$ a $(2, 4)$
usando:

**a)** La fórmula $\displaystyle L = \int_a^b \sqrt{1 + [f'(x)]^2}\,dx$.

**b)** La fórmula $\displaystyle L = \int_c^d \sqrt{1 + [f'(y)]^2}\,dy$.

{{< details "Solución" >}}

**a)** $L = \int_1^2 \sqrt{1+4}\,dx = \sqrt{5}$.

**b)** Con $x = \frac{y}{2}$, $L = \int_2^4 \sqrt{1+\frac{1}{4}}\,dy = 2 \cdot
\frac{\sqrt{5}}{2} = \sqrt{5}$.

{{< /details >}}

## Problema 2

Encuentre la longitud de arco de la curva $3x + 2y + 6 = 0$ determinada por los
puntos cuyas abscisas son $-7$ y $-3$ mediante:

**a)** La fórmula $\displaystyle L = \int_a^b \sqrt{1 + [f'(x)]^2}\,dx$.

**b)** La fórmula $\displaystyle L = \int_c^d \sqrt{1 + [f'(y)]^2}\,dy$.

{{< details "Solución" >}}

**a)** La pendiente es $-\frac{3}{2}$:

$$
L = \int_{-7}^{-3} \sqrt{1+\frac{9}{4}}\,dx = 4 \cdot \frac{\sqrt{13}}{2} = 2\sqrt{13}
$$

**b)** Las ordenadas son $y(-7) = \frac{15}{2}$ y $y(-3) = \frac{3}{2}$. Con
$x = -\frac{2y}{3} - 2$,

$$
L = \int_{3/2}^{15/2} \sqrt{1+\frac{4}{9}}\,dy = 6 \cdot \frac{\sqrt{13}}{3} = 2\sqrt{13}
$$

{{< /details >}}

## Problema 3

Halle la longitud de arco de las siguientes curvas sobre el intervalo dado.

1. $y = x^2$, $\;x \in [0, 1]$
2. $y = 2x^2 - 3x^2$, $\;x \in [0, 2]$
3. $x = 4y - y^2$, $\;y \in [0, 1]$
4. $y = x^2$, $\;x \in [0, 1]$
5. $y = x^{3/2}$, $\;x \in [1, 2]$
6. $x = y^{4/3}$, $\;y \in [-1, 1]$
7. $y = 3x^{3/2} - 1$, $\;x \in [0, 1]$
8. $xy = 1$, $\;x \in [1, 2]$
9. $24xy = y^4 + 48$, $\;x \in [2, 4]$

**Nota:** la 4 repite la 1. En la 2, tal como está impresa, $y = -x^2$. En la 9
el intervalo debe ser de $y$: para cada $x \in [2, 4]$ la curva tiene dos
valores positivos de $y$. La respuesta usa $y \in [2, 4]$.

{{< details "Solución" >}}

1. $\frac{\sqrt{5}}{2} + \frac{1}{4}\ln(2+\sqrt{5}) \approx 1{,}479$
2. $\sqrt{17} + \frac{1}{4}\ln(4+\sqrt{17}) \approx 4{,}647$
3. $\sqrt{17} - \frac{\sqrt{5}}{2} +
   \frac{1}{4}\ln\frac{4+\sqrt{17}}{2+\sqrt{5}} \approx 3{,}168$
4. Igual que la 1.
5. $\frac{22\sqrt{22} - 13\sqrt{13}}{27} \approx 2{,}086$
6. $\frac{205}{64} - \frac{81\ln 3}{256} \approx 2{,}856$
7. $\frac{85\sqrt{85} - 8}{243} \approx 3{,}192$
8. $\int_1^2 \sqrt{1+x^{-4}}\,dx \approx 1{,}132$
9. $\frac{17}{6}$

Las tres primeras se reducen a

$$
\int \sqrt{1+u^2}\,du = \frac{1}{2}\left[u\sqrt{1+u^2} + \ln\left(u+\sqrt{1+u^2}\right)\right] + C
$$

En la 6 se usa la simetría y el cambio $y = t^3$. La integral de la 8 no tiene
primitiva elemental, así que se calcula numéricamente. En la 9, $x =
\frac{y^3}{24} + \frac{2}{y}$ y el radicando es un cuadrado perfecto:

$$
L = \int_2^4 \left(\frac{y^2}{8} + \frac{2}{y^2}\right)dy = \left[\frac{y^3}{24} - \frac{2}{y}\right]_2^4 = \frac{17}{6}
$$

{{< /details >}}

## Problema 4

En los ejercicios, determine la longitud de los arcos suaves dados.

1. $y = \frac{x^3}{3} + \frac{1}{4x}$, $\;0 \le x \le 1$
2. $y = \frac{e^x + e^{-x}}{2}$, $\;0 \le x \le b$, $\;b$ constante
3. $y = \frac{1}{6}x^3 + \frac{1}{2x}$, $\;1 \le x \le 3$
4. $y = \frac{x^4}{16} + \frac{1}{2x^2}$, $\;2 \le x \le 3$
5. $x = \frac{1}{8}y^4 + \frac{1}{4y^2}$, $\;1 \le x \le 4$
6. $y = \frac{2}{3}(x^2+1)^{3/2}$, $\;0 \le x \le 2$
7. $y = \frac{2}{3}(y-1)^{3/2}$, $\;1 \le y \le 5$

**Nota:** en la 5 el intervalo debe ser $1 \le y \le 4$, y en la 7 la curva debe
ser $x = \frac{2}{3}(y-1)^{3/2}$. Las respuestas usan esas correcciones.

{{< details "Solución" >}}

1. La longitud es infinita: la curva no está acotada cerca de $x = 0$.
2. $\operatorname{senh} b$
3. $\frac{14}{3}$
4. $\frac{595}{144}$
5. $\frac{2055}{64}$
6. $\frac{22}{3}$
7. $\frac{2}{3}(5\sqrt{5} - 1)$

De la 1 a la 6, el radicando $1 + (y')^2$ es un cuadrado perfecto. Por ejemplo,
en la 3, $y' = \frac{x^2}{2} - \frac{1}{2x^2}$ y

$$
L = \int_1^3 \left(\frac{x^2}{2} + \frac{1}{2x^2}\right)dx = \left[\frac{x^3}{6} - \frac{1}{2x}\right]_1^3 = \frac{14}{3}
$$

En la 1, si el intervalo fuera $[a, 1]$ con $a \gt 0$, la longitud sería
$\frac{1-a^3}{3} + \frac{1}{4a} - \frac{1}{4}$. Crece sin límite cuando $a \to
0$.

{{< /details >}}

## Problema 5

Calcule la longitud del arco de la curva dada por:

1. $x(t) = 4 - \cos t$, $\;y(t) = t - \operatorname{sen} t$, $\;t \in [0, 1]$
2. $x(t) = t - 1$, $\;y(t) = \frac{1}{2}t^2$, $\;t \in [0, 1]$
3. $x(t) = e^t\operatorname{sen} t$, $\;y(t) = e^t\cos t$, $\;t \in [0, \pi]$
4. $x(t) = a(\cos t + t\operatorname{sen} t)$, $\;y(t) = a(\operatorname{sen}
   t - t\cos t)$, $\;t \in [0, \alpha]$
5. $x(t) = 1 + \arctan t$, $\;y(t) = 1 - \ln\sqrt{1+t^2}$, $\;t \in [0, 1]$

{{< details "Solución" >}}

Se usa $L = \int \sqrt{x'(t)^2 + y'(t)^2}\,dt$. La raíz se simplifica en cada
caso:

1. $\int_0^1 2\operatorname{sen}\frac{t}{2}\,dt = 4\left(1 -
   \cos\frac{1}{2}\right) \approx 0{,}490$
2. $\int_0^1 \sqrt{1+t^2}\,dt = \frac{1}{2}\left(\sqrt{2} +
   \ln(1+\sqrt{2})\right)$
3. $\int_0^\pi \sqrt{2}\,e^t\,dt = \sqrt{2}\,(e^\pi - 1)$
4. $\int_0^\alpha at\,dt = \frac{a\alpha^2}{2}$, con $a \gt 0$
5. $\int_0^1 \frac{dt}{\sqrt{1+t^2}} = \ln(1+\sqrt{2})$

{{< /details >}}

## Problema 6

Calcule la longitud del arco de la curva dada por $x = \int_1^r \frac{\cos
u}{u}\,du$, $\;y = \int_1^r \frac{\operatorname{sen} t}{t}\,dt$, desde el origen
de coordenadas hasta el punto más próximo donde la tangente es vertical.

{{< details "Solución" >}}

El origen corresponde a $r = 1$. Por el teorema fundamental,

$$
\frac{dx}{dr} = \frac{\cos r}{r}, \qquad \frac{dy}{dr} = \frac{\operatorname{sen} r}{r}
$$

La tangente es vertical cuando $\cos r = 0$ y $\operatorname{sen} r \ne 0$. El
primer valor es $r = \frac{\pi}{2}$. Entonces

$$
L = \int_1^{\pi/2} \sqrt{\frac{\cos^2 r + \operatorname{sen}^2 r}{r^2}}\,dr = \int_1^{\pi/2} \frac{dr}{r} = \ln\frac{\pi}{2}
$$

{{< /details >}}

## Problema 7

Demuestre que la longitud del arco de la curva dada por

$$
x(u) = (u^2-2)\operatorname{sen} u + 2u\cos u, \qquad y(u) = (2-u^2)\cos u + 2u\operatorname{sen} u
$$

desde $u = 0$ hasta $u = \pi$ es igual a $\frac{1}{3}\pi^3$.

{{< details "Solución" >}}

Al derivar se cancelan casi todos los términos:

$$
x'(u) = u^2\cos u, \qquad y'(u) = u^2\operatorname{sen} u
$$

Entonces $\sqrt{x'^2 + y'^2} = u^2$, y

$$
L = \int_0^\pi u^2\,du = \frac{\pi^3}{3}
$$

{{< /details >}}

## Problema 8

Halle la longitud de arco que une los puntos $(-1, 2)$ y $(8, 8)$ de la curva
$y^2 = x^3$.

**Nota:** esos puntos no están en la curva $y^2 = x^3$. Sí están en $y^3 =
8x^2$, y la solución usa esa curva.

{{< details "Solución" >}}

Se despeja $x$ en cada rama: $|x| = \left(\frac{y}{2}\right)^{3/2}$. Entonces

$$
1 + \left(\frac{dx}{dy}\right)^2 = 1 + \frac{9y}{32}
$$

El arco baja de $(-1, 2)$ al origen y sube hasta $(8, 8)$:

$$
L = \int_0^2 \sqrt{1+\frac{9y}{32}}\,dy + \int_0^8 \sqrt{1+\frac{9y}{32}}\,dy
$$

Como $\int_0^c \sqrt{1+\frac{9y}{32}}\,dy =
\frac{64}{27}\left[\left(1+\frac{9c}{32}\right)^{3/2} - 1\right]$, se obtiene

$$
L = \frac{104\sqrt{13} - 3}{27} \approx 13{,}78
$$

{{< /details >}}

## Problema 9

Use integración para calcular la longitud de una circunferencia de radio $a$.

{{< details "Solución" >}}

Con $x = a\cos t$, $y = a\operatorname{sen} t$ y $t \in [0, 2\pi]$,

$$
L = \int_0^{2\pi} \sqrt{a^2\operatorname{sen}^2 t + a^2\cos^2 t}\,dt = \int_0^{2\pi} a\,dt = 2\pi a
$$

{{< /details >}}

## Problema 10

Dos puntos $A$ y $B$ de un círculo unitario de centro $O$ determinan el sector
circular $AOB$. Pruebe que la longitud de arco de $AB$ es igual a dos veces el
área del sector.

{{< details "Solución" >}}

Sea $\theta$ el ángulo del sector. Con $x = \cos t$, $y = \operatorname{sen} t$,
la longitud del arco es

$$
L = \int_0^\theta \sqrt{\operatorname{sen}^2 t + \cos^2 t}\,dt = \theta
$$

El área en polares, con $r = 1$, es

$$
A = \frac{1}{2}\int_0^\theta r^2\,dt = \frac{\theta}{2}
$$

Entonces $L = 2A$.

{{< /details >}}

## Problema 11

Considere la curva $y = x^{2/3}$.

**a)** Trace la parte de la curva situada entre $x = -1$ y $x = 8$.

**b)** Explique por qué la fórmula a) del problema 1 no puede usarse para
encontrar la longitud de arco de la curva trazada en a).

**c)** Encuentre la longitud de la curva trazada en a).

{{< details "Solución" >}}

**a)** La curva tiene un pico en el origen, con tangente vertical.

{{< svg src="curva.typ" alt="Curva y igual a x elevado a dos tercios entre x igual a menos 1 y x igual a 8. Baja de (-1, 1) al origen, donde tiene un pico, y sube hasta (8, 4)." >}}

**b)** La fórmula pide que $f'$ sea continua en todo el intervalo. Aquí $f'(x) =
\frac{2}{3}x^{-1/3}$ no existe en $x = 0$.

**c)** Se integra en $y$ y se separan las dos ramas, $x = -y^{3/2}$ con $0 \le y
\le 1$ y $x = y^{3/2}$ con $0 \le y \le 4$:

$$
L = \int_0^1 \sqrt{1+\frac{9y}{4}}\,dy + \int_0^4 \sqrt{1+\frac{9y}{4}}\,dy
$$

$$
L = \frac{13\sqrt{13} + 80\sqrt{10} - 16}{27} \approx 10{,}51
$$

{{< /details >}}

## Problema 12

Calcule la longitud de arco de $f(x) = \int_0^x \sqrt{\cos u}\,du$ desde el
punto $x = 1$ hasta $x = 9$.

**Nota:** $f$ solo está definida mientras $\cos u \ge 0$, es decir, hasta $x =
\frac{\pi}{2}$. El intervalo de 1 a 9 no es posible. La solución da la longitud
entre dos puntos cualesquiera de $\left[0, \frac{\pi}{2}\right]$.

{{< details "Solución" >}}

Por el teorema fundamental, $f'(x) = \sqrt{\cos x}$. Entonces

$$
\sqrt{1+f'(x)^2} = \sqrt{1+\cos x} = \sqrt{2}\cos\frac{x}{2}
$$

Para $0 \le x_1 \lt x_2 \le \frac{\pi}{2}$,

$$
L = 2\sqrt{2}\left(\operatorname{sen}\frac{x_2}{2} - \operatorname{sen}\frac{x_1}{2}\right)
$$

En todo el intervalo $\left[0, \frac{\pi}{2}\right]$ la longitud es 2.

{{< /details >}}

## Problema 13

Calcule la longitud de arco de la curva $y =
\ln\left(\frac{e^x-1}{e^x+1}\right)$ desde el punto $x = 1$ hasta $x = 4$.

{{< details "Solución" >}}

La derivada es

$$
y' = \frac{e^x}{e^x-1} - \frac{e^x}{e^x+1} = \frac{2e^x}{e^{2x}-1} = \frac{1}{\operatorname{senh} x}
$$

Entonces $\sqrt{1+y'^2} = \frac{\cosh x}{\operatorname{senh} x}$, y

$$
L = \int_1^4 \frac{\cosh x}{\operatorname{senh} x}\,dx = \ln\frac{\operatorname{senh} 4}{\operatorname{senh} 1} \approx 3{,}145
$$

{{< /details >}}

## Problema 14

Determine el perímetro de la hipocicloide de cuatro cúspides $x^{2/3} +
y^{2/3} = 1$.

{{< svg src="hipocicloide.typ" alt="Hipocicloide de cuatro cúspides, con forma de estrella y puntas en (1, 0), (0, 1), (-1, 0) y (0, -1)." >}}

{{< details "Solución" >}}

Con $x = \cos^3 t$ y $y = \operatorname{sen}^3 t$, en el primer cuadrante

$$
\sqrt{x'^2+y'^2} = 3\operatorname{sen} t\cos t
$$

Por simetría,

$$
L = 4\int_0^{\pi/2} 3\operatorname{sen} t\cos t\,dt = 4 \cdot \frac{3}{2} = 6
$$

{{< /details >}}

## Problema 15

Calcule la longitud de la parábola semicúbica $2y^3 = x^2$ comprendida dentro de
la circunferencia $x^2 + y^2 = 20$.

{{< details "Solución" >}}

Las curvas se cortan donde $2y^3 + y^2 = 20$, es decir, en $y = 2$, $x = \pm 4$.
En cada rama $|x| = \sqrt{2}\,y^{3/2}$, y

$$
1 + \left(\frac{dx}{dy}\right)^2 = 1 + \frac{9y}{2}
$$

Las dos ramas miden lo mismo:

$$
L = 2\int_0^2 \sqrt{1+\frac{9y}{2}}\,dy = \frac{8}{27}\left(10\sqrt{10} - 1\right) \approx 9{,}07
$$

{{< /details >}}

## Problema 16

Calcule el perímetro de la región limitada por las curvas:

$$
\begin{cases} C_1: 2x - y = 0 \\ C_2: x^2 - y = 0 \\ C_3: 2y - x^2 = 0 \end{cases}
$$

{{< details "Solución" >}}

La recta corta a $y = x^2$ en $(2, 4)$ y a $y = \frac{x^2}{2}$ en $(4, 8)$. Las
dos parábolas se tocan en el origen.

{{< svg src="region.typ" alt="Región entre las parábolas y igual a x al cuadrado e y igual a x al cuadrado entre 2, cerrada arriba por la recta y igual a 2x entre los puntos (2, 4) y (4, 8)." >}}

El borde tiene tres partes:

- Sobre $C_2$, de $(0, 0)$ a $(2, 4)$: $\int_0^2 \sqrt{1+4x^2}\,dx = \sqrt{17} +
  \frac{1}{4}\ln(4+\sqrt{17})$
- Sobre $C_1$, de $(2, 4)$ a $(4, 8)$: $2\sqrt{5}$
- Sobre $C_3$, de $(0, 0)$ a $(4, 8)$: $\int_0^4 \sqrt{1+x^2}\,dx = 2\sqrt{17} +
  \frac{1}{2}\ln(4+\sqrt{17})$

El perímetro es

$$
3\sqrt{17} + 2\sqrt{5} + \frac{3}{4}\ln(4+\sqrt{17}) \approx 18{,}41
$$

{{< /details >}}

## Problema 17

Halle el área de la superficie generada al girar la curva dada alrededor del eje
$x$.

1. $y = \sqrt{4-x^2}$, $\;-1 \le x \le 1$
2. $y = \operatorname{sen} x$, $\;-\pi \le x \le \pi$
3. $y = e^x$, $\;0 \le x \le 2$
4. $y = \frac{2}{3}x^{3/2}$, $\;0 \le x \le 8$
5. $y = \frac{1}{3}x^3 + \frac{1}{4x}$, $\;1 \le x \le 4$
6. $y = \frac{1}{4}x^2 - \frac{1}{3}\ln x$, $\;1 \le x \le \sqrt{5}$
7. $y = \cosh x$, $\;0 \le x \le 1$
8. $2y = 3x^{2/3}$, $\;1 \le x \le \sqrt{3}$
9. $x = \frac{1}{2}y^4 + \frac{1}{16y^2}$, $\;1 \le x \le 3$
10. $x = \frac{1}{7}(y^2+2)^{3/2}$, $\;-\pi \le x \le \pi$
11. $x = 2\ln y$, $\;1 \le x \le 2$

**Nota:** hay tres erratas probables. En la 6, el coeficiente del logaritmo debe
ser $\frac{1}{2}$. En la 9, el intervalo debe ser $1 \le y \le 3$. En la 10, el
factor debe ser $\frac{1}{3}$, y el intervalo no puede ser correcto porque $x$
nunca es negativo.

{{< details "Solución" >}}

Se usa $S = 2\pi\int |y|\,ds$. Para abreviar, sea

$$
G(u) = u\sqrt{1+u^2} + \ln\left(u+\sqrt{1+u^2}\right)
$$

que cumple $\int \sqrt{1+u^2}\,du = \frac{1}{2}G(u) + C$.

1. $8\pi$
2. $4\pi\left(\sqrt{2} + \ln(1+\sqrt{2})\right) \approx 28{,}85$
3. $\pi\left(G(e^2) - G(1)\right) \approx 174{,}4$
4. $175\sqrt{2}\,\pi + \frac{\pi}{6}\ln(3+2\sqrt{2}) \approx 778{,}4$
5. $\frac{117\,775\,\pi}{256} \approx 1445$
6. $\pi\left(\frac{5}{2} - \frac{5\ln 5}{8} - \frac{(\ln 5)^2}{16}\right)
   \approx 4{,}185$, con el coeficiente $\frac{1}{2}$. Con el dato impreso sale
   $5{,}082$, por integración numérica.
7. $\pi\left(1 + \frac{\operatorname{senh} 2}{2}\right) \approx 8{,}839$
8. $\frac{3\pi}{5}\left[(1+\sqrt[3]{3})^{3/2}(3\sqrt[3]{3}-2) - 2\sqrt{2}\right]
   \approx 11{,}41$
9. $\frac{5813\,\pi}{30} \approx 608{,}7$
10. No se da un número, porque no se conoce el intervalo. Con el factor
    $\frac{1}{3}$ y $0 \le y \le c$, el área es $\pi\left(\frac{c^4}{2} +
    c^2\right)$.
11. $4\pi\left(G\left(\frac{e}{2}\right) -
    G\left(\frac{\sqrt{e}}{2}\right)\right) \approx 19{,}95$

La 5 es un ejemplo de radicando que es cuadrado perfecto:

$$
S = 2\pi\int_1^4 \left(\frac{x^3}{3}+\frac{1}{4x}\right)\left(x^2+\frac{1}{4x^2}\right)dx
$$

La 6, la 9 y la 10 se resuelven igual. En la 2 se cambia $u = \cos x$; en la 3,
$u = e^x$; en la 8, $s = x^{2/3} + 1$; y en la 11, $u = \frac{1}{2}e^{x/2}$.

{{< /details >}}

## Problema 18

Halle el área de la superficie generada al girar la curva dada alrededor del eje
$y$.

1. $x = 9y + 1$, $\;0 \le y \le 2$
2. $x = y^3$, $\;0 \le y \le 1$
3. $x = 2\sqrt{1-y}$, $\;-1 \le y \le 0$
4. $x = \sqrt{9-y^2}$, $\;-1 \le y \le 1$
5. $x = |y-1|$, $\;0 \le y \le 3$
6. $x = e^{2y}$, $\;0 \le y \le \frac{1}{8}$
7. $x = \frac{1}{3\sqrt{5}}(y^2 - \ln y)$, $\;1 \le y \le 2$
8. $x = a\cosh\left(\frac{y}{a}\right)$, $\;-a \le y \le a$
9. $4xy^2 = y^6 + 1$, $\;1 \le y \le 3$
10. $y = 2\sqrt{x^3}$, $\;4 \le y \le 6$
11. $y = 1 - x^2$, $\;0 \le y \le 3$
12. $y^2 = x^3$, $\;1 \le y \le 16$

**Nota:** en la 11, $y$ no puede pasar de 1, así que la respuesta usa $0 \le y
\le 1$. En la 7 y la 9 el radicando no es un cuadrado perfecto. Lo sería con
$\frac{1}{2\sqrt{2}}$ en la 7 y con $8xy^2 = y^6 + 2$ en la 9, que parecen ser
los datos originales. Se dan los dos resultados.

{{< details "Solución" >}}

Se usa $S = 2\pi\int |x|\,ds$, y $G$ es la función del problema 17.

1. $40\sqrt{82}\,\pi \approx 1138$
2. $\frac{\pi}{27}\left(10\sqrt{10} - 1\right) \approx 3{,}563$
3. $\frac{8\pi}{3}\left(3\sqrt{3} - 2\sqrt{2}\right) \approx 19{,}84$
4. $12\pi$
5. $5\sqrt{2}\,\pi \approx 22{,}21$
6. $\frac{\pi}{4}\left(G(2e^{1/4}) - G(2)\right) \approx 2{,}226$
7. Con el dato impreso, $1{,}959$ por integración numérica. Con
   $\frac{1}{2\sqrt{2}}$, $\frac{\pi}{8}\left(21 - 8\ln 2 - (\ln 2)^2\right)
   \approx 5{,}880$.
8. $\pi a^2(2 + \operatorname{senh} 2)$
9. Con el dato impreso, $1294{,}4$ por integración numérica. Con $8xy^2 = y^6 +
   2$, $\frac{8429\,\pi}{81} \approx 326{,}9$.
10. $\frac{4\pi}{1215}\left(H(\sqrt[3]{9}) - H(\sqrt[3]{4})\right) \approx
    23{,}80$, con $H(x) = (1+9x)^{3/2}(27x-2)$
11. $\frac{\pi}{6}\left(5\sqrt{5} - 1\right) \approx 5{,}330$
12. $\frac{64\pi}{1215}\left(K(\sqrt[3]{256}) - K(1)\right) \approx 399{,}5$,
    con $K(x) = \left(1+\frac{9x}{4}\right)^{3/2}\left(\frac{27x}{4}-2\right)$

De la 10 a la 12 conviene integrar en $x$. En la 10 y la 12 se usa

$$
\int x\sqrt{1+kx}\,dx = \frac{2(1+kx)^{3/2}(3kx-2)}{15k^2} + C
$$

{{< /details >}}

## Problema 19

Calcule el área de la superficie de revolución generada al girar el arco de
curva suave alrededor de la recta dada.

1. $y = x^2$, $\;0 \le x \le 2$, alrededor de $y = 4$
2. $y = x^3$, $\;1 \le x \le 2$, alrededor de $y = -1$
3. $y = x^{3/2}$, $\;1 \le x \le 4$, alrededor de $y = -2$
4. $y = x^{5/2}$, $\;1 \le x \le 4$, alrededor de $x = -1$
5. $y = \frac{1}{3}x^3 + \frac{1}{4x}$, $\;1 \le x \le 2$, alrededor de $y = 1$
6. $y = \ln(x-1)$, $\;2 \le x \le e^2 + 1$, alrededor de $x = 1$
7. $y = 4 + e^x$, $\;0 \le x \le 1$, alrededor de la recta $y = 4$

{{< details "Solución" >}}

El radio es la distancia de la curva a la recta. $G$ es la función del
problema 17.

1. $2\pi\int_0^2 (4-x^2)\sqrt{1+4x^2}\,dx \approx 63{,}56$
2. $2\pi\int_1^2 (x^3+1)\sqrt{1+9x^4}\,dx \approx 244{,}0$
3. $2\pi\int_1^4 (x^{3/2}+2)\sqrt{1+\frac{9x}{4}}\,dx \approx 308{,}9$
4. $2\pi\int_1^4 (x+1)\sqrt{1+\frac{25x^3}{4}}\,dx \approx 768{,}5$
5. $2\pi\int_1^2 |y-1|\left(x^2+\frac{1}{4x^2}\right)dx \approx 11{,}34$
6. $2\pi\int_1^{e^2} \sqrt{1+u^2}\,du = \pi\left(G(e^2) - G(1)\right) \approx
   174{,}4$, con $u = x - 1$
7. $2\pi\int_0^1 e^x\sqrt{1+e^{2x}}\,dx = \pi\left(G(e) - G(1)\right) \approx
   22{,}94$

La 1 tiene el valor exacto

$$
S = \pi\left(\frac{31\sqrt{17}}{8} + \frac{65}{32}\ln(4+\sqrt{17})\right)
$$

De la 2 a la 5 se dan los valores numéricos. En la 5 hace falta el valor
absoluto, porque la curva cruza la recta $y = 1$ en $x \approx 1{,}347$.

{{< /details >}}

## Problema 20

Halle el área de la superficie generada al girar la curva dada alrededor del eje
$x$.

**a)** $x = a\cos^3 t$, $\;y = a\operatorname{sen}^3 t$

**b)** $y = e^t\cos t$, $\;x = e^t\operatorname{sen} t$, donde $0 \le t \le
\frac{\pi}{2}$

**c)** $x = a\left(\cos t + \ln\left(\tan\frac{t}{2}\right)\right)$, $\;y =
a\operatorname{sen} t$

{{< details "Solución" >}}

**a)** Con $ds = 3a\operatorname{sen} t\cos t\,dt$ en el primer cuadrante, y
duplicando por simetría,

$$
S = 4\pi\int_0^{\pi/2} a\operatorname{sen}^3 t \cdot 3a\operatorname{sen} t\cos t\,dt = \frac{12\pi a^2}{5}
$$

**b)** Con $ds = \sqrt{2}\,e^t\,dt$,

$$
S = 2\sqrt{2}\,\pi\int_0^{\pi/2} e^{2t}\cos t\,dt = \frac{2\sqrt{2}\,\pi}{5}\left(e^\pi - 2\right)
$$

**c)** Es la tractriz, con $0 \lt t \lt \pi$. Se cumple $x' = a\,\frac{\cos^2
t}{\operatorname{sen} t}$, $y' = a\cos t$ y $ds = a\left|\frac{\cos
t}{\operatorname{sen} t}\right|dt$. Entonces

$$
S = 2 \cdot 2\pi\int_0^{\pi/2} a\operatorname{sen} t \cdot a\,\frac{\cos t}{\operatorname{sen} t}\,dt = 4\pi a^2
$$

Es el área de una esfera de radio $a$, aunque la superficie se extiende sin
límite.

{{< /details >}}

## Problema 21

Halle el área de la superficie esférica de radio $a$.

{{< details "Solución" >}}

Se gira $y = \sqrt{a^2-x^2}$ alrededor del eje $x$. Aquí $\sqrt{1+y'^2} =
\frac{a}{y}$, así que

$$
S = 2\pi\int_{-a}^a y \cdot \frac{a}{y}\,dx = 4\pi a^2
$$

{{< /details >}}

## Problema 22

Halle el área lateral de un cono circular recto de altura $h$ y radio de la base
$r$.

{{< details "Solución" >}}

Se gira $y = \frac{r}{h}x$, con $0 \le x \le h$, alrededor del eje $x$:

$$
S = 2\pi\int_0^h \frac{r}{h}x\,\sqrt{1+\frac{r^2}{h^2}}\,dx = \pi r\sqrt{r^2+h^2}
$$

{{< /details >}}

## Problema 23

Halle el área lateral del elipsoide formado al girar $\frac{x^2}{a^2} +
\frac{y^2}{b^2} = 1$ alrededor del eje $x$.

{{< details "Solución" >}}

Con $x = a\cos t$, $y = b\operatorname{sen} t$ y $w = \cos t$,

$$
S = 4\pi b\int_0^1 \sqrt{a^2 - (a^2-b^2)w^2}\,dw
$$

El resultado depende de cuál semieje es mayor.

**Si $a \gt b$**, sea $e = \frac{\sqrt{a^2-b^2}}{a}$:

$$
S = 2\pi b^2 + 2\pi ab\,\frac{\operatorname{arcsen} e}{e}
$$

**Si $a \lt b$**, sea $c = \sqrt{b^2-a^2}$:

$$
S = 2\pi b^2 + \frac{2\pi a^2b}{c}\ln\frac{b+c}{a}
$$

Si $a = b$ es una esfera y $S = 4\pi a^2$.

{{< /details >}}

## Problema 24

Calcule el área de la superficie obtenida al girar la elipse $4x^2 + y^2 = 4$
respecto al eje $y$.

{{< details "Solución" >}}

El semieje sobre el eje de giro mide 2 y el otro mide 1. Se usa el resultado del
problema 23 con $a = 2$, $b = 1$ y $e = \frac{\sqrt{3}}{2}$, donde
$\operatorname{arcsen} e = \frac{\pi}{3}$:

$$
S = 2\pi + 4\pi \cdot \frac{\pi/3}{\sqrt{3}/2} = 2\pi + \frac{8\pi^2}{3\sqrt{3}} \approx 21{,}48
$$

{{< /details >}}

## Problema 25

Considere el más pequeño de los cilindros que contiene a una cierta esfera (la
altura y el diámetro del cilindro son iguales al diámetro de la esfera).

**a)** Compare el volumen de la esfera con el del cilindro.

**b)** Compare el área de la superficie de la esfera con el área del lado
curvado del cilindro.

{{< details "Solución" >}}

Sea $r$ el radio de la esfera. El cilindro tiene radio $r$ y altura $2r$.

**a)** El volumen de la esfera es $\frac{4}{3}\pi r^3$ y el del cilindro es
$2\pi r^3$. La esfera ocupa $\frac{2}{3}$ del cilindro.

**b)** El lado curvado mide $2\pi r \cdot 2r = 4\pi r^2$, igual que la
superficie de la esfera.

{{< /details >}}

## Problema 26

Halle el área de la superficie generada por el tramo de la curva $x^{2/3} +
y^{2/3} = 1$ en el primer cuadrante al girar alrededor del eje $y$.

{{< details "Solución" >}}

Con $x = \cos^3 t$, $y = \operatorname{sen}^3 t$ y $ds = 3\operatorname{sen}
t\cos t\,dt$,

$$
S = 2\pi\int_0^{\pi/2} \cos^3 t \cdot 3\operatorname{sen} t\cos t\,dt = \frac{6\pi}{5}
$$

{{< /details >}}

## Problema 27

Demuestre que el área de la superficie de la zona de una esfera comprendida
entre dos planos paralelos es $\pi Dh$, donde $D$ es el diámetro de la esfera y
$h$ es la distancia entre los planos.

{{< details "Solución" >}}

Sea $R = \frac{D}{2}$. Se gira $y = \sqrt{R^2-x^2}$ alrededor del eje $x$, entre
los planos $x = c$ y $x = c + h$. Como $\sqrt{1+y'^2} = \frac{R}{y}$,

$$
S = 2\pi\int_c^{c+h} y \cdot \frac{R}{y}\,dx = 2\pi Rh = \pi Dh
$$

El área no depende de $c$: solo importa la distancia entre los planos.

{{< /details >}}

## Problema 28

Halle el área lateral de un cono truncado haciendo girar la gráfica de la
función $f(x) = ax + b$, con $a \lt 0$, $b \ne 0$, para todo $x \in [c, d]$:

**a)** Alrededor del eje $x$.

**b)** Alrededor del eje $y$.

**c)** Halle el área lateral de dicho cono truncado por la geometría elemental.
Compare sus resultados con a) y b).

{{< details "Solución" >}}

Se supone $f(x) \ge 0$ en $[c, d]$ para a) y $c \ge 0$ para b). Así el segmento
no cruza el eje de giro.

**a)** El área es

$$
S = 2\pi\sqrt{1+a^2}\int_c^d (ax+b)\,dx = \pi\sqrt{1+a^2}\,(d-c)\left(a(c+d)+2b\right)
$$

**b)** El área es

$$
S = 2\pi\sqrt{1+a^2}\int_c^d x\,dx = \pi\sqrt{1+a^2}\,(d^2-c^2)
$$

**c)** El área lateral de un cono truncado de radios $r_1$, $r_2$ y generatriz
$g$ es $\pi(r_1+r_2)g$. La generatriz es la longitud del segmento, $g =
\sqrt{1+a^2}\,(d-c)$.

- Al girar alrededor del eje $x$, $r_1 + r_2 = f(c) + f(d) = a(c+d) + 2b$.
- Al girar alrededor del eje $y$, $r_1 + r_2 = c + d$.

En los dos casos se obtiene lo mismo que con la integral.

{{< /details >}}
