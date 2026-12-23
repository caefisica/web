---
title: "Cálculo II: práctica dirigida 11, 2018-II"
layout: "exam"
exam: "Práctica dirigida 11"
semester: "2018-II"
original: "https://drive.google.com/file/d/1O8wv8N6we-dfi7BRcTy4s9RJpWwNl9nA/view"
date: 2026-12-22
draft: false
math: true
---

Tema: centro de gravedad de una región plana. Teorema de Pappus para volúmenes.

## Problema 1

Un conjunto de masas de 2, 3, 5 y 7 kg están situadas sobre el eje $x$ en los
puntos de abscisas $-5$, $-11$, $-2$ y $12$ cm, respectivamente. Halle el centro
de masa del sistema.

{{< details "Solución" >}}

$$
\bar{x} = \frac{2(-5) + 3(-11) + 5(-2) + 7(12)}{2+3+5+7} = \frac{31}{17} \approx 1{,}82\ \text{cm}
$$

{{< /details >}}

## Problema 2

Halle el centro de masa de un conjunto de masas de 5, 10, 15 y 20 kg situadas
sobre el eje $y$ en los puntos cuyas ordenadas son $-3$, $-2$, $0$ y $5$ cm,
respectivamente.

{{< details "Solución" >}}

$$
\bar{y} = \frac{5(-3) + 10(-2) + 15(0) + 20(5)}{5+10+15+20} = \frac{65}{50} = 1{,}3\ \text{cm}
$$

{{< /details >}}

## Problema 3

Cuatro partículas están en los puntos $P_1(-4; -1)$, $P_2(1; 5)$, $P_3(4; 3)$,
$P_4(9; 0)$ y sus masas son $m_1 = 1$ kg, $m_2 = 2$ kg, $m_3 = 3$ kg y $m_4 = 5$
kg, respectivamente. Determine el centro de gravedad del sistema formado por
dichas partículas.

{{< details "Solución" >}}

La masa total es 11 kg.

$$
\bar{x} = \frac{-4 + 2 + 12 + 45}{11} = 5, \qquad \bar{y} = \frac{-1 + 10 + 9 + 0}{11} = \frac{18}{11}
$$

El centro de gravedad es $\left(5; \frac{18}{11}\right)$.

{{< /details >}}

## Problema 4

Dos partículas están situadas en los puntos $P_1(5; -3)$ y $P_2(1; n)$, y sus
masas son $m_1 = 11$ kg y $m_2 = 2$ kg, respectivamente. Se sabe que $(\bar{x};
\bar{y})$ es su centro de gravedad y que $\bar{y} = 2\bar{x}$. Calcule la
ordenada de la partícula $P_2$.

{{< details "Solución" >}}

$$
\bar{x} = \frac{55+2}{13} = \frac{57}{13}, \qquad \bar{y} = \frac{-33+2n}{13}
$$

La condición $\bar{y} = 2\bar{x}$ da $-33 + 2n = 114$. Entonces $n =
\frac{147}{2} = 73{,}5$.

{{< /details >}}

## Problema 5

Dos partículas están situadas en $P_1(a; 5)$ y $P_2(14{,}5; -b)$, con masas
$m_1 = a$ kg y $m_2 = 2$ kg, respectivamente. Halle el valor de $a + b$ si se
cumple además que $\bar{x} = 2\bar{y} - \frac{b^2}{a+2}$.

{{< details "Solución" >}}

$$
\bar{x} = \frac{a^2+29}{a+2}, \qquad \bar{y} = \frac{5a-2b}{a+2}
$$

Se reemplaza en la condición y se multiplica por $a + 2$:

$$
a^2 + 29 = 10a - 4b - b^2 \quad\Rightarrow\quad (a-5)^2 + (b+2)^2 = 0
$$

Una suma de cuadrados es cero solo si los dos son cero. Entonces $a = 5$, $b =
-2$ y $a + b = 3$.

{{< /details >}}

## Problema 6

Sea el triángulo de la figura. Pruebe que $\bar{y} = \frac{h}{3}$.

{{< svg src="triangulo.typ" alt="Triángulo de vértices (0; 0), (b; 0) y (c; h). La base está sobre el eje x y la altura h cae en x igual a c." >}}

{{< details "Solución" >}}

A la altura $y$, el ancho del triángulo es proporcional a la distancia al
vértice superior: $w(y) = b\left(1 - \frac{y}{h}\right)$. El área es $A =
\frac{bh}{2}$. Entonces

$$
\bar{y} = \frac{1}{A}\int_0^h y\,b\left(1-\frac{y}{h}\right)dy = \frac{2}{bh} \cdot b\left(\frac{h^2}{2}-\frac{h^2}{3}\right) = \frac{h}{3}
$$

{{< /details >}}

## Problema 7

Encuentre el centro de gravedad de las láminas homogéneas de densidad $\rho$
mostradas.

{{< svg src="laminas.typ" alt="Dos láminas. La primera está formada por tres rectángulos: R1, de 14 por 6, arriba a la derecha; R2, de 20 por 12, en el centro y apoyado en el eje y; y R3, de 8 por 6, abajo a la derecha y apoyado en el eje x. La altura total es 24. La segunda tiene vértices en (0; 0), (18; 9), (18; 13), (9; 13), (9; 9) y (0; 9)." >}}

{{< details "Solución" >}}

La densidad es constante, así que se cancela y basta trabajar con áreas.

**Primera lámina.** El ancho total es $12 + 8 = 20$ y la altura de $R_3$ es
$24 - 6 - 12 = 6$.

| Parte | Área | Centro     |
| ----- | ---- | ---------- |
| $R_1$ | 84   | $(13; 21)$ |
| $R_2$ | 240  | $(10; 12)$ |
| $R_3$ | 48   | $(16; 3)$  |

$$
\bar{x} = \frac{1092 + 2400 + 768}{372} = \frac{355}{31} \approx 11{,}45
$$

$$
\bar{y} = \frac{1764 + 2880 + 144}{372} = \frac{399}{31} \approx 12{,}87
$$

**Segunda lámina.** Se separa en un triángulo de vértices $(0; 0)$, $(0; 9)$ y
$(18; 9)$, y un rectángulo de 9 por 4.

| Parte      | Área | Centro         |
| ---------- | ---- | -------------- |
| Triángulo  | 81   | $(6; 6)$       |
| Rectángulo | 36   | $(13{,}5; 11)$ |

$$
\bar{x} = \frac{486 + 486}{117} = \frac{108}{13} \approx 8{,}31
$$

$$
\bar{y} = \frac{486 + 396}{117} = \frac{98}{13} \approx 7{,}54
$$

{{< /details >}}

## Problema 8

Encuentre el centro de gravedad de la región acotada por las curvas $y = x^2$,
$y = 5x$ en el primer cuadrante.

{{< details "Solución" >}}

Las curvas se cortan en $x = 0$ y $x = 5$. El área es $A = \int_0^5
(5x-x^2)\,dx = \frac{125}{6}$.

$$
\bar{x} = \frac{1}{A}\int_0^5 x(5x-x^2)\,dx = \frac{5}{2}
$$

$$
\bar{y} = \frac{1}{2A}\int_0^5 (25x^2-x^4)\,dx = 10
$$

El centro de gravedad es $\left(\frac{5}{2}; 10\right)$.

{{< /details >}}

## Problema 9

Encuentre el centro de gravedad de la región acotada por las curvas $y = x^3$,
$y = 4x$ en el primer cuadrante.

{{< details "Solución" >}}

Las curvas se cortan en $x = 0$ y $x = 2$. El área es $A = \int_0^2
(4x-x^3)\,dx = 4$.

$$
\bar{x} = \frac{1}{4}\int_0^2 x(4x-x^3)\,dx = \frac{16}{15}
$$

$$
\bar{y} = \frac{1}{8}\int_0^2 (16x^2-x^6)\,dx = \frac{64}{21}
$$

El centro de gravedad es $\left(\frac{16}{15}; \frac{64}{21}\right)$.

{{< /details >}}

## Problema 10

Halle el centroide de la región limitada por las curvas $x^2 = 8y$, $x^2 = 24 -
16y$.

{{< details "Solución" >}}

Las curvas se cortan en $y = 1$, $x = \pm 2\sqrt{2}$. Por simetría, $\bar{x} =
0$. El área es

$$
A = \int_{-2\sqrt{2}}^{2\sqrt{2}} \left(\frac{24-x^2}{16} - \frac{x^2}{8}\right)dx = 4\sqrt{2}
$$

La ordenada es

$$
\bar{y} = \frac{1}{2A}\int_{-2\sqrt{2}}^{2\sqrt{2}} \left[\frac{(24-x^2)^2}{256} - \frac{x^4}{64}\right]dx = \frac{4}{5}
$$

El centroide es $\left(0; \frac{4}{5}\right)$.

{{< /details >}}

## Problema 11

Encuentre el centro de gravedad de la región limitada por las curvas $y = \ln
x$, $y = 4$, $y = 4 - x^2$ (en el primer cuadrante).

{{< details "Solución" >}}

Las curvas $y = 4 - x^2$ y $y = \ln x$ se cortan en $x = p$, donde $4 - p^2 =
\ln p$. Por aproximación, $p \approx 1{,}8411$. La región está debajo de $y =
4$. Su borde inferior es la parábola para $0 \le x \le p$ y el logaritmo para $p
\le x \le e^4$.

$$
A = \int_0^p x^2\,dx + \int_p^{e^4} (4-\ln x)\,dx = e^4 - p - \frac{2p^3}{3} \approx 48{,}60
$$

$$
\bar{x} = \frac{1}{A}\left[\int_0^p x^3\,dx + \int_p^{e^4} x(4-\ln x)\,dx\right] \approx 15{,}26
$$

$$
\bar{y} = \frac{1}{2A}\left[\int_0^p \left(16-(4-x^2)^2\right)dx + \int_p^{e^4} \left(16-\ln^2 x\right)dx\right] \approx 3{,}22
$$

{{< /details >}}

## Problema 12

Encuentre el centro de gravedad de la región limitada por $\sqrt{x} + \sqrt{y} =
3$, $y = 0$, $x = 0$.

{{< details "Solución" >}}

La región va de $x = 0$ a $x = 9$, con $y = (3-\sqrt{x})^2$. El área es

$$
A = \int_0^9 (9 - 6\sqrt{x} + x)\,dx = \frac{27}{2}
$$

$$
\bar{x} = \frac{2}{27}\int_0^9 (9x - 6x^{3/2} + x^2)\,dx = \frac{2}{27} \cdot \frac{243}{10} = \frac{9}{5}
$$

La región es simétrica respecto a $y = x$. El centro de gravedad es
$\left(\frac{9}{5}; \frac{9}{5}\right)$.

{{< /details >}}

## Problema 13

Calcule el centroide de la región encerrada por $\frac{x^2}{a^2} +
\frac{y^2}{b^2} = 1$ (en el primer cuadrante).

{{< details "Solución" >}}

El área del cuarto de elipse es $A = \frac{\pi ab}{4}$. Con $y =
\frac{b}{a}\sqrt{a^2-x^2}$,

$$
\bar{x} = \frac{1}{A}\int_0^a \frac{b}{a}\,x\sqrt{a^2-x^2}\,dx = \frac{4}{\pi ab} \cdot \frac{a^2b}{3} = \frac{4a}{3\pi}
$$

$$
\bar{y} = \frac{1}{2A}\int_0^a \frac{b^2}{a^2}(a^2-x^2)\,dx = \frac{2}{\pi ab} \cdot \frac{2ab^2}{3} = \frac{4b}{3\pi}
$$

{{< /details >}}

## Problema 14

Calcule el centro de gravedad de la región que está limitada por los ejes
coordenados y por $x^{2/3} + y^{2/3} = \sqrt[3]{25}$.

{{< details "Solución" >}}

Como $\sqrt[3]{25} = 5^{2/3}$, es una astroide con $a = 5$. La región es la del
primer cuadrante. Con $x = a\cos^3 t$, $y = a\operatorname{sen}^3 t$, el área es

$$
A = 3a^2\int_0^{\pi/2} \operatorname{sen}^4 t\cos^2 t\,dt = \frac{3\pi a^2}{32}
$$

$$
\bar{x} = \frac{1}{A} \cdot 3a^3\int_0^{\pi/2} \operatorname{sen}^4 t\cos^5 t\,dt = \frac{32}{3\pi a^2} \cdot \frac{8a^3}{105} = \frac{256a}{315\pi}
$$

Con $a = 5$ y por simetría, $\bar{x} = \bar{y} = \frac{256}{63\pi} \approx
1{,}293$.

{{< /details >}}

## Problema 15

Determine el centroide de la región plana limitada por las curvas $y = f(x)$,
$y = -x^2$, $x = -1$, $x = 2$, donde:

$$
f(x) = \begin{cases} 1 - x, & x \le 0 \\ x^2 + 1, & x \gt 0 \end{cases}
$$

{{< details "Solución" >}}

El área es

$$
A = \int_{-1}^0 (1-x+x^2)\,dx + \int_0^2 (2x^2+1)\,dx = \frac{11}{6} + \frac{22}{3} = \frac{55}{6}
$$

Los momentos son

$$
\int_{-1}^0 x(1-x+x^2)\,dx + \int_0^2 x(2x^2+1)\,dx = -\frac{13}{12} + 10 = \frac{107}{12}
$$

$$
\frac{1}{2}\int_{-1}^0 \left[(1-x)^2-x^4\right]dx + \frac{1}{2}\int_0^2 \left[(x^2+1)^2-x^4\right]dx = \frac{16}{15} + \frac{11}{3} = \frac{71}{15}
$$

El centroide es $\left(\frac{107}{110}; \frac{142}{275}\right) \approx (0{,}973;
0{,}516)$.

{{< /details >}}

## Problema 16

Halle el centroide de la región limitada por el eje de las ordenadas y las
curvas definidas por $y = \operatorname{sen} x - \cos x$, $y =
\operatorname{sen} x + \cos x$, con $x \in \left[0; \frac{\pi}{2}\right]$.

{{< details "Solución" >}}

La distancia entre las curvas es $2\cos x$. El área es $A = \int_0^{\pi/2} 2\cos
x\,dx = 2$.

$$
\bar{x} = \frac{1}{2}\int_0^{\pi/2} 2x\cos x\,dx = \frac{\pi}{2} - 1
$$

La diferencia de cuadrados es $(\operatorname{sen} x + \cos x)^2 -
(\operatorname{sen} x - \cos x)^2 = 4\operatorname{sen} x\cos x$, y

$$
\bar{y} = \frac{1}{4}\int_0^{\pi/2} 4\operatorname{sen} x\cos x\,dx = \frac{1}{2}
$$

El centroide es $\left(\frac{\pi}{2} - 1; \frac{1}{2}\right)$.

{{< /details >}}

## Problema 17

Use el teorema de Pappus para demostrar que el volumen del sólido obtenido
mediante la rotación de la región $R$ limitada por $y = \operatorname{sen} x$,
$x = 0$, $y = 0$, $x = \pi$ alrededor del eje de las ordenadas es $2\pi^2$.

{{< details "Solución" >}}

El área es $A = \int_0^\pi \operatorname{sen} x\,dx = 2$. La región es simétrica
respecto a la recta $x = \frac{\pi}{2}$, así que $\bar{x} = \frac{\pi}{2}$. Por
el teorema de Pappus,

$$
V = 2\pi\bar{x}A = 2\pi \cdot \frac{\pi}{2} \cdot 2 = 2\pi^2
$$

{{< /details >}}

## Problema 18

Use el teorema de Pappus y la conocida fórmula del volumen de una esfera para
encontrar el centroide de una región semicircular de radio $a$.

{{< details "Solución" >}}

Al girar el semicírculo alrededor de su diámetro se obtiene una esfera de radio
$a$. Si $\bar{y}$ es la distancia del centroide al diámetro,

$$
\frac{4}{3}\pi a^3 = 2\pi\bar{y} \cdot \frac{\pi a^2}{2} \quad\Rightarrow\quad \bar{y} = \frac{4a}{3\pi}
$$

Por simetría, el centroide está sobre el radio perpendicular al diámetro.

{{< /details >}}

## Problema 19

Mediante el teorema de Pappus, halle el volumen del sólido generado por la
revolución de un rectángulo cuyos lados miden $a$ y $b$ ($a \gt b \gt 0$),
alrededor de un eje que pase por su vértice y sea perpendicular a la diagonal.

{{< details "Solución" >}}

El centroide está en el punto medio de la diagonal. El eje es perpendicular a la
diagonal en un extremo, así que la distancia es media diagonal,
$\frac{1}{2}\sqrt{a^2+b^2}$. El eje no corta el interior del rectángulo, y el
teorema se puede aplicar:

$$
V = 2\pi \cdot \frac{\sqrt{a^2+b^2}}{2} \cdot ab = \pi ab\sqrt{a^2+b^2}
$$

{{< /details >}}

## Problema 20

Halle el centro de gravedad de la figura limitada por los ejes de coordenadas y
la parábola $\sqrt{x} + \sqrt{y} = \sqrt{a}$.

{{< details "Solución" >}}

Es el [problema 12](#problema-12) con $a$ en lugar de 9. Con $y =
(\sqrt{a}-\sqrt{x})^2$,

$$
A = \int_0^a (a - 2\sqrt{ax} + x)\,dx = \frac{a^2}{6}
$$

$$
\bar{x} = \frac{6}{a^2}\int_0^a x(a - 2\sqrt{ax} + x)\,dx = \frac{6}{a^2} \cdot \frac{a^3}{30} = \frac{a}{5}
$$

Por simetría, el centro de gravedad es $\left(\frac{a}{5}; \frac{a}{5}\right)$.

{{< /details >}}

## Problema 21

El centro de gravedad $(\bar{x}; \bar{y})$ del arco de una curva (homogénea)
cuya ecuación es $y = f(x)$, con $x \in [a; b]$, donde $f$ es una función con
derivada continua en $[a; b]$, está dado por:

$$
\bar{x} = \frac{\int_a^b x\sqrt{1+[f'(x)]^2}\,dx}{\int_a^b \sqrt{1+[f'(x)]^2}\,dx}, \qquad \bar{y} = \frac{\int_a^b f(x)\sqrt{1+[f'(x)]^2}\,dx}{\int_a^b \sqrt{1+[f'(x)]^2}\,dx}
$$

Usando esas fórmulas, determine el centro de gravedad de la curva cuya ecuación
es $y = \sqrt{a^2-x^2}$.

{{< details "Solución" >}}

Es la semicircunferencia de radio $a$, con $x \in [-a; a]$. Aquí

$$
\sqrt{1+[f'(x)]^2} = \frac{a}{\sqrt{a^2-x^2}}
$$

La derivada no existe en $x = \pm a$, pero las integrales impropias convergen.
El denominador es la longitud del arco, $\pi a$. El numerador de $\bar{x}$ es
cero, porque el integrando es impar. El de $\bar{y}$ es

$$
\int_{-a}^a \sqrt{a^2-x^2} \cdot \frac{a}{\sqrt{a^2-x^2}}\,dx = 2a^2
$$

El centro de gravedad es $\left(0; \frac{2a}{\pi}\right)$.

{{< /details >}}

## Problema 22

Sabiendo que el volumen del sólido generado al rotar la astroide $x^{2/3} +
y^{2/3} = a^{2/3}$ alrededor del eje de las abscisas es $V = \frac{32\pi
a^3}{105}$, y que el área encerrada por esta curva es $A = \frac{3\pi a^2}{8}$,
halle el centroide de la región encerrada por la astroide en el primer
cuadrante.

{{< details "Solución" >}}

La región del primer cuadrante tiene área $\frac{A}{4} = \frac{3\pi a^2}{32}$ y
genera la mitad del sólido, $\frac{V}{2} = \frac{16\pi a^3}{105}$. Por el
teorema de Pappus,

$$
\frac{16\pi a^3}{105} = 2\pi\bar{y} \cdot \frac{3\pi a^2}{32} \quad\Rightarrow\quad \bar{y} = \frac{256a}{315\pi}
$$

La región es simétrica respecto a $y = x$. El centroide es
$\left(\frac{256a}{315\pi}; \frac{256a}{315\pi}\right)$.

{{< /details >}}
