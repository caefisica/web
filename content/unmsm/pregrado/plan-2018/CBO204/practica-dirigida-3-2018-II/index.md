---
title: "Cálculo II: práctica dirigida 3, 2018-II"
layout: "exam"
exam: "Práctica dirigida 3"
semester: "2018-II"
original: "https://drive.google.com/file/d/1ssa7C-ASJrp7RgtUV1mlnKjnXU5tXEkU/view"
date: 2026-12-22
draft: false
math: true
---

Temas: integración de algunas funciones trigonométricas e hiperbólicas,
integración por sustitución trigonométrica e integración de funciones racionales
de seno y coseno.

La hoja numera las integrales dentro de cada tema. Aquí cada tema es un
problema, y las demostraciones van aparte.

## Problema 1

Integración de algunas funciones trigonométricas e hiperbólicas. Calcule:

1. $\int \operatorname{sen}^{3} x\,dx$
2. $\int \cosh^{2} 3x\,dx$
3. $\int \cos^{4} x\,dx$
4. $\int \operatorname{senh}^{3} x\,dx$
5. $\int \operatorname{sen}^{2} x \cos^{3} x\,dx$
6. $\int \operatorname{senh}^{6} x \cosh^{3} x\,dx$
7. $\int \tan^{4} x\,dx$
8. $\int \cot^{5} x\,dx$
9. $\int \tanh^{4} x\,dx$
10. $\int \sec^{4} x \sqrt{\cot^{3} x}\,dx$
11. $\int \tanh^{6} x \operatorname{sech}^{4} x\,dx$
12. $\int \cos^{2} x \tan^{3} x\,dx$
13. $\int \operatorname{sen} 4x \cos 6x\,dx$
14. $\int \cos 2x \cos 7x\,dx$
15. $\int \operatorname{sen} x \operatorname{sen} 2x \operatorname{sen} 3x\,dx$
16. $\int \operatorname{sen}^{3} x \cos 3x\,dx$
17. $\int \operatorname{senh}^{2} x \cosh 5x\,dx$
18. $\int \cosh 3x \cosh x\,dx$
19. $\int \frac{1}{\sqrt{\operatorname{sen}^{3} x \cos^{5} x}}\,dx$
20. $\int \sqrt{\cot x \cos^{9} x}\,dx$
21. $\int \frac{1}{\operatorname{sen}^{2} x \cos^{4} x}\,dx$
22. $\int \frac{1}{\operatorname{sen}^{5} x \cos^{5} x}\,dx$
23. $\int \frac{\operatorname{senh} x}{\sqrt{\cosh 2x}}\,dx$
24. $\int \frac{1}{\operatorname{senh}^{2} x \cosh^{2} x}\,dx$

{{< details "Solución" >}}

Con un exponente impar se separa un factor y el resto se escribe con la otra
función. En la 5, con $u = \operatorname{sen} x$:

$$
\int \operatorname{sen}^2 x\,(1-\operatorname{sen}^2 x)\cos x\,dx = \int (u^2-u^4)\,du
$$

Con exponentes pares se usa el ángulo doble: $\cos^2 x = \frac{1+\cos 2x}{2}$ y
$\cosh^2 x = \frac{\cosh 2x+1}{2}$.

Cuando el integrando se puede escribir con $\tan x$ y $\sec^2 x$, conviene $t =
\tan x$. Así salen la 10, la 19, la 21 y la 22. En la 22:

$$
\int \frac{dx}{\operatorname{sen}^5 x \cos^5 x} = \int \frac{(1+t^2)^4}{t^5}\,dt
$$

Los productos con ángulos distintos se pasan a sumas. En la 13,
$\operatorname{sen} 4x\cos 6x = \frac{1}{2}(\operatorname{sen} 10x -
\operatorname{sen} 2x)$.

En la 10, la 19 y la 20 se toma $0 \lt x \lt \pi/2$.

1. $\frac{1}{3}\cos^{3} x - \cos x + C$
2. $\frac{x}{2} + \frac{1}{12}\operatorname{senh} 6x + C$
3. $\frac{3x}{8} + \frac{1}{4}\operatorname{sen} 2x +
   \frac{1}{32}\operatorname{sen} 4x + C$
4. $\frac{1}{3}\cosh^{3} x - \cosh x + C$
5. $\frac{1}{3}\operatorname{sen}^{3} x - \frac{1}{5}\operatorname{sen}^{5} x +
   C$
6. $\frac{1}{7}\operatorname{senh}^{7} x + \frac{1}{9}\operatorname{senh}^{9}
   x + C$
7. $\frac{1}{3}\tan^{3} x - \tan x + x + C$
8. $-\frac{1}{4}\cot^{4} x + \frac{1}{2}\cot^{2} x + \ln|\operatorname{sen} x| +
   C$
9. $x - \tanh x - \frac{1}{3}\tanh^{3} x + C$
10. $\frac{2}{3}\sqrt{\tan^{3} x} - 2\sqrt{\cot x} + C$
11. $\frac{1}{7}\tanh^{7} x - \frac{1}{9}\tanh^{9} x + C$
12. $\frac{1}{2}\cos^{2} x - \ln|\cos x| + C$
13. $\frac{1}{4}\cos 2x - \frac{1}{20}\cos 10x + C$
14. $\frac{1}{10}\operatorname{sen} 5x + \frac{1}{18}\operatorname{sen} 9x + C$
15. $\frac{1}{24}\cos 6x - \frac{1}{16}\cos 4x - \frac{1}{8}\cos 2x + C$
16. $\frac{3}{16}\cos 2x - \frac{3}{32}\cos 4x + \frac{1}{48}\cos 6x + C$
17. $\frac{1}{28}\operatorname{senh} 7x - \frac{1}{10}\operatorname{senh} 5x +
    \frac{1}{12}\operatorname{senh} 3x + C$
18. $\frac{1}{8}\operatorname{senh} 4x + \frac{1}{4}\operatorname{senh} 2x + C$
19. $\frac{2}{3}\sqrt{\tan^{3} x} - 2\sqrt{\cot x} + C$
20. $2\sqrt{\operatorname{sen} x} - \frac{4}{5}\sqrt{\operatorname{sen}^{5} x} +
    \frac{2}{9}\sqrt{\operatorname{sen}^{9} x} + C$
21. $\frac{1}{3}\tan^{3} x + 2\tan x - \cot x + C$
22. $\frac{1}{4}\tan^{4} x + 2\tan^{2} x + 6\ln|\tan x| - 2\cot^{2} x -
    \frac{1}{4}\cot^{4} x + C$
23. $\frac{1}{\sqrt{2}}\ln(\sqrt{2}\cosh x + \sqrt{\cosh 2x}) + C$
24. $-\coth x - \tanh x + C$

La 10 y la 19 tienen el mismo resultado porque son la misma integral:

$$
\frac{1}{\sqrt{\operatorname{sen}^3 x\cos^5 x}} = \frac{1}{\cos^4 x\sqrt{\tan^3 x}} = \sec^4 x\sqrt{\cot^3 x}
$$

{{< /details >}}

## Problema 2

Demuestre que, para $n \gt 1$:

$$
\int \tan^n ax\,dx = \frac{\tan^{n-1} ax}{(n-1)a} - \int \tan^{n-2} ax\,dx
$$

{{< details "Solución" >}}

Se separa un factor $\tan^2 ax = \sec^2 ax - 1$:

$$
\int \tan^n ax\,dx = \int \tan^{n-2} ax\,\sec^2 ax\,dx - \int \tan^{n-2} ax\,dx
$$

En la primera integral se toma $u = \tan ax$, con $du = a\sec^2 ax\,dx$:

$$
\int \tan^{n-2} ax\,\sec^2 ax\,dx = \frac{1}{a}\int u^{n-2}\,du = \frac{\tan^{n-1} ax}{(n-1)a}
$$

La división entre $n-1$ es posible porque $n \gt 1$. Al reemplazar queda la
fórmula pedida.

{{< /details >}}

## Problema 3

Si $I_n = \int \operatorname{sen}^n x\,dx$, con $n \in \mathbb{Z}^+$, demuestre
que

$$
I_n = -\frac{\cos x\,\operatorname{sen}^{n-1} x}{n} + \frac{n-1}{n}\,I_{n-2}
$$

Luego halle $I_4$ e $I_5$.

{{< details "Solución" >}}

Para $n \ge 2$ se integra por partes con $u = \operatorname{sen}^{n-1} x$ y
$dv = \operatorname{sen} x\,dx$:

$$
I_n = -\cos x\,\operatorname{sen}^{n-1} x + (n-1)\int \operatorname{sen}^{n-2} x\,\cos^2 x\,dx
$$

Como $\cos^2 x = 1 - \operatorname{sen}^2 x$, la última integral es $I_{n-2} -
I_n$:

$$
n\,I_n = -\cos x\,\operatorname{sen}^{n-1} x + (n-1)\,I_{n-2}
$$

Al dividir entre $n$ queda la fórmula. Para $n = 1$ el segundo término se anula
y queda $I_1 = -\cos x$, que también es correcto.

Con $I_0 = x$ se obtiene $I_2 = -\frac{1}{2}\operatorname{sen} x\cos x +
\frac{x}{2}$, y de ahí:

$$
I_4 = -\frac{1}{4}\cos x\,\operatorname{sen}^3 x - \frac{3}{8}\operatorname{sen} x\cos x + \frac{3x}{8} + C
$$

Con $I_1 = -\cos x$ se obtiene $I_3 = -\frac{1}{3}\cos x\,\operatorname{sen}^2
x - \frac{2}{3}\cos x$, y de ahí:

$$
I_5 = -\frac{1}{5}\cos x\,\operatorname{sen}^4 x - \frac{4}{15}\cos x\,\operatorname{sen}^2 x - \frac{8}{15}\cos x + C
$$

{{< /details >}}

## Problema 4

Integración por sustitución trigonométrica. Calcule:

1. $\int x^2\sqrt{4-x^2}\,dx$
2. $\int \frac{1}{x^2\sqrt{1+x^2}}\,dx$
3. $\int \frac{4x+5}{\sqrt{(x^2-2x+2)^3}}\,dx$
4. $\int \frac{1}{(x^2+1)\sqrt{1-x^2}}\,dx$
5. $\int \frac{2x-3}{\sqrt{(x^2+2x-3)^3}}\,dx$
6. $\int \frac{1}{(x+1)^3\sqrt{x^2+2x}}\,dx$
7. $\int \frac{2x^2-4x+4}{\sqrt{3+2x-x^2}}\,dx$
8. $\int \frac{x^2+3x}{(x-1)\sqrt{x^2-2x+10}}\,dx$
9. $\int \frac{x^3}{\sqrt{4-x^2}}\,dx$
10. $\int \frac{x^3(3+x^2)^2}{(1+x^2)^2}\,dx$
11. $\int \frac{\sqrt{x^2-4}}{x^4}\,dx$
12. $\int \frac{1}{(x^2-1)\sqrt{x^2-2}}\,dx$
13. $\int \frac{2x^2+1}{(x^2+4)^2}\,dx$
14. $\int \frac{3x\operatorname{arcsen} x}{\sqrt{(1-x^2)^5}}\,dx$
15. $\int \frac{x^2-3}{x\sqrt{x^4-4}}\,dx$
16. $\int \frac{1}{(9-x^2)^3}\,dx$

**Nota:** la hoja salta del número 13 al 15. Aquí la numeración es seguida, así
que las tres últimas son la 15, la 16 y la 17 de la hoja.

{{< details "Solución" >}}

La sustitución depende de la raíz:

- $\sqrt{a^2-x^2}$: $x = a\operatorname{sen}\theta$
- $\sqrt{a^2+x^2}$: $x = a\tan\theta$
- $\sqrt{x^2-a^2}$: $x = a\sec\theta$

Si el trinomio tiene término lineal, primero se completa el cuadrado. En la 3,
con $u = x-1$ y $u = \tan\theta$:

$$
\int \frac{4u+9}{\sqrt{(u^2+1)^3}}\,du = \int (4\operatorname{sen}\theta + 9\cos\theta)\,d\theta = -4\cos\theta + 9\operatorname{sen}\theta
$$

En la 4, con $x = \operatorname{sen}\theta$:

$$
\int \frac{d\theta}{1+\operatorname{sen}^2\theta} = \int \frac{\sec^2\theta}{1+2\tan^2\theta}\,d\theta = \frac{1}{\sqrt{2}}\arctan(\sqrt{2}\tan\theta)
$$

En la 10 basta $w = 1+x^2$. En la 14 se integra por partes con $u =
\operatorname{arcsen} x$, y en la 15 se toma $w = x^2$.

1. $2\operatorname{arcsen}\frac{x}{2} + \frac{x(x^2-2)\sqrt{4-x^2}}{4} + C$
2. $-\frac{\sqrt{1+x^2}}{x} + C$
3. $\frac{9x-13}{\sqrt{x^2-2x+2}} + C$
4. $\frac{1}{\sqrt{2}}\arctan\frac{\sqrt{2}x}{\sqrt{1-x^2}} + C$
5. $\frac{5x-3}{4\sqrt{x^2+2x-3}} + C$
6. $\frac{1}{2}\arctan\sqrt{x^2+2x} + \frac{\sqrt{x^2+2x}}{2(x+1)^2} + C$
7. $6\operatorname{arcsen}\frac{x-1}{2} - (x-1)\sqrt{3+2x-x^2} + C$
8. $\sqrt{x^2-2x+10} + 5\ln(x-1+\sqrt{x^2-2x+10}) -
   \frac{4}{3}\ln|\frac{3+\sqrt{x^2-2x+10}}{x-1}| + C$
9. $-\frac{(x^2+8)\sqrt{4-x^2}}{3} + C$
10. $\frac{x^4}{4} + 2x^2 + \frac{2}{1+x^2} + C$
11. $\frac{\sqrt{(x^2-4)^3}}{12x^3} + C$
12. $-\arctan\frac{x}{\sqrt{x^2-2}} + C$
13. $\frac{9}{16}\arctan\frac{x}{2} - \frac{7x}{8(x^2+4)} + C$
14. $\frac{\operatorname{arcsen} x}{\sqrt{(1-x^2)^3}} - \frac{x}{2(1-x^2)} -
    \frac{1}{4}\ln\frac{1+x}{1-x} + C$
15. $\frac{1}{2}\ln(x^2+\sqrt{x^4-4}) -
    \frac{3}{4}\arctan\frac{\sqrt{x^4-4}}{2} + C$
16. $\frac{x}{36(9-x^2)^2} + \frac{x}{216(9-x^2)} +
    \frac{1}{1296}\ln|\frac{3+x}{3-x}| + C$

{{< /details >}}

## Problema 5

Use la sustitución hiperbólica $x = a\operatorname{senh} t$ para demostrar:

$$
\int \frac{dx}{\sqrt{x^2+a^2}} = \operatorname{arcsenh}\left(\frac{x}{a}\right) + C
$$

{{< details "Solución" >}}

Se toma $a \gt 0$. Si $x = a\operatorname{senh} t$, entonces $dx = a\cosh t\,dt$
y

$$
\sqrt{x^2+a^2} = a\sqrt{\operatorname{senh}^2 t+1} = a\cosh t
$$

La raíz no necesita valor absoluto porque $\cosh t \gt 0$. Entonces:

$$
\int \frac{dx}{\sqrt{x^2+a^2}} = \int \frac{a\cosh t}{a\cosh t}\,dt = t + C
$$

Como $\operatorname{senh} t = \frac{x}{a}$, se tiene $t =
\operatorname{arcsenh}\frac{x}{a}$.

{{< /details >}}

## Problema 6

Calcule la siguiente integral, con $a \gt 0$:

$$
\int \frac{x^2}{\sqrt{(x^2+a^2)^3}}\,dx
$$

a) Por sustitución trigonométrica.

b) Por sustitución hiperbólica.

{{< details "Solución" >}}

**a)** Con $x = a\tan\theta$ se tiene $dx = a\sec^2\theta\,d\theta$ y
$\sqrt{x^2+a^2} = a\sec\theta$:

$$
\int \frac{a^2\tan^2\theta}{a^3\sec^3\theta}\,a\sec^2\theta\,d\theta = \int \frac{\tan^2\theta}{\sec\theta}\,d\theta = \int (\sec\theta - \cos\theta)\,d\theta
$$

El resultado es $\ln|\sec\theta+\tan\theta| - \operatorname{sen}\theta$. Al
volver a $x$, la constante $-\ln a$ se junta con $C$:

$$
\ln\left(x+\sqrt{x^2+a^2}\right) - \frac{x}{\sqrt{x^2+a^2}} + C
$$

**b)** Con $x = a\operatorname{senh} t$ se tiene $dx = a\cosh t\,dt$ y
$\sqrt{x^2+a^2} = a\cosh t$:

$$
\int \frac{a^2\operatorname{senh}^2 t}{a^3\cosh^3 t}\,a\cosh t\,dt = \int \tanh^2 t\,dt = t - \tanh t + C
$$

En términos de $x$:

$$
\operatorname{arcsenh}\frac{x}{a} - \frac{x}{\sqrt{x^2+a^2}} + C
$$

Los dos resultados coinciden, porque $\operatorname{arcsenh}\frac{x}{a} =
\ln\left(x+\sqrt{x^2+a^2}\right) - \ln a$.

{{< /details >}}

## Problema 7

Integración de funciones racionales de seno y coseno. Calcule:

1. $\int \frac{1}{4+3\cos x}\,dx$
2. $\int \frac{1}{8-4\operatorname{sen} x+7\cos x}\,dx$
3. $\int \frac{\operatorname{sen} x}{1-\operatorname{sen} x}\,dx$
4. $\int \frac{\operatorname{sen}^{2} x}{1+\cos^{2} x}\,dx$
5. $\int \frac{1}{\operatorname{sen}^{2} 4x+\tan^{2} 4x}\,dx$
6. $\int \frac{\operatorname{sen} 2x}{\operatorname{sen}^{4} x+\cos^{4} x}\,dx$
7. $\int \frac{3\operatorname{sen} x+2\cos x}{2\operatorname{sen} x+3\cos
   x}\,dx$
8. $\int \frac{1+\tan x}{1-\tan x}\,dx$
9. $\int \frac{1}{1+3\cos^{2} x}\,dx$
10. $\int \frac{1}{3\operatorname{sen}^{2} x+5\cos^{2} x}\,dx$
11. $\int \frac{1}{\operatorname{sen}^{2} x+3\operatorname{sen} x\cos x-\cos^{2}
    x}\,dx$
12. $\int \frac{1}{\operatorname{sen}^{2} x-5\operatorname{sen} x\cos x}\,dx$
13. $\int \frac{1}{6-5\operatorname{sen} x+\operatorname{sen}^{2} x}\,dx$
14. $\int \frac{1-\operatorname{sen} x-\cos x}{1+\operatorname{sen} x-\cos
    x}\,dx$
15. $\int \frac{1+\tan x}{2\operatorname{sen} x\cos x}\,dx$
16. $\int \frac{\operatorname{sen} x\tan x}{\operatorname{sen}^{3} x-\cos^{3}
    x}\,dx$
17. $\int \frac{\operatorname{sen}^{4} x+\cos^{4} x}{\operatorname{sen}^{2}
    x-\cos^{2} x}\,dx$
18. $\int \frac{\operatorname{sen}^{2} x-2\cos^{2} x}{3-\cos^{2} x}\,dx$
19. $\int \frac{1}{\cos^{2} x+2\operatorname{sen} x\cos
    x+2\operatorname{sen}^{2} x}\,dx$
20. $\int \frac{\operatorname{sen}^{2} x}{a+b\cos^{2} x}\,dx$

{{< details "Solución" >}}

La sustitución general es $t = \tan\frac{x}{2}$:

$$
\operatorname{sen} x = \frac{2t}{1+t^2}, \qquad \cos x = \frac{1-t^2}{1+t^2}, \qquad dx = \frac{2\,dt}{1+t^2}
$$

En la 1, por ejemplo:

$$
\int \frac{dx}{4+3\cos x} = \int \frac{2\,dt}{t^2+7}
$$

Si el integrando no cambia al reemplazar $\operatorname{sen} x$ y $\cos x$ por
sus opuestos, conviene $t = \tan x$:

$$
\operatorname{sen}^2 x = \frac{t^2}{1+t^2}, \qquad \cos^2 x = \frac{1}{1+t^2}, \qquad dx = \frac{dt}{1+t^2}
$$

En la 16, por ejemplo:

$$
\int \frac{\operatorname{sen} x\tan x}{\operatorname{sen}^3 x-\cos^3 x}\,dx = \int \frac{t^2}{t^3-1}\,dt
$$

En la 7 se escribe el numerador como una combinación del denominador y de su
derivada:

$$
3\operatorname{sen} x+2\cos x = \frac{12}{13}(2\operatorname{sen} x+3\cos x) - \frac{5}{13}(2\cos x-3\operatorname{sen} x)
$$

En la 13 se separa en fracciones parciales antes de sustituir:

$$
\frac{1}{(2-\operatorname{sen} x)(3-\operatorname{sen} x)} = \frac{1}{2-\operatorname{sen} x} - \frac{1}{3-\operatorname{sen} x}
$$

1. $\frac{2}{\sqrt{7}}\arctan(\frac{1}{\sqrt{7}}\tan\frac{x}{2}) + C$
2. $\ln|\frac{\tan\frac{x}{2}-5}{\tan\frac{x}{2}-3}| + C$
3. $\tan x + \sec x - x + C$
4. $\sqrt{2}\arctan(\frac{1}{\sqrt{2}}\tan x) - x + C$
5. $-\frac{1}{8}\cot 4x - \frac{\sqrt{2}}{16}\arctan(\frac{1}{\sqrt{2}}\tan
   4x) + C$
6. $-\arctan(\cos 2x) + C$
7. $\frac{12x}{13} - \frac{5}{13}\ln|2\operatorname{sen} x+3\cos x| + C$
8. $-\ln|\cos x-\operatorname{sen} x| + C$
9. $\frac{1}{2}\arctan(\frac{1}{2}\tan x) + C$
10. $\frac{1}{\sqrt{15}}\arctan(\sqrt{\frac{3}{5}}\tan x) + C$
11. $\frac{1}{\sqrt{13}}\ln|\frac{2\tan x+3-\sqrt{13}}{2\tan x+3+\sqrt{13}}| +
    C$
12. $\frac{1}{5}\ln|1-5\cot x| + C$
13. $\frac{2}{\sqrt{3}}\arctan\frac{2\tan\frac{x}{2}-1}{\sqrt{3}} -
    \frac{1}{\sqrt{2}}\arctan\frac{3\tan\frac{x}{2}-1}{2\sqrt{2}} + C$
14. $-\ln(1+\operatorname{sen} x) + C$
15. $\frac{1}{2}\ln|\tan x| + \frac{1}{2}\tan x + C$
16. $\frac{1}{3}\ln|\tan^{3} x-1| + C$
17. $-\frac{1}{4}\ln|\sec 2x+\tan 2x| - \frac{1}{4}\operatorname{sen} 2x + C$
18. $3x - \frac{8}{\sqrt{6}}\arctan(\sqrt{\frac{3}{2}}\tan x) + C$
19. $\arctan(1+2\tan x) + C$
20. $\frac{1}{b}\sqrt{\frac{a+b}{a}}\arctan(\sqrt{\frac{a}{a+b}}\tan x) -
    \frac{x}{b} + C$

En la 20 se supone $a \gt 0$, $a+b \gt 0$ y $b \ne 0$. Las respuestas con $\tan
x$ o $\tan\frac{x}{2}$ valen en cada intervalo donde esa tangente existe.

{{< /details >}}
