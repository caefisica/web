---
title: "Cálculo II: práctica dirigida 9, 2018-II"
layout: "exam"
exam: "Práctica dirigida 9"
semester: "2018-II"
original: "https://drive.google.com/file/d/1wxhsQZdEOdbV8LmffCgEqnPU3ZgV8bFm/view"
date: 2026-12-22
draft: false
math: true
---

Temas: cálculo de áreas de regiones planas y volúmenes de sólidos de revolución.

## Problema 1

**Área de regiones planas.** Resuelva:

1. Calcular el área de la región plana limitada por las curvas: $x^2+y=4x$,
   $y+5x=2x^2$.
2. Calcular el área de la región limitada por las curvas $y=-x^2$, $x+y+2=0$.
3. Hallar el área de la región $D$ acotada por la curva $y^2=16x^2-x^4$.
4. Hallar el área de la región $D$ limitada por las gráficas de las rectas
   $3x+5y-23=0$, $5x-2y-28=0$, $2x-7y+26=0$.
5. Hallar el área de la región plana limitada por las curvas: $y=x^2$; $x^2=2y$;
   $y=2x$.
6. Calcular el área de la región plana limitada por: $y^2=x+3$; $x+2y=0$;
   $x-2y=0$; $y\ge 0$.
7. Calcular el área de la región acotada por la curva $|x|^3-y+1=0$ y la recta
   $y=0$.
8. Hallar el área de la región $D$ limitada por $y=G(x)=x^3-6x^2+8x$ y el eje
   $X$.
9. Hallar el área de la región $D$ limitada por $y=G(x)=6x-x^2$,
   $y=F(x)=x^2-2x$.
10. Calcular el área de la región acotada por las gráficas de las curvas
    $x=y^3-2y^2-5y+6$, $x=-y^3+2y^2+5y-6$.
11. Hallar el área de la región $D$ acotada por la gráfica de $y=x^4-2x^2+2$ y
    las rectas $x=-2$ y $x=3$.
12. Hallar el área de la región $D$ acotada por la gráfica $y=|20x+x^2-x^3|$,
    $y=0$.
13. Hallar el área de la región $U$ limitada por la curva $y^2=4x^4+x^5$.
14. Encuentre el área de la región en forma de media luna acotada por arcos de
    círculos de radio $r$ y $R$ (vea la figura adjunta).

{{< img src="luna.png" alt="Un círculo de radio R y otro menor de radio r, con el centro más arriba. El diámetro horizontal del círculo menor es una cuerda del mayor. Está sombreada la parte del círculo menor que queda fuera del mayor." >}}

**Nota:** en la 7 la curva es $y=|x|^3+1$, que nunca baja de 1 y no corta a la
recta $y=0$. Con esos datos no hay región acotada. En la 11 falta un borde; se
toma el eje $X$.

{{< details "Solución" >}}

1. Las curvas se cortan en $x=0$ y $x=3$: $\int_0^3 (9x-3x^2)\,dx=\frac{27}{2}$
2. Se cortan en $x=-1$ y $x=2$: $\int_{-1}^2 (x+2-x^2)\,dx=\frac{9}{2}$
3. Por simetría: $4\int_0^4 x\sqrt{16-x^2}\,dx=\frac{256}{3}$
4. Los vértices son $(6,1)$, $(1,4)$ y $(8,6)$. El área del triángulo es
   $\frac{31}{2}$.
5. $\int_0^2 (x^2-\frac{x^2}{2})\,dx$ ${}+\int_2^4 (2x-\frac{x^2}{2})\,dx$
   ${}=\frac{4}{3}+\frac{8}{3}=4$
6. $\int_0^1 4y\,dy$ ${}+\int_1^3 (2y-y^2+3)\,dy$
   ${}=2+\frac{16}{3}=\frac{22}{3}$
7. No hay región acotada. Si la curva fuera $|x|^3+y-1=0$, el área sería
   $2\int_0^1 (1-x^3)\,dx=\frac{3}{2}$.
8. Los cortes con el eje son 0, 2 y 4. Las dos partes miden 4 cada una: el área
   es 8.
9. Se cortan en $x=0$ y $x=4$: $\int_0^4 (8x-2x^2)\,dx=\frac{64}{3}$
10. Ver abajo: $\frac{253}{6}$
11. La función es siempre positiva: $\int_{-2}^3 (x^4-2x^2+2)\,dx=\frac{125}{3}$
12. Los cortes con el eje son $-4$, 0 y 5. Las partes miden $\frac{224}{3}$ y
    $\frac{1625}{12}$: el área es $\frac{2521}{12}$.
13. El lazo va de $x=-4$ a $x=0$: $2\int_{-4}^0
    x^2\sqrt{4+x}\,dx=\frac{4096}{105}$
14. Ver abajo.

**Ejercicio 10.** Las curvas son $x=g(y)$ y $x=-g(y)$, con:

$$
g(y)=y^3-2y^2-5y+6=(y+2)(y-1)(y-3)
$$

Se cortan en $y=-2$, $y=1$ y $y=3$, y $g$ cambia de signo en $y=1$:

$$
2\int_{-2}^1 g(y)\,dy-2\int_1^3 g(y)\,dy=2\left(\frac{63}{4}+\frac{16}{3}\right)=\frac{253}{6}
$$

**Ejercicio 14.** Según la figura, la cuerda común es el diámetro del círculo
menor y mide $2r$. La luna es el semicírculo de radio $r$ menos el segmento
circular que esa cuerda corta en el círculo mayor.

El segmento es un sector de ángulo $2\operatorname{arcsen}\frac{r}{R}$ menos un
triángulo de base $2r$ y altura $\sqrt{R^2-r^2}$:

$$
A=\frac{\pi r^2}{2}-\left(R^2\operatorname{arcsen}\frac{r}{R}-r\sqrt{R^2-r^2}\right)
$$

{{< /details >}}

## Problema 2

**Volúmenes de sólidos de revolución.** Resuelva:

1. Hallar el volumen del sólido que se obtiene al hacer rotar la región plana
   limitada por $y^2=4x$, $x=4$ alrededor de la recta $x=4$.
2. Hallar el volumen del sólido generado por la rotación de la región $D$ en el
   primer cuadrante, acotado por $y^2=8x$ y la recta $x=8$, cuando esta gira
   alrededor del eje $X$.
3. Calcular el volumen del sólido generado por la rotación de la región plana
   limitada por $y=x^2$; $y=2x-1$; $y=x+2$, alrededor del eje $Y$.
4. Calcular el volumen del sólido que se obtiene al hacer girar la región plana
   limitada por las parábolas: $x=y^2-4$; $x=2y-y^2$ alrededor de la recta
   $y=-3$.
5. Hallar el volumen del toro generado por la rotación del círculo $x^2+y^2=4$,
   alrededor de la recta $x=3$.
6. Hallar el volumen del sólido $S$ generado por la rotación de la región $D$
   acotado por $y=-x^2-3x+6$, $x+y=3$, cuando gira alrededor de la recta: a)
   $y=3$; b) $y=0$.
7. Hallar el volumen del sólido $S$ generado por la rotación de la región $D$
   acotado por $|x|^3-y+1=0$, $x+1=0$, $x-2=0$, $y=0$, cuando gira alrededor de
   la recta $x=-2$.
8. Calcular el volumen del sólido generado por la región $D$ comprendida entre
   las gráficas $x^2+y^2\le 25$ y $x\ge 4$ al girar alrededor de la recta $x=6$.
9. Hallar el volumen del sólido que se obtiene al hacer girar alrededor del eje
   $X$, la región $D$ acotada por la curva $y=\frac{1}{x^2-6x+8}$, el eje $X$ y
   las rectas $x=5$, $x=6$.
10. Hallar el volumen del sólido de revolución obtenido al rotar en torno al eje
    $X$ la región $R$ acotada por la curva $y=\frac{3x}{x^2+3}$ y el eje $X$.
11. Hallar el volumen del sólido de revolución obtenido al girar alrededor del
    eje $X$, la región $D$ acotada por las curvas $9(y-1)=2(x-4)^2$,
    $-9(y-1)=(x-4)^2$ y las rectas $x=2$, $x=6$.
12. A través de un sólido de forma esférica, de radio $R$, se hace un hoyo de
    radio $r$ ($r \lt R$), siendo el eje del hoyo un diámetro de la esfera.
    Hallar el volumen del sólido restante.
13. Determinar el volumen del sólido de revolución engendrado al girar la
    cisoide de Diocles $x^3=y^2(a-x)$ alrededor del eje $X$ entre 0 y
    $\frac{a}{2}$.
14. La región $R$ está dada por la región de menor área comprendida entre las
    curvas: $C_1: x^2+y^2=25$, y $C_2: 3x^2=16y$. Determine el volumen del
    sólido generado por $R$, cuando rota en torno del eje $x$.
15. Obtenga el volumen de un tronco de un cono circular recto con altura $h$,
    radio $R$ de base inferior y radio superior $r$.
16. Obtenga el volumen del casquete (superior) de esfera con radio $r$ y altura
    $h$.

{{< img src="casquete-y-tronco.png" alt="A la izquierda, una esfera de radio r con un casquete superior de altura h. A la derecha, un tronco de cono de altura h, con radio r arriba y radio R abajo." >}}

{{< details "Solución" >}}

1. $\pi\int_{-4}^4 (4-\frac{y^2}{4})^2\,dy=\frac{1024\pi}{15}$
2. $\pi\int_0^8 8x\,dx=256\pi$
3. $\frac{7\pi}{2}$
4. $2\pi\int_{-1}^2 (y+3)(4+2y-2y^2)\,dy=63\pi$
5. El centro del círculo describe una circunferencia de radio 3:
   $2\pi(3)\cdot\pi(2)^2=24\pi^2$
6. a) Ver abajo. b) $\pi\int_{-3}^1 [(6-3x-x^2)^2-(3-x)^2]\,dx$
   ${}=\frac{1792\pi}{15}$
7. $2\pi\int_{-1}^2 (x+2)(|x|^3+1)\,dx=\frac{222\pi}{5}$
8. $4\pi\int_4^5 (6-x)\sqrt{25-x^2}\,dx$
   ${}=300\pi\arccos\frac{4}{5}-180\pi\approx 41{,}0$
9. $\pi\int_5^6 \frac{dx}{(x-2)^2(x-4)^2}$
   ${}=\frac{\pi}{4}(\frac{7}{12}-\ln\frac{3}{2})$
10. La región se extiende por todo el eje $X$: $\pi\int_{-\infty}^{\infty}
    \frac{9x^2}{(x^2+3)^2}\,dx$ ${}=\frac{3\sqrt{3}\,\pi^2}{2}$
11. Con $u=x-4$: $\pi\int_{-2}^2 [(1+\frac{2u^2}{9})^2-(1-\frac{u^2}{9})^2]\,du$
    ${}=\frac{544\pi}{135}$
12. $\frac{4\pi}{3}(R^2-r^2)^{3/2}$
13. $\pi\int_0^{a/2} \frac{x^3}{a-x}\,dx$ ${}=\pi a^3(\ln 2-\frac{2}{3})$
14. Las curvas se cortan en $(\pm 4,3)$: $\pi\int_{-4}^4
    (25-x^2-\frac{9x^4}{256})\,dx$ ${}=\frac{2144\pi}{15}$
15. $\frac{\pi h}{3}(R^2+Rr+r^2)$
16. $\pi h^2(r-\frac{h}{3})$

**Ejercicio 3.** La recta $y=2x-1$ es tangente a la parábola en $(1,1)$. La
recta $y=x+2$ corta a la parábola en $(2,4)$ y a la tangente en $(3,5)$. Con
cascarones cilíndricos:

$$
V=2\pi\int_1^2 x(x-1)^2\,dx+2\pi\int_2^3 x(3-x)\,dx=2\pi\left(\frac{7}{12}+\frac{7}{6}\right)=\frac{7\pi}{2}
$$

**Ejercicio 6, parte a.** Las curvas se cortan en $x=-3$ y $x=1$. La altura
medida desde la recta $y=3$ es $p(x)=3-3x-x^2$ en la parábola y $-x$ en la otra
recta. Entre $x=0$ y $x=1$ la región está a los dos lados del eje de giro, o por
debajo de él. Por eso no basta con restar los cuadrados: en cada $x$ se toma la
mayor distancia al eje.

- Entre $-3$ y 0 hay un anillo de radios $p$ y $|x|$.
- Entre 0 y $\alpha=\sqrt{7}-2$ hay un disco de radio $p$.
- Entre $\alpha$ y $\beta=\frac{\sqrt{21}-3}{2}$ hay un disco de radio $x$.
- Entre $\beta$ y 1 hay un anillo de radios $x$ y $|p|$.

$$
V=\pi\left[\int_{-3}^0 (p^2-x^2)\,dx+\int_0^{\alpha} p^2\,dx+\int_{\alpha}^{\beta} x^2\,dx+\int_{\beta}^1 (x^2-p^2)\,dx\right]
$$

$$
V=\pi\left(\frac{49}{20}+\frac{112\sqrt{7}}{15}+\frac{147\sqrt{21}}{20}\right)\approx 55{,}9\pi
$$

**Ejercicio 12.** Se usan cascarones de radio $x$, desde $r$ hasta $R$, con
altura $2\sqrt{R^2-x^2}$:

$$
V=4\pi\int_r^R x\sqrt{R^2-x^2}\,dx=\frac{4\pi}{3}(R^2-r^2)^{3/2}
$$

**Ejercicio 15.** A una altura $z$ de la base inferior, el radio es
$R-\frac{R-r}{h}z$:

$$
V=\pi\int_0^h \left(R-\frac{R-r}{h}z\right)^2 dz=\frac{\pi h}{3}(R^2+Rr+r^2)
$$

**Ejercicio 16.** Con el origen en el centro de la esfera, el casquete va de
$z=r-h$ a $z=r$:

$$
V=\pi\int_{r-h}^r (r^2-z^2)\,dz=\pi h^2\left(r-\frac{h}{3}\right)
$$

{{< /details >}}
