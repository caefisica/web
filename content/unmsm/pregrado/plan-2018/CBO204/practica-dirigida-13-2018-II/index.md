---
title: "Cálculo II: práctica dirigida 13, 2018-II"
layout: "exam"
exam: "Práctica dirigida 13"
semester: "2018-II"
original: "https://drive.google.com/file/d/1WNB9jky2Ekx0kUJLKI176ks-MI1tRQdQ/view"
date: 2026-12-22
draft: false
math: true
---

Tema: integrales impropias.

La hoja tiene tres partes. El problema 1 es la parte I, los problemas 2 a 10 son
las aplicaciones de la parte II y los problemas 11 a 18 son las áreas y
volúmenes de la parte III.

## Problema 1

Determine la convergencia de las siguientes integrales impropias. En caso de ser
convergente, halle su valor y grafique.

1. $\int_0^{+\infty} e^{-x/4}\,dx$
2. $\int_{-\infty}^1 e^{2x}\,dx$
3. $\int_{-\infty}^0 x\,6^{-2x^2}\,dx$
4. $\int_{10}^{+\infty} \frac{dx}{\sqrt{x-1}}$
5. $\int_{-\infty}^{+\infty} x\cosh x\,dx$
6. $\int_{\sqrt{3}}^{+\infty} \frac{6\,dx}{x^2+9}$
7. $\int_{-\infty}^{+\infty} e^{-|x|}\,dx$
8. $\int_1^{+\infty} \frac{dx}{x^2+x}$
9. $\int_0^{+\infty} \frac{x\,dx}{(1+x^2)^{3/2}}$
10. $\int_0^{+\infty} e^{-ax}\operatorname{sen} bx\,dx$
11. $\int_1^{+\infty} \frac{\sqrt{x^2-1}}{x}\,dx$
12. $\int_{-\infty}^a e^{x-e^x}\,dx$
13. $\int_{-8}^1 \frac{dx}{x^{2/3}}$
14. $\int_{-1}^1 \frac{dx}{\sqrt{1+x^{-2/3}}}$
15. $\int_0^4 \frac{dx}{\sqrt{4x-x^2}}$
16. $\int_0^a \frac{dx}{\sqrt{a^2-x^2}}$
17. $\int_0^1 \frac{dx}{x^3-5x^2}$
18. $\int_a^b \frac{dx}{\sqrt{(x-a)(b-x)}}$, $\;a \lt b$
19. $\int_0^5 \frac{dx}{(x-1)(x^2-8x+15)}$
20. $\int_0^1 \frac{x^2\,dx}{1-x^2+2\sqrt{1-x^2}}$
21. $\int_0^{\pi/2} \frac{dx}{1-\operatorname{sen} x}$
22. $\int_0^{\pi/4} \frac{\sec^2 x\,dx}{\sqrt{\tan x}}$
23. $\int_0^1 \frac{dx}{\sqrt[3]{1-x^4}}$
24. $\int_0^1 \frac{dx}{e^x-\cos x}$

{{< details "Solución" >}}

1. Converge a $4$.
2. Converge a $\frac{e^2}{2}$.
3. Converge a $-\frac{1}{4\ln 6}$.
4. Diverge: $2\sqrt{x-1}$ crece sin límite.
5. Diverge: $\int_0^{+\infty} x\cosh x\,dx$ es infinita. Que la función sea
   impar no basta.
6. Converge a $\frac{2\pi}{3}$.
7. Converge a $2$.
8. Converge a $\ln 2$.
9. Converge a $1$.
10. Converge a $\frac{b}{a^2+b^2}$ si $a \gt 0$. Si $a \le 0$ y $b \ne 0$,
    diverge.
11. Diverge: el integrando tiende a 1.
12. Converge a $1 - e^{-e^a}$.
13. Converge a $9$.
14. Converge a $4 - 2\sqrt{2}$.
15. Converge a $\pi$.
16. Converge a $\frac{\pi}{2}$, con $a \gt 0$.
17. Diverge: cerca de 0 el integrando se comporta como $-\frac{1}{5x^2}$.
18. Converge a $\pi$.
19. Diverge: el denominador es $(x-1)(x-3)(x-5)$, y cerca de cada raíz el
    integrando se comporta como $\frac{1}{x-c}$.
20. Converge a $\pi - 1 - \frac{\pi}{\sqrt{3}} \approx 0{,}328$.
21. Diverge: $\tan x + \sec x$ crece sin límite cuando $x \to \frac{\pi}{2}$.
22. Converge a $2$.
23. Converge a un valor cercano a $1{,}163$, que no se expresa con funciones
    elementales.
24. Diverge: cerca de 0, $e^x - \cos x$ se comporta como $x$.

Algunos pasos:

- En la 12, con $u = e^x$, la integral es $\int_0^{e^a} e^{-u}\,du$.
- En la 14, el integrando es par e igual a $\frac{x^{1/3}}{\sqrt{x^{2/3}+1}}$
  para $x \gt 0$. Se usa $u = x^{2/3} + 1$.
- En la 15 y la 18 se completa el cuadrado y sale un arco seno.
- En la 23, cerca de 1 el integrando se comporta como
  $\frac{1}{\sqrt[3]{4(1-x)}}$, y el exponente $\frac{1}{3}$ es menor que 1.

En la 20, con $x = \operatorname{sen} t$:

$$
\int_0^{\pi/2} \frac{\operatorname{sen}^2 t}{2+\cos t}\,dt = \int_0^{\pi/2} \left(2-\cos t-\frac{3}{2+\cos t}\right)dt = \pi - 1 - \frac{\pi}{\sqrt{3}}
$$

El último término usa $\int_0^{\pi/2} \frac{dt}{2+\cos t} =
\frac{\pi}{3\sqrt{3}}$.

{{< /details >}}

## Problema 2

Diga si es posible asignar un número finito para representar la medida del
volumen del sólido generado al girar alrededor del eje $X$ la región ubicada a
la derecha de la recta $x = 1$ y limitada por la curva de ecuación $y =
x^{-3/2}$ y el eje $X$. Si es posible tal número finito, hállelo.

{{< details "Solución" >}}

Sí es posible:

$$
V = \pi\int_1^{+\infty} x^{-3}\,dx = \pi\lim_{t \to +\infty} \left(\frac{1}{2}-\frac{1}{2t^2}\right) = \frac{\pi}{2}
$$

{{< /details >}}

## Problema 3

En una ciudad, la función de densidad de probabilidad para que una llamada
telefónica elegida al azar dure $x$ minutos está dada por:

$$
f(x) = \begin{cases} \frac{1}{3}e^{-x/3}, & x \ge 0 \\ 0, & x \lt 0 \end{cases}
$$

Determine la probabilidad de que una llamada dure:

**a)** entre uno y tres minutos;

**b)** por lo menos 4 minutos;

**c)** a lo más seis minutos.

{{< details "Solución" >}}

**a)** $\int_1^3 \frac{1}{3}e^{-x/3}\,dx = e^{-1/3} - e^{-1} \approx 0{,}349$

**b)** $\int_4^{+\infty} \frac{1}{3}e^{-x/3}\,dx = e^{-4/3} \approx 0{,}264$

**c)** $\int_0^6 \frac{1}{3}e^{-x/3}\,dx = 1 - e^{-2} \approx 0{,}865$

{{< /details >}}

## Problema 4

Para una balanza electrónica, la función de densidad de probabilidad de que
necesite servicio después de $x$ de comprado está dada por:

$$
f(x) = \begin{cases} \frac{1}{50}e^{-0{,}02x}, & x \ge 0 \\ 0, & x \lt 0 \end{cases}
$$

Si la balanza está garantizada por un año, ¿cuál es la probabilidad de que un
aparato elegido al azar no necesite servicio durante ese período de garantía?

**Nota:** en la hoja falta la unidad de $x$. La solución supone que son meses.

{{< details "Solución" >}}

Un año son 12 meses. La balanza no necesita servicio en ese período si lo
necesita después:

$$
P(x \ge 12) = \int_{12}^{+\infty} \frac{1}{50}e^{-0{,}02x}\,dx = e^{-0{,}24} \approx 0{,}787
$$

Si $x$ se midiera en años, la probabilidad sería $e^{-0{,}02} \approx 0{,}980$.

{{< /details >}}

## Problema 5

Suponga que un cohete se lanza desde la superficie de la Tierra, sin considerar
ninguna resistencia salvo la de la gravedad. Si $v$ millas por segundo es la
velocidad necesaria para escapar del campo gravitacional de la Tierra, entonces:

$$
v^2 = 2gR^2\int_R^{+\infty} x^{-2}\,dx
$$

Aquí $g$ es la gravedad medida en millas por segundo al cuadrado en la
superficie terrestre y $R$ es el radio de la Tierra medido en millas. Tomando
$g = 0{,}006094$ y $R = 3963$, aproxime la velocidad de escape con tres cifras
significativas.

{{< details "Solución" >}}

La integral es $\int_R^{+\infty} x^{-2}\,dx = \frac{1}{R}$. Entonces $v^2 = 2gR$
y

$$
v = \sqrt{2(0{,}006094)(3963)} \approx 6{,}95\ \text{millas por segundo}
$$

{{< /details >}}

## Problema 6

La distancia de una masa puntual $P$ a un alambre largo de masa uniforme es $b$
unidades. El número de unidades de fuerza gravitacional sobre $P$ debida al
alambre es $F$, donde

$$
F = 2kb\int_0^{+\infty} \frac{dx}{(b^2+x^2)^{3/2}}
$$

siendo $k$ una constante positiva. Pruebe que $F = \frac{2k}{b}$. Es decir, $F$
varía inversamente a $b$.

{{< details "Solución" >}}

Con $x = b\tan\theta$, $dx = b\sec^2\theta\,d\theta$ y $(b^2+x^2)^{3/2} =
b^3\sec^3\theta$:

$$
\int_0^{+\infty} \frac{dx}{(b^2+x^2)^{3/2}} = \frac{1}{b^2}\int_0^{\pi/2} \cos\theta\,d\theta = \frac{1}{b^2}
$$

Entonces $F = 2kb \cdot \frac{1}{b^2} = \frac{2k}{b}$.

{{< /details >}}

## Problema 7

Halle un valor de $p$ para el cual la siguiente integral impropia es
convergente:

$$
\int_e^{+\infty} \frac{dx}{x(\ln x)^p}
$$

{{< details "Solución" >}}

Con $u = \ln x$, la integral es $\int_1^{+\infty} u^{-p}\,du$. Converge solo si
$p \gt 1$, y vale $\frac{1}{p-1}$. Por ejemplo, con $p = 2$ vale 1.

{{< /details >}}

## Problema 8

Determine un valor de $n$ para el cual la siguiente integral impropia converja y
halle el valor de la integral para dicho valor de $n$:

$$
\int_1^{+\infty} \left(\frac{nx^2}{x^3+1} - \frac{1}{3x+1}\right)dx
$$

{{< details "Solución" >}}

Para $x$ grande, el integrando se comporta como $\left(n -
\frac{1}{3}\right)\frac{1}{x}$. Solo puede converger si $n = \frac{1}{3}$. Con
ese valor, una primitiva es

$$
F(x) = \frac{1}{9}\ln(x^3+1) - \frac{1}{3}\ln(3x+1) = \frac{1}{9}\ln\frac{x^3+1}{(3x+1)^3}
$$

Cuando $x \to +\infty$, $F(x) \to \frac{1}{9}\ln\frac{1}{27} = -\frac{\ln
3}{3}$. Además, $F(1) = \frac{1}{9}\ln\frac{2}{64} = -\frac{5\ln 2}{9}$. La
integral vale

$$
\frac{5\ln 2}{9} - \frac{\ln 3}{3} \approx 0{,}0189
$$

{{< /details >}}

## Problema 9

Verifique si

$$
\int_{-\infty}^{+\infty} e^{-x^2}\,dx = 2\int_0^{+\infty} e^{-x^2}\,dx = \int_0^{+\infty} \frac{e^{-x}}{\sqrt{x}}\,dx
$$

{{< details "Solución" >}}

Las dos igualdades son verdaderas. Las integrales convergen porque $e^{-x^2} \le
e^{-x}$ para $x \ge 1$.

La primera igualdad vale porque $e^{-x^2}$ es par.

Para la segunda, se cambia $u = x^2$ con $x \gt 0$. Entonces $dx =
\frac{du}{2\sqrt{u}}$ y

$$
2\int_0^{+\infty} e^{-x^2}\,dx = 2\int_0^{+\infty} \frac{e^{-u}}{2\sqrt{u}}\,du = \int_0^{+\infty} \frac{e^{-u}}{\sqrt{u}}\,du
$$

{{< /details >}}

## Problema 10

Sabiendo que $\int_0^{+\infty} e^{-x^2}\,dx = \frac{\sqrt{\pi}}{2}$ (integral de
Poisson), calcule las siguientes integrales:

**a)** $\int_0^{+\infty} e^{-ax^2}\,dx$, $\;a \gt 0$

**b)** $\int_0^{+\infty} \frac{e^{-x}}{\sqrt{x}}\,dx$

**c)** $\int_0^{+\infty} x^2e^{-x^2}\,dx$

{{< details "Solución" >}}

**a)** Con $u = \sqrt{a}\,x$, la integral es $\frac{1}{\sqrt{a}} \cdot
\frac{\sqrt{\pi}}{2} = \frac{1}{2}\sqrt{\frac{\pi}{a}}$.

**b)** Por el [problema 9](#problema-9), es $2 \cdot \frac{\sqrt{\pi}}{2} =
\sqrt{\pi}$.

**c)** Por partes, con $u = x$ y $dv = xe^{-x^2}\,dx$:

$$
\int_0^{+\infty} x^2e^{-x^2}\,dx = \left[-\frac{x}{2}e^{-x^2}\right]_0^{+\infty} + \frac{1}{2}\int_0^{+\infty} e^{-x^2}\,dx = \frac{\sqrt{\pi}}{4}
$$

{{< /details >}}

## Problema 11

Halle el área de la figura comprendida entre la curva $y = x^{-2}$, el eje $OX$
y la recta $x = 1$, con $x \ge 1$.

{{< details "Solución" >}}

$$
A = \int_1^{+\infty} x^{-2}\,dx = \lim_{t \to +\infty} \left(1-\frac{1}{t}\right) = 1
$$

{{< /details >}}

## Problema 12

Halle el área de la superficie limitada superiormente por $xy = 1$,
inferiormente por $x^2y + y - x = 0$ y a la izquierda por $x = 1$.

{{< details "Solución" >}}

Las curvas son $y = \frac{1}{x}$ y $y = \frac{x}{x^2+1}$. Entonces

$$
A = \int_1^{+\infty} \left(\frac{1}{x}-\frac{x}{x^2+1}\right)dx = \lim_{t \to +\infty} \left[\ln\frac{x}{\sqrt{x^2+1}}\right]_1^t = \frac{\ln 2}{2}
$$

{{< /details >}}

## Problema 13

Halle el área de la región limitada por la curva $y^2 = \frac{x^4}{4-x^2}$, $y =
0$ y sus asíntotas verticales.

{{< details "Solución" >}}

Las asíntotas son $x = \pm 2$. La curva tiene dos ramas, $y =
\pm\frac{x^2}{\sqrt{4-x^2}}$, simétricas respecto al eje $x$. Con $x =
2\operatorname{sen} t$, el área entre la rama superior y el eje es

$$
2\int_0^2 \frac{x^2}{\sqrt{4-x^2}}\,dx = 2\int_0^{\pi/2} 4\operatorname{sen}^2 t\,dt = 2\pi
$$

Si se cuentan las dos ramas, el área es $4\pi$.

{{< /details >}}

## Problema 14

Halle el área acotada por el eje $x$, la recta $x = 1$ y la curva de ecuación
$2xy - y = 1$.

{{< details "Solución" >}}

La curva es $y = \frac{1}{2x-1}$. A la derecha de $x = 1$ se acerca al eje $x$
sin tocarlo:

$$
A = \int_1^{+\infty} \frac{dx}{2x-1} = \lim_{t \to +\infty} \frac{\ln(2t-1)}{2} = +\infty
$$

La integral diverge, así que la región no tiene área finita.

{{< /details >}}

## Problema 15

Halle el volumen del sólido de revolución generado al hacer rotar alrededor del
eje $X$ la región comprendida entre las curvas $y = x^{-2/3}$, $x \ge 1$, $y =
0$.

{{< details "Solución" >}}

$$
V = \pi\int_1^{+\infty} x^{-4/3}\,dx = \pi\lim_{t \to +\infty} \left(3-\frac{3}{\sqrt[3]{t}}\right) = 3\pi
$$

{{< /details >}}

## Problema 16

Halle el volumen generado cuando la curva $xy^2 = 4a^2(2a-x)$ gira alrededor de
su asíntota.

{{< details "Solución" >}}

La asíntota es el eje $y$, porque $y$ crece sin límite cuando $x \to 0$. Se
despeja $x = \frac{8a^3}{y^2+4a^2}$. Por discos,

$$
V = \pi\int_{-\infty}^{+\infty} \frac{64a^6}{(y^2+4a^2)^2}\,dy
$$

Con $y = 2a\tan\theta$,

$$
V = 128\pi a^6 \cdot \frac{1}{8a^3}\int_0^{\pi/2} \cos^2\theta\,d\theta = 16\pi a^3 \cdot \frac{\pi}{4} = 4\pi^2a^3
$$

{{< /details >}}

## Problema 17

Halle el volumen del sólido de revolución obtenido al girar la región
comprendida entre la curva $y = \frac{x^2-1}{x^2+1}$ y su asíntota, alrededor de
la recta $y = 1$.

{{< details "Solución" >}}

La asíntota es $y = 1$, el mismo eje de giro. El radio es $1 - y =
\frac{2}{x^2+1}$. Con $x = \tan\theta$,

$$
V = \pi\int_{-\infty}^{+\infty} \frac{4}{(x^2+1)^2}\,dx = 8\pi\int_0^{\pi/2} \cos^2\theta\,d\theta = 2\pi^2
$$

{{< /details >}}

## Problema 18

Halle el volumen del sólido obtenido al rotar la gráfica de $y = e^{-x^2}$, $x
\gt 0$, y su asíntota, alrededor del eje de coordenadas.

**Nota:** la hoja no dice cuál de los dos ejes. La solución da los dos casos.

{{< details "Solución" >}}

La asíntota es el eje $x$.

Alrededor del eje $y$, por capas cilíndricas:

$$
V = 2\pi\int_0^{+\infty} xe^{-x^2}\,dx = \pi
$$

Alrededor del eje $x$, por discos y con el resultado del
[problema 10](#problema-10):

$$
V = \pi\int_0^{+\infty} e^{-2x^2}\,dx = \frac{\pi}{2}\sqrt{\frac{\pi}{2}} \approx 1{,}97
$$

{{< /details >}}
