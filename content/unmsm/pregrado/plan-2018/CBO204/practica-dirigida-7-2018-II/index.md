---
title: "Cálculo II: práctica dirigida 7, 2018-II"
layout: "exam"
exam: "Práctica dirigida 7"
semester: "2018-II"
original: "https://drive.google.com/file/d/1tr4I-nVEoO7qCz4A0e8VBdv7yBdaYaXu/view"
date: 2026-12-22
draft: false
math: true
---

Tema: teorema del valor medio para integrales y valor promedio de una función.

La hoja tiene cuatro partes. Aquí las partes I, II y III son los problemas 1, 2
y 3. Los ejercicios de la parte IV, «Miscelánea», son los problemas 4 al 9.

## Problema 1

Halle el valor de $c$ que satisfaga el teorema del valor medio para integrales:

1. $\int_0^3 2x^2\,dx$
2. $\int_2^6 (x^2+4)\,dx$
3. $\int_1^2 x^3\,dx$
4. $\int_0^4 (x^2+x-6)\,dx$
5. $\int_{-2}^2 (x^3+1)\,dx$
6. $\int_{-2}^1 x^4\,dx$
7. $\int_2^6 \frac{1}{x^2-3}\,dx$
8. $\int_{-1}^5 \frac{1}{x^2+5}\,dx$
9. $\int_{\pi/6}^{\pi/4} \tan x\,dx$
10. $\int_{2\pi/3}^{5\pi/6} \cot x\,dx$

{{< details "Solución" >}}

El teorema dice que, si $f$ es continua en $[a,b]$, existe $c\in[a,b]$ tal que:

$$
f(c) = \frac{1}{b-a}\int_a^b f(x)\,dx
$$

Se calcula el lado derecho y se despeja $c$, sin aceptar valores fuera del
intervalo.

1. $2c^2=6$, entonces $c=\sqrt{3}$.
2. $c^2+4=\frac{64}{3}$, entonces $c=\sqrt{\frac{52}{3}}\approx 4{,}16$.
3. $c^3=\frac{15}{4}$, entonces $c=\sqrt[3]{\frac{15}{4}}\approx 1{,}55$.
4. $c^2+c-6=\frac{4}{3}$, entonces $c=\frac{1}{2}(-1+\sqrt{\frac{91}{3}})\approx
   2{,}25$.
5. $c^3+1=1$, entonces $c=0$.
6. $c^4=\frac{11}{5}$, entonces $c=-\sqrt[4]{\frac{11}{5}}\approx -1{,}22$. El
   valor positivo está fuera de $[-2,1]$.
7. $c=\sqrt{3+\frac{1}{m}}\approx 3{,}13$, donde $m\approx 0{,}147$ es el
   promedio que se calcula abajo.
8. $\frac{1}{c^2+5}=\frac{\pi}{12\sqrt{5}}$, entonces
   $c=\sqrt{\frac{12\sqrt{5}}{\pi}-5}\approx 1{,}88$.
9. $\tan c=\frac{6}{\pi}\ln\frac{3}{2}$, entonces $c\approx 0{,}659$.
10. $\cot c=-\frac{3}{\pi}\ln 3$, entonces $c\approx 2{,}38$.

El promedio de la 7 es:

$$
m = \frac{1}{4}\int_2^6 \frac{dx}{x^2-3} = \frac{1}{8\sqrt{3}}\ln\frac{(6-\sqrt{3})(2+\sqrt{3})}{(6+\sqrt{3})(2-\sqrt{3})}
$$

En la 8 se usa que $\arctan\sqrt{5}+\arctan\frac{1}{\sqrt{5}}=\frac{\pi}{2}$.

{{< /details >}}

## Problema 2

Pruebe las siguientes desigualdades usando el teorema del valor medio para
integrales:

1. $\int_0^2 \frac{1}{x^2+4}\,dx \le 2$
2. $\int_{-3}^3 \frac{1}{x^2+6}\,dx \le 1$
3. $\int_{-\pi/6}^{\pi/6} \cos x^2\,dx \le \frac{\pi}{3}$
4. $\int_0^{\pi} \operatorname{sen}\sqrt{x}\,dx \le \pi$
5. $0 \le \int_2^5 \frac{1}{x^3+1}\,dx \le \frac{1}{3}$
6. $\sqrt{2} \le \int_5^9 \frac{1}{\sqrt{x-1}}\,dx \le 2$

{{< details "Solución" >}}

En cada caso la integral es $f(c)(b-a)$ para algún $c$ del intervalo. Basta
acotar $f(c)$.

1. $f(c)=\frac{1}{c^2+4}\le\frac{1}{4}$ y $b-a=2$. La integral es menor o igual
   que $\frac{1}{2}$, y por eso que 2.
2. $f(c)=\frac{1}{c^2+6}\le\frac{1}{6}$ y $b-a=6$. La integral es menor o igual
   que 1.
3. $\cos c^2\le 1$ y $b-a=\frac{\pi}{3}$.
4. $\operatorname{sen}\sqrt{c}\le 1$ y $b-a=\pi$.
5. Como $2\le c\le 5$, se tiene $0\lt f(c)\le\frac{1}{9}$. Con $b-a=3$, la
   integral está entre 0 y $\frac{1}{3}$.
6. Como $5\le c\le 9$, se tiene $\frac{1}{2\sqrt{2}}\le f(c)\le\frac{1}{2}$. Con
   $b-a=4$, la integral está entre $\sqrt{2}$ y 2.

{{< /details >}}

## Problema 3

Halle el valor promedio de la función dada en el intervalo indicado, halle
también el valor de $x$ donde se obtiene el valor promedio e interprete
geométricamente los resultados obtenidos:

1. $f(x)=x$, $I=[-1,2]$
2. $f(x)=x^2+1$, $I=[-1,3]$
3. $f(x)=x$, $I=[0,\pi]$
4. $f(x)=\sec^2 x$, $I=[0,\pi/4]$
5. $f(x)=x^2$, $I=[0,a]$, $a \gt 0$
6. $f(x)=3x+4$, $I=[-1,3]$

{{< details "Solución" >}}

1. El promedio es $\frac{1}{2}$ y se obtiene en $x=\frac{1}{2}$.
2. El promedio es $\frac{10}{3}$ y se obtiene en $x=\sqrt{\frac{7}{3}}\approx
   1{,}53$.
3. El promedio es $\frac{\pi}{2}$ y se obtiene en $x=\frac{\pi}{2}$.
4. El promedio es $\frac{4}{\pi}$ y se obtiene en
   $x=\arccos\frac{\sqrt{\pi}}{2}\approx 0{,}482$.
5. El promedio es $\frac{a^2}{3}$ y se obtiene en $x=\frac{a}{\sqrt{3}}$.
6. El promedio es 7 y se obtiene en $x=1$.

**Interpretación.** Si $f\ge 0$, el rectángulo de base $I$ y altura igual al
promedio tiene la misma área que la región bajo la gráfica de $f$. La recta
horizontal a esa altura corta a la gráfica en el valor de $x$ hallado. En la 1
la función cambia de signo, y la igualdad vale para áreas con signo.

En las funciones lineales (1, 3 y 6) el promedio se alcanza siempre en el punto
medio del intervalo.

{{< /details >}}

## Problema 4

Sea $A(f)$ el promedio de una función en el intervalo $[a,b]$, pruebe las
siguientes propiedades:

- a) $A(f+g)=A(f)+A(g)$ (propiedad aditiva).
- b) $A(cf)=cA(f)$, $\forall c\in\mathbb{R}$.
- c) Si $\forall x\in[a,b]: f(x)\le g(x) \Rightarrow A(f)\le A(g)$ (monotonía).

{{< details "Solución" >}}

Por definición:

$$
A(f)=\frac{1}{b-a}\int_a^b f(x)\,dx
$$

- a) La integral de una suma es la suma de las integrales. Al dividir entre
  $b-a$ queda $A(f)+A(g)$.
- b) La constante $c$ sale de la integral, y queda $cA(f)$.
- c) Como $g-f\ge 0$, su integral es mayor o igual que 0. Como $b-a \gt 0$,
  también $A(g-f)\ge 0$. Por a) y b), $A(g)-A(f)\ge 0$.

{{< /details >}}

## Problema 5

La media ponderada de una función viene dada por

$$
A_w(f)=\frac{\int_a^b w(x)f(x)\,dx}{\int_a^b w(x)\,dx} \qquad (1)
$$

donde $w$ es la función peso, no negativa, tal que $\int_a^b w(x)\,dx\ne 0$.

Considere $f(x)=x^2$, definida en $[0,1]$. Halle una función peso no negativa
$w(x)$ tal que la media ponderada de $f$ en $[0,1]$ sea:

- a) $1/2$
- b) $3/4$
- c) $2/3$

{{< details "Solución" >}}

Se prueba con $w(x)=x^n$, que es no negativa en $[0,1]$:

$$
A_w(f)=\frac{\int_0^1 x^{n+2}\,dx}{\int_0^1 x^n\,dx}=\frac{n+1}{n+3}
$$

- a) $\frac{n+1}{n+3}=\frac{1}{2}$ da $n=1$: $w(x)=x$.
- b) $\frac{n+1}{n+3}=\frac{3}{4}$ da $n=5$: $w(x)=x^5$.
- c) $\frac{n+1}{n+3}=\frac{2}{3}$ da $n=3$: $w(x)=x^3$.

La respuesta no es única: hay otras funciones peso con la misma media.

{{< /details >}}

## Problema 6

Denotemos como $A_a^b(f)$ el promedio de $f$ en el intervalo $[a,b]$.

- a) Si $a \lt c \lt b$, pruebe que existe un número $t\in\langle 0,1\rangle$
  tal que $A_a^b(f)=tA_a^c(f)+(1-t)A_c^b(f)$. Así $A_a^b(f)$ se puede considerar
  como la media ponderada de $A_a^c(f)$ y $A_c^b(f)$.
- b) Pruebe que el resultado del ítem anterior sigue siendo válido para medias
  ponderadas como las definidas en (1), en el problema anterior.

{{< details "Solución" >}}

**Parte a.** Se separa la integral en $c$ y se escribe cada parte con su
promedio:

$$
\int_a^b f\,dx=\int_a^c f\,dx+\int_c^b f\,dx=(c-a)A_a^c(f)+(b-c)A_c^b(f)
$$

Al dividir entre $b-a$ se obtiene la igualdad pedida con:

$$
t=\frac{c-a}{b-a}, \qquad 1-t=\frac{b-c}{b-a}
$$

Como $a \lt c \lt b$, se cumple $0 \lt t \lt 1$.

**Parte b.** Se repite el argumento con $\int wf\,dx$. El peso total de cada
tramo ocupa el lugar de su longitud:

$$
t=\frac{\int_a^c w\,dx}{\int_a^b w\,dx}, \qquad 1-t=\frac{\int_c^b w\,dx}{\int_a^b w\,dx}
$$

Para que existan las medias en los dos tramos, las integrales de $w$ en $[a,c]$
y en $[c,b]$ deben ser distintas de cero. Como $w\ge 0$, las dos son positivas,
y entonces $0 \lt t \lt 1$.

{{< /details >}}

## Problema 7

Si $f$ es continua en $[a,b]$ y $\int_a^b f(x)\,dx=0$, pruebe que existe al
menos un $c\in[a,b]$ tal que $f(c)=0$.

{{< details "Solución" >}}

Por el teorema del valor medio para integrales, existe $c\in[a,b]$ tal que:

$$
f(c)(b-a)=\int_a^b f(x)\,dx=0
$$

Como $b-a\ne 0$, se concluye que $f(c)=0$.

{{< /details >}}

## Problema 8

Una generalización del teorema del valor medio para integrales dice lo
siguiente: si $f$, $g$ son funciones continuas en $[a,b]$ y si $g(x) \gt 0$,
$\forall x\in\langle a,b\rangle$, entonces existe un número $c\in[a,b]$ tal que:

$$
\int_a^b f(x)g(x)\,dx=f(c)\int_a^b g(x)\,dx \qquad (2)
$$

Pruebe el resultado usando ideas análogas a las empleadas en el teorema del
valor medio para integrales.

{{< details "Solución" >}}

Como $f$ es continua en $[a,b]$, alcanza un mínimo $m$ y un máximo $M$. Como
$g\ge 0$ en $[a,b]$:

$$
m\,g(x)\le f(x)g(x)\le M\,g(x)
$$

Se integra. Sea $G=\int_a^b g(x)\,dx$, que es positiva porque $g$ es continua y
positiva en $\langle a,b\rangle$:

$$
m\le\frac{1}{G}\int_a^b f(x)g(x)\,dx\le M
$$

El número del medio está entre el mínimo y el máximo de $f$. Por el teorema del
valor intermedio, existe $c\in[a,b]$ donde $f(c)$ es igual a ese número. Al
multiplicar por $G$ se obtiene (2).

{{< /details >}}

## Problema 9

Use el resultado anterior para comprobar las siguientes desigualdades:

- a) $\int_0^4 \frac{x}{x^3+2}\,dx \lt \int_0^4 x\,dx$
- b) $\int_{-1/2}^{1/2} \operatorname{sen}^2 \pi x\cos\pi x\,dx \le
  \int_{-1/2}^{1/2} \cos\pi x\,dx$

{{< details "Solución" >}}

**Parte a.** Se toma $f(x)=\frac{1}{x^3+2}$ y $g(x)=x$, que es positiva en
$\langle 0,4\rangle$. Existe $c\in[0,4]$ tal que:

$$
\int_0^4 \frac{x}{x^3+2}\,dx=\frac{1}{c^3+2}\int_0^4 x\,dx\le\frac{1}{2}\int_0^4 x\,dx \lt \int_0^4 x\,dx
$$

**Parte b.** Se toma $f(x)=\operatorname{sen}^2\pi x$ y $g(x)=\cos\pi x$, que es
positiva en $\langle -\frac{1}{2},\frac{1}{2}\rangle$. Existe $c$ en el
intervalo tal que:

$$
\int_{-1/2}^{1/2} \operatorname{sen}^2 \pi x\cos\pi x\,dx=\operatorname{sen}^2 \pi c\int_{-1/2}^{1/2} \cos\pi x\,dx
$$

Como $\operatorname{sen}^2\pi c\le 1$ y la última integral es positiva, se
cumple la desigualdad.

{{< /details >}}
