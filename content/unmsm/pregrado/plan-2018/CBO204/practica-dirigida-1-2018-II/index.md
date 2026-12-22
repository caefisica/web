---
title: "Cálculo II: práctica dirigida 1, 2018-II"
layout: "exam"
exam: "Práctica dirigida 1"
semester: "2018-II"
original: "https://drive.google.com/file/d/1jQandpoujL1gTfJtJ1tHm7CykGxVacXT/view"
date: 2026-12-22
draft: false
math: true
---

Temas: antiderivadas, integrales inmediatas, cambio de variable e integración
por partes.

La hoja numera sus cinco partes con números romanos. Aquí cada parte es un
problema.

## Problema 1

Determine las siguientes integrales:

1. $\int (2e - \sqrt{4ax^3})\,dx$
2. $\int (\frac{\pi}{x^{20}} + 3e^2)\,dx$
3. $\int (5e^x - x\sqrt{7x})\,dx$
4. $\int (x^2 - 3x^3)(\frac{1}{x} - 5)\,dx$
5. $\int \frac{\sqrt{x^3} - \sqrt{2}\,x}{x^2}\,dx$
6. $\int \frac{x^3 - (2x-1)^2}{x^3}\,dx$
7. $\int (\frac{4x-1}{\sqrt{8x}} + \frac{1}{3x} - e^3)\,dx$
8. $\int \frac{(\sqrt{a} - \sqrt{x})^4}{\sqrt{ax}}\,dx$
9. $\int \frac{\sqrt[3]{2 + \ln x}}{2x}\,dx$
10. $\int e^x\sqrt{a - be^x}\,dx$
11. $\int \frac{3 - \sqrt{2+3x^2}}{2+3x^2}\,dx$

{{< details "Solución" >}}

Se desarrolla cada producto o cociente y se integra término a término. En las
raíces se toma $a \gt 0$ y $x \gt 0$.

1. $2ex - \frac{4\sqrt{a}}{5}x^{5/2} + C$
2. $-\frac{\pi}{19x^{19}} + 3e^2x + C$
3. $5e^x - \frac{2\sqrt{7}}{5}x^{5/2} + C$
4. $\frac{x^2}{2} - \frac{8x^3}{3} + \frac{15x^4}{4} + C$
5. $2\sqrt{x} - \sqrt{2}\ln x + C$
6. $x - 4\ln|x| - \frac{4}{x} + \frac{1}{2x^2} + C$
7. $\frac{2\sqrt{2}}{3}x^{3/2} - \frac{\sqrt{x}}{\sqrt{2}} $ ${}+ \frac{1}{3}\ln
   x - e^3x + C$
8. $-\frac{2}{5\sqrt{a}}(\sqrt{a} - \sqrt{x})^5 + C$
9. $\frac{3}{8}(2 + \ln x)^{4/3} + C$
10. $-\frac{2}{3b}(a - be^x)^{3/2} + C$
11. $\frac{\sqrt{6}}{2}\arctan(\frac{\sqrt{6}\,x}{2}) $ ${}-
    \frac{1}{\sqrt{3}}\ln(\sqrt{3}\,x + \sqrt{2+3x^2}) + C$

En la 8 se usa $u = \sqrt{a} - \sqrt{x}$; en la 9, $u = 2 + \ln x$; en la 10,
$u = a - be^x$.

{{< /details >}}

## Problema 2

Determine las siguientes integrales:

1. $\int \sqrt[5]{(2+5x)^7}\,dx$
2. $\int 12(1-8x)^{67}\,dx$
3. $\int \sqrt{5-3x}\,dx$
4. $\int 4e\,\sqrt[7]{(\frac{3}{7} - 2x)^3}\,dx$
5. $\int -9e^{5x+1}\,dx$
6. $\int \sqrt{2}\,x^3e^{2x^4+3}\,dx$
7. $\int 4x^4e^{5-2x^5}\,dx$
8. $\int \frac{x}{x-9}\,dx$
9. $\int x\sqrt{x+8}\,dx$
10. $\int \frac{x}{(x-5)^8}\,dx$
11. $\int \frac{8}{6-7u}\,du$
12. $\int \frac{6t}{1-3t^2}\,dx$
13. $\int -2x\sqrt{x^2+4}\,dx$
14. $\int 3x^5\sqrt[7]{1-x^6}\,dx$
15. $\int \frac{4-8x}{\sqrt[5]{8+7x^2-7x}}\,dx$
16. $\int \frac{4x-2}{\sqrt{6x^2-6x+5}}\,dx$
17. $\int 7x\sqrt[3]{(7-8x^2)^2}\,dx$
18. $\int \sqrt[3]{4x^3-2x+3}\,(30x^2-5)\,dx$
19. $\int \frac{5x^2}{(x^3+5)^3}\,dx$
20. $\int \frac{\ln\sqrt{x}}{x}\,dx$
21. $\int \frac{\ln(x+1)^7}{7x+7}\,dx$
22. $\int \frac{1}{x\ln x}\,dx$
23. $\int \frac{(\ln x^3)^2}{x}\,dx$
24. $\int \frac{\ln(2x)}{\ln(4x)}\,dx$
25. $\int (x^3+4)^{7/5}x^5\,dx$
26. $\int (2u^2-3)^{4/3}u^3\,du$
27. $\int \frac{\sqrt{5}}{7-4t}\,dt$
28. $\int e^{2x}\cos(e^{2x})\,dx$
29. $\int x^{-3}\cos(x^{-2})\,dx$
30. $\int \frac{1 - x\ln x}{xe^x}\,dx$
31. $\int 5x\operatorname{sen}(3x^2-\pi)\,dx$

**Nota:** en la integral 12 el papel dice $dx$, pero la variable es $t$. Aquí se
integra respecto de $t$.

{{< details "Solución" >}}

En casi todas, $u$ es la expresión que está dentro de la potencia, la raíz, la
exponencial o el logaritmo.

1. $\frac{1}{12}(2+5x)^{12/5} + C$
2. $-\frac{3}{136}(1-8x)^{68} + C$
3. $-\frac{2}{9}(5-3x)^{3/2} + C$
4. $-\frac{7e}{5}(\frac{3}{7}-2x)^{10/7} + C$
5. $-\frac{9}{5}e^{5x+1} + C$
6. $\frac{\sqrt{2}}{8}e^{2x^4+3} + C$
7. $-\frac{2}{5}e^{5-2x^5} + C$
8. $x + 9\ln|x-9| + C$
9. $\frac{2}{5}(x+8)^{5/2} - \frac{16}{3}(x+8)^{3/2} + C$
10. $-\frac{1}{6(x-5)^6} - \frac{5}{7(x-5)^7} + C$
11. $-\frac{8}{7}\ln|6-7u| + C$
12. $-\ln|1-3t^2| + C$
13. $-\frac{2}{3}(x^2+4)^{3/2} + C$
14. $-\frac{7}{16}(1-x^6)^{8/7} + C$
15. $-\frac{5}{7}(8+7x^2-7x)^{4/5} + C$
16. $\frac{2}{3}\sqrt{6x^2-6x+5} + C$
17. $-\frac{21}{80}(7-8x^2)^{5/3} + C$
18. $\frac{15}{8}(4x^3-2x+3)^{4/3} + C$
19. $-\frac{5}{6(x^3+5)^2} + C$
20. $\frac{1}{4}(\ln x)^2 + C$
21. $\frac{1}{2}(\ln(x+1))^2 + C$
22. $\ln|\ln x| + C$
23. $3(\ln x)^3 + C$
24. $x - \ln 2\int \frac{dx}{\ln(4x)}$
25. $\frac{5}{51}(x^3+4)^{17/5} - \frac{5}{9}(x^3+4)^{12/5} + C$
26. $\frac{3}{80}(2u^2-3)^{10/3} + \frac{9}{56}(2u^2-3)^{7/3} + C$
27. $-\frac{\sqrt{5}}{4}\ln|7-4t| + C$
28. $\frac{1}{2}\operatorname{sen}(e^{2x}) + C$
29. $-\frac{1}{2}\operatorname{sen}(x^{-2}) + C$
30. $e^{-x}\ln x + C$
31. $-\frac{5}{6}\cos(3x^2-\pi) + C$

En la 9, la 10, la 25 y la 26 también se despeja la variable que queda fuera.
Por ejemplo, en la 25 se toma $u = x^3+4$ y $x^3 = u-4$:

$$
\int (x^3+4)^{7/5}x^5\,dx = \frac{1}{3}\int u^{7/5}(u-4)\,du
$$

En la 20, la 21 y la 23 primero se baja el exponente: $\ln\sqrt{x} =
\frac{1}{2}\ln x$, $\ln(x+1)^7 = 7\ln(x+1)$ y $\ln x^3 = 3\ln x$. En la 30, el
integrando es la derivada de $e^{-x}\ln x$.

La 24 no tiene una antiderivada elemental. Con $\ln(2x) = \ln(4x) - \ln 2$ se
llega a la forma de la lista. La integral que queda se escribe con el logaritmo
integral:

$$
\int \frac{dx}{\ln(4x)} = \frac{1}{4}\operatorname{li}(4x) + C
$$

{{< /details >}}

## Problema 3

Resuelva:

1. Sea $f: \mathbb{R} \to \mathbb{R}$ una función continua en $\mathbb{R}$ tal
   que $f(0) = 2$ y $f'$ es la función de abajo. Determine la función $f$.

$$
f'(x) = \begin{cases} \frac{x}{|x|}, & x \in \langle -\infty; 1\rangle \,\wedge\, x \ne 0 \\[2ex] e^x, & x \gt 1 \end{cases}
$$

2. Determine la antiderivada de las siguientes funciones:

$$
\text{a)}\;\; F(x) = \begin{cases} x^2, & x \ge 0 \\ x^3, & x \lt 0 \end{cases} \qquad \text{b)}\;\; F(x) = \begin{cases} 2-4x, & x \le 1 \\ x^2-3x, & x \gt 1 \end{cases}
$$

{{< details "Solución" >}}

Se integra en cada tramo. Las constantes se eligen para que la antiderivada sea
continua en el punto de unión.

**Parte 1.** La derivada vale $-1$ si $x \lt 0$ y $1$ si $0 \lt x \lt 1$. Con
$f(0) = 2$ queda $f(x) = 2-x$ a la izquierda de cero y $f(x) = 2+x$ entre $0$ y
$1$. Entonces $f(1) = 3$. Para $x \gt 1$, $f(x) = e^x + K$ con $e + K = 3$.

$$
f(x) = \begin{cases} 2-x, & x \lt 0 \\ 2+x, & 0 \le x \lt 1 \\ e^x+3-e, & x \ge 1 \end{cases}
$$

**Parte 2 a.** Los dos tramos valen lo mismo en $x = 0$ si llevan la misma
constante.

$$
\int F(x)\,dx = \begin{cases} \frac{x^3}{3} + C, & x \ge 0 \\[2ex] \frac{x^4}{4} + C, & x \lt 0 \end{cases}
$$

**Parte 2 b.** En $x = 1$ el primer tramo da $2-2+C = C$ y el segundo da
$\frac{1}{3}-\frac{3}{2}+K$. Por eso $K = C + \frac{7}{6}$.

$$
\int F(x)\,dx = \begin{cases} 2x-2x^2+C, & x \le 1 \\[2ex] \frac{x^3}{3}-\frac{3x^2}{2}+\frac{7}{6}+C, & x \gt 1 \end{cases}
$$

{{< /details >}}

## Problema 4

Bosqueje las siguientes gráficas:

1. Si $f$ es una función dos veces derivable, $f(1) = 0$, $f'(1) = 1$ y la
   figura 1 corresponde a la gráfica de $f''$, bosqueje la gráfica de la función
   $f$.
2. Si $f$ es una función continua, $f(0) = 1$ y la figura 2 corresponde a la
   gráfica de $f'$, bosqueje la gráfica de la función $f$.

{{< img src="derivadas.png" alt="Figura 1: la segunda derivada vale 1 hasta x = 0, baja en línea recta hasta −1 en x = 2 y sigue en −1. Figura 2: la derivada vale −1 entre 0 y 2, 2 entre 2 y 3, y 0 entre 3 y 4." >}}

{{< details "Solución" >}}

**Parte 1.** De la figura 1, $f''(x) = 1$ si $x \le 0$, $f''(x) = 1-x$ si $0 \le
x \le 2$ y $f''(x) = -1$ si $x \ge 2$. Se integra dos veces, primero en el tramo
central, donde están los datos $f'(1) = 1$ y $f(1) = 0$. Los otros tramos se
unen con continuidad de $f'$ y de $f$.

$$
f'(x) = \begin{cases} x+\frac{1}{2}, & x \le 0 \\[2ex] x-\frac{x^2}{2}+\frac{1}{2}, & 0 \le x \le 2 \\[2ex] \frac{5}{2}-x, & x \ge 2 \end{cases}
$$

$$
f(x) = \begin{cases} \frac{x^2}{2}+\frac{x}{2}-\frac{5}{6}, & x \le 0 \\[2ex] \frac{x^2}{2}-\frac{x^3}{6}+\frac{x}{2}-\frac{5}{6}, & 0 \le x \le 2 \\[2ex] -\frac{x^2}{2}+\frac{5x}{2}-\frac{13}{6}, & x \ge 2 \end{cases}
$$

La función tiene un mínimo en $x = -\frac{1}{2}$, donde vale $-\frac{23}{24}$, y
un máximo en $x = \frac{5}{2}$, donde vale $\frac{23}{24}$. El punto $(1, 0)$ es
de inflexión.

**Parte 2.** La derivada es constante por tramos, así que $f$ está formada por
segmentos. Baja con pendiente $-1$ desde $(0, 1)$ hasta $(2, -1)$, sube con
pendiente $2$ hasta $(3, 1)$ y sigue horizontal hasta $(4, 1)$. En $x = 2$ y
$x = 3$ hay esquinas.

{{< img src="bosquejos.png" alt="Parte 1: curva con mínimo en x = −1/2, que cruza el eje en x = 1 y tiene un máximo en x = 5/2. Parte 2: línea quebrada por (0, 1), (2, −1), (3, 1) y (4, 1)." >}}

{{< /details >}}

## Problema 5

Determine las siguientes integrales:

1. $\int 2x\operatorname{sen}(7x)\,dx$
2. $\int \frac{xe^x}{(x+1)^2}\,dx$
3. $\int \frac{e^x(1+x\ln x)}{x}\,dx$
4. $\int \frac{\ln(x+1)}{\sqrt{x+1}}\,dx$
5. $\int 5^{ax}\cos x\,dx$
6. $\int \frac{x\cos x}{\operatorname{sen}^2 x}\,dx$
7. $\int \cos(\ln x)\,dx$
8. $\int \operatorname{sen}^2 x\,dx$
9. $\int \operatorname{sen}(\sqrt[3]{x})\,dx$
10. $\int \frac{\operatorname{sen}^2 x}{e^x}\,dx$
11. $\int \ln(1+2\sqrt{x})\,dx$
12. $\int \arctan(\sqrt{x+1})\,dx$
13. $\int \frac{(\ln x)^2}{x^{5/3}}\,dx$
14. $\int \frac{\operatorname{arcsen}(\sqrt{x})}{(1-x)^{1/2}}\,dx$
15. $\int x\cos^3 x\,dx$
16. $\int \operatorname{sen} x\,\ln(1+\operatorname{sen} x)\,dx$

{{< details "Solución" >}}

Todas salen por partes: $\int u\,dv = uv - \int v\,du$.

1. $-\frac{2x}{7}\cos(7x) + \frac{2}{49}\operatorname{sen}(7x) + C$
2. $\frac{e^x}{x+1} + C$
3. $e^x\ln x + C$
4. $2\sqrt{x+1}\,(\ln(x+1) - 2) + C$
5. $\frac{5^{ax}(a\ln 5\cos x + \operatorname{sen} x)}{1 + a^2(\ln 5)^2} + C$
6. $-\frac{x}{\operatorname{sen} x} + \ln|\tan(\frac{x}{2})| + C$
7. $\frac{x}{2}(\cos(\ln x) + \operatorname{sen}(\ln x)) + C$
8. $\frac{x}{2} - \frac{1}{4}\operatorname{sen}(2x) + C$
9. $3(2 - x^{2/3})\cos(\sqrt[3]{x}) $ ${}+
   6\sqrt[3]{x}\operatorname{sen}(\sqrt[3]{x}) + C$
10. $\frac{e^{-x}}{10}(\cos(2x) - 2\operatorname{sen}(2x) - 5) + C$
11. $(x - \frac{1}{4})\ln(1+2\sqrt{x}) $ ${}- \frac{x}{2} + \frac{\sqrt{x}}{2} +
    C$
12. $(x+2)\arctan(\sqrt{x+1}) - \sqrt{x+1} + C$
13. $-\frac{3}{4}x^{-2/3}(2(\ln x)^2 + 6\ln x + 9) + C$
14. $2\sqrt{x} - 2\sqrt{1-x}\operatorname{arcsen}(\sqrt{x}) + C$
15. $x(\operatorname{sen} x - \frac{1}{3}\operatorname{sen}^3 x) $ ${}+
    \frac{2}{3}\cos x + \frac{1}{9}\cos^3 x + C$
16. $x + \cos x - \cos x\,\ln(1+\operatorname{sen} x) + C$

En la 2 se toma $u = xe^x$ y $dv = \frac{dx}{(x+1)^2}$. En la 3 se integra por
partes solo $\int e^x\ln x\,dx$ y se cancela $\int \frac{e^x}{x}\,dx$. En la 5,
la 7 y la 10 se integra por partes dos veces y se despeja la integral que
reaparece. En la 9, la 11 y la 12 conviene cambiar antes la raíz por $t$.

{{< /details >}}
