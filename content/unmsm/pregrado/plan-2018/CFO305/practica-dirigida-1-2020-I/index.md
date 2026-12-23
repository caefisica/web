---
title: "Cálculo III: práctica dirigida 1, 2020-I"
layout: "exam"
exam: "Práctica dirigida 1"
semester: "2020-I"
author: "sofia-irena-duran-quinones"
original: "https://drive.google.com/file/d/1eUABXw6aS3r9sES4mgzJ7QO1tAoZH-K7/view"
date: 2026-12-22
draft: false
math: true
---

Vectores en $\mathbb{R}^n$, producto escalar, norma y distancia. Funciones
vectoriales de variable real. Práctica del 13 de junio de 2020.

## Problema 1

Si $\bar x=(x_1,x_2,\ldots,x_n)$, $\bar y=(y_1,y_2,\ldots,y_n)\in\mathbb{R}^n$.
Pruebe que

$$
\left\|\sum_{i=1}^nx_i\right\|\le\sum_{i=1}^n\|x_i\|
$$

{{< details "Solución" >}}

Cada $x_i$ es un número real, así que su norma es el valor absoluto. Se usa
inducción sobre $n$. Para $n=1$ hay igualdad.

Si la desigualdad vale para $n-1$ términos, se aplica $|a+b|\le|a|+|b|$ con
$a=\sum_{i=1}^{n-1}x_i$ y $b=x_n$:

$$
\left|\sum_{i=1}^nx_i\right|\le\left|\sum_{i=1}^{n-1}x_i\right|+|x_n|\le\sum_{i=1}^n|x_i|
$$

La misma prueba sirve si los $x_i$ son vectores, porque la norma también cumple
la desigualdad triangular.

{{< /details >}}

## Problema 2

Si $\bar x=(x_1,x_2,\ldots,x_n)\in\mathbb{R}^n$, entonces

$$
|x_i|\le\|x\|\le\sqrt n\,\operatorname{Sup}\{|x_1|,|x_2|,\ldots,|x_n|\}
$$

{{< details "Solución" >}}

**Primera desigualdad.** El cuadrado de una componente no supera la suma de
todos los cuadrados:

$$
|x_i|^2\le x_1^2+x_2^2+\cdots+x_n^2=\|x\|^2
$$

**Segunda desigualdad.** Sea $M=\operatorname{Sup}\{|x_1|,\ldots,|x_n|\}$. Cada
$x_i^2\le M^2$ y hay $n$ términos:

$$
\|x\|^2=\sum_{i=1}^nx_i^2\le nM^2\Rightarrow\|x\|\le\sqrt n\,M
$$

{{< /details >}}

## Problema 3

Dados $x,y\in\mathbb{R}^n$, $y\neq0\Rightarrow\exists\alpha\in\mathbb{R}:\bar
x-\alpha\bar y\perp\bar y$.

{{< details "Solución" >}}

Se impone que el producto escalar sea cero:

$$
(\bar x-\alpha\bar y)\cdot\bar y=\bar x\cdot\bar y-\alpha\|\bar y\|^2=0
$$

Como $\bar y\neq0$, se puede despejar:

$$
\alpha=\frac{\bar x\cdot\bar y}{\|\bar y\|^2}
$$

Este número existe y es único. El vector $\alpha\bar y$ es la proyección
ortogonal de $\bar x$ sobre $\bar y$.

{{< /details >}}

## Problema 4

Sea $\{u_1,u_2,\ldots,u_n\}$ una base ortogonal de $\mathbb{R}^n$. Pruebe que:

- a) $\left\|\sqrt{\sum_{i=1}^n\alpha_iu_i}\right\|^2=\sum_{i=1}^n|\alpha_i|^2$,
  $\alpha_i\in\mathbb{R}$
- b) Si $u\cdot u_j=0$, $\forall i=1,2,\ldots,n\Rightarrow u=0$

**Nota:** en la parte a) sobra la raíz, porque no se define la raíz de un
vector. Además, la igualdad exige que la base sea ortonormal, es decir,
$\|u_i\|=1$. En la parte b) el índice que varía es $j$.

{{< details "Solución" >}}

**a)** Se desarrolla el producto escalar de la suma consigo misma:

$$
\left\|\sum_{i=1}^n\alpha_iu_i\right\|^2=\sum_{i=1}^n\sum_{j=1}^n\alpha_i\alpha_j\,(u_i\cdot u_j)
$$

Por la ortogonalidad solo quedan los términos con $i=j$:

$$
\left\|\sum_{i=1}^n\alpha_iu_i\right\|^2=\sum_{i=1}^n|\alpha_i|^2\,\|u_i\|^2
$$

Si la base es ortonormal, $\|u_i\|=1$ y se obtiene la igualdad pedida.

**b)** Como es una base, $u=\sum_j\alpha_ju_j$ para ciertos $\alpha_j$.
Entonces:

$$
\|u\|^2=u\cdot\sum_{j=1}^n\alpha_ju_j=\sum_{j=1}^n\alpha_j\,(u\cdot u_j)=0
$$

El único vector de norma cero es $u=0$.

{{< /details >}}

## Problema 5

Probar que cada norma $\|\cdot\|$ en $\mathbb{R}^n$ satisface la desigualdad
triangular inversa:

$$
\big|\,\|x\|-\|y\|\,\big|\le\|x-y\|,\qquad\forall x,y\in\mathbb{R}^n
$$

{{< details "Solución" >}}

Se escribe $x=(x-y)+y$ y se aplica la desigualdad triangular:

$$
\|x\|\le\|x-y\|+\|y\|\Rightarrow\|x\|-\|y\|\le\|x-y\|
$$

Al intercambiar $x$ e $y$, y como $\|y-x\|=\|x-y\|$:

$$
\|y\|-\|x\|\le\|x-y\|
$$

Las dos desigualdades juntas dan el valor absoluto. Solo se usaron las
propiedades de una norma, así que vale para todas.

{{< /details >}}

## Problema 6

Pruebe que la función $x\mapsto\|x\|$ de $\mathbb{R}^n$ en $\mathbb{R}$ definida
por las expresiones de a) y b) es una norma, y pruebe las relaciones de c).

a) La norma de la suma:

$$
\|x\|_1=\sum_{i=1}^n|x_i|,\qquad\forall x=(x_1,x_2,\ldots,x_n)\in\mathbb{R}^n
$$

b) La norma del máximo:

$$
\|x\|_\infty=\max_{1\le i\le n}|x_i|,\qquad\forall x=(x_1,x_2,\ldots,x_n)\in\mathbb{R}^n
$$

c) Entre estas normas se cumplen las siguientes relaciones:

$$
\|x\|_\infty\le\|x\|_2\le\|x\|_1\le n\|x\|_\infty\qquad(x\in\mathbb{R}^n)
$$

donde

$$
\|x\|_2=\sqrt{\sum_{i=1}^nx_i^2},\qquad\forall x=(x_1,x_2,\ldots,x_n)\in\mathbb{R}^n
$$

{{< details "Solución" >}}

Una norma cumple tres propiedades: es positiva y solo se anula en $x=0$;
$\|cx\|=|c|\,\|x\|$; y $\|x+y\|\le\|x\|+\|y\|$.

**a)** La suma de valores absolutos es no negativa, y es cero solo si todos los
$x_i$ son cero. Las otras dos propiedades salen término a término:

$$
\sum_i|cx_i|=|c|\sum_i|x_i|
$$

$$
\sum_i|x_i+y_i|\le\sum_i|x_i|+\sum_i|y_i|
$$

**b)** El máximo es no negativo, y es cero solo si todos los $x_i$ son cero.
Además $\max|cx_i|=|c|\max|x_i|$. Para cada $i$:

$$
|x_i+y_i|\le|x_i|+|y_i|\le\|x\|_\infty+\|y\|_\infty
$$

La cota no depende de $i$, así que también vale para el máximo.

**c)** Se prueban de izquierda a derecha.

1. $\|x\|_\infty$ es igual a algún $|x_k|$, y $|x_k|\le\|x\|_2$ por el
   [problema 2](#problema-2).
2. Al desarrollar $\left(\sum_i|x_i|\right)^2$ aparecen todos los $x_i^2$ y
   otros términos no negativos. Entonces $\|x\|_1^2\ge\|x\|_2^2$.
3. Cada $|x_i|\le\|x\|_\infty$. Al sumar los $n$ términos queda $\|x\|_1\le
   n\|x\|_\infty$.

{{< /details >}}

## Problema 7

Sea $\{u_1,u_2,\ldots,u_n\}$ una base ortogonal de $\mathbb{R}^n$. Pruebe que:

- a) $\left\|\sqrt{\sum_{i=1}^n\alpha_iu_i}\right\|^2=\sum_{i=1}^n|\alpha_i|^2$,
  $\alpha_i\in\mathbb{R}$
- b) Si $u\cdot u_j=0$, $\forall i=1,2,\ldots,n\Rightarrow u=0$

{{< details "Solución" >}}

Repite el [problema 4](#problema-4), con su nota y su solución.

{{< /details >}}

## Problema 8

Determinar el dominio de la función vectorial: $f(t)=\left(\ln
t,\,\sqrt{1-t^2}\right)$

{{< details "Solución" >}}

El dominio es la intersección de los dominios de las componentes. $\ln t$ exige
$t>0$. La raíz exige $-1\le t\le1$. Entonces:

$$
\operatorname{Dom}f=\,]0,1]
$$

{{< /details >}}

## Problema 9

Halle el dominio de las siguientes funciones:

- a) $f(t)=\left(\frac{5-2t}{t-1},\,\sqrt{t-1}\right)$
- b) $f(t)=\left(\frac{\sqrt{t+1}}{1-e^t},\,\sqrt{1-t^2},\,\ln(t-1)\right)$
- c) $f(t)=\left(\frac{\sqrt{4-t^2}}{t},\,\sqrt{\frac{t-1}{t+2}}\right)$
- d)
  $f(t)=\left(\frac{\sqrt{2t-1}}{1-t},\,\frac{\sqrt{1-t^2}}{t(2t-1)},\,\ln\left(\frac{1-t}{t^2-4}\right)\right)$
- e) $f(t)=\left(\sqrt{t-1},\,e^{2t},\,\sqrt{\ln t}\right)$
- f)
  $f(t)=\left(\frac{\sqrt[4]{1-|t|}}{t-|2t-1|},\,\frac{1}{\sqrt{2-t}},\,|t|\right)$

**Nota:** en la parte f) el archivo original perdió algunos símbolos y deja
espacios en blanco en su lugar. Aquí se leen como barras de valor absoluto. Esa
lectura es una suposición.

{{< details "Solución" >}}

En cada caso se interseca lo que exige cada componente.

**a)** $t\neq1$ y $t\ge1$. El dominio es $]1,+\infty[$.

**b)** La segunda componente exige $-1\le t\le1$ y la tercera, $t>1$. No hay
ningún $t$ que cumpla ambas: el dominio es **vacío**.

**c)** La primera exige $-2\le t\le2$ con $t\neq0$. La segunda exige
$\frac{t-1}{t+2}\ge0$, es decir, $t\lt-2$ o $t\ge1$. El dominio es $[1,2]$.

**d)** Las dos primeras exigen $\frac12\lt t\lt1$. En ese intervalo $1-t>0$ y
$t^2-4\lt0$, así que el argumento del logaritmo es negativo. El dominio es
**vacío**.

**e)** $t\ge1$ y $\ln t\ge0$ son la misma condición. El dominio es
$[1,+\infty[$.

**f)** La raíz cuarta exige $|t|\le1$, y la segunda componente, $t\lt2$. Falta
que el denominador no se anule:

$$
t=|2t-1|\Rightarrow t=1\ \text{ o }\ t=\frac13
$$

El dominio es $[-1,1[\;-\left\{\frac13\right\}$.

{{< /details >}}

## Problema 10

Sean

$$
f(t)=\left(\frac{\sqrt[4]{1-|t|}}{t|2t-1|-2t},\,\frac{1}{\sqrt{2-t}},\,|t|\right)
$$

$$
g(t)=\left(\frac{2t-1}{1-t},\,[\![t^2]\!],\,t|t|\right)
$$

Hallar $D(f\times g)$.

**Nota:** el archivo original también perdió símbolos aquí. Se leen como barras
de valor absoluto, igual que en el [problema 9](#problema-9).

{{< details "Solución" >}}

El producto vectorial existe donde existen los dos factores: $D(f\times
g)=D(f)\cap D(g)$.

**Dominio de $f$.** Se necesita $|t|\le1$, $t\lt2$ y que el denominador no sea
cero:

$$
t\left(|2t-1|-2\right)=0\Rightarrow t=0,\quad t=\frac32,\quad t=-\frac12
$$

Entonces $D(f)=[-1,1]-\left\{-\frac12,0\right\}$.

**Dominio de $g$.** El máximo entero y $t|t|$ existen siempre. Solo se excluye
$t=1$.

La intersección es:

$$
D(f\times g)=[-1,1[\;-\left\{-\frac12,\,0\right\}
$$

{{< /details >}}

## Problema 11

Determinar el dominio de la siguiente función vectorial:

$$
f(t)=\left(\sqrt{2-t^2},\;\frac{1-\cos^2\left(t-\frac14\right)}{\left(t-\frac14\right)^2},\;\frac{\operatorname{sen}3t-\operatorname{sen} t}{\ln(t+1)}\right)
$$

{{< details "Solución" >}}

Cada componente pone su condición:

- La raíz exige $-\sqrt2\le t\le\sqrt2$.
- El segundo denominador exige $t\neq\frac14$.
- El logaritmo exige $t>-1$. Como está en el denominador, no puede ser cero:
  $t\neq0$.

La intersección es:

$$
\operatorname{Dom}f=\,]-1,\sqrt2]-\left\{0,\,\frac14\right\}
$$

{{< /details >}}

## Problema 12

¿Qué curva representa el rango de la función $\vec f$?

- a) $\vec f(t)=(3\cos t+2,\,2\operatorname{sen} t-3)$
- b) $\vec f(t)=(2+\cos t,\,1+\operatorname{sen} t)$
- c) $\vec f(t)=\left(4\cos t,\,4\operatorname{sen} t,\,\frac t4\right)$
- d) $\vec f(t)=(at\cos t,\,bt\operatorname{sen} t,\,ct)$; $a,b,c>0$

{{< details "Solución" >}}

**a)** Se despejan $\cos t$ y $\operatorname{sen} t$, y se usa
$\cos^2t+\operatorname{sen}^2t=1$:

$$
\frac{(x-2)^2}{9}+\frac{(y+3)^2}{4}=1
$$

Es una **elipse** con centro en $(2,-3)$ y semiejes 3 y 2.

**b)** Del mismo modo, $(x-2)^2+(y-1)^2=1$. Es una **circunferencia** con centro
en $(2,1)$ y radio 1.

**c)** Cumple $x^2+y^2=16$ y la altura crece con $t$. Es una **hélice circular**
sobre el cilindro de radio 4. En cada vuelta sube
$\frac{2\pi}{4}=\frac{\pi}{2}$.

**d)** Con $t=z/c$ se elimina el parámetro:

$$
\frac{x^2}{a^2}+\frac{y^2}{b^2}=t^2=\frac{z^2}{c^2}
$$

Es una **hélice cónica**: una espiral sobre un cono elíptico con vértice en el
origen.

{{< /details >}}

## Problema 13

Describa la traza de $f:[0,2\pi]\to\mathbb{R}^2$, $f(t)=(a\cos
t,\,b\operatorname{sen} t)$ en cada uno de los casos siguientes:

- i) $a=b$
- ii) $a\neq b$

{{< details "Solución" >}}

Se toman $a$ y $b$ positivos. En los dos casos la traza cumple:

$$
\frac{x^2}{a^2}+\frac{y^2}{b^2}=1
$$

**i)** Si $a=b$, queda $x^2+y^2=a^2$: una **circunferencia** de radio $a$ con
centro en el origen.

**ii)** Si $a\neq b$, es una **elipse** con centro en el origen y semiejes $a$
sobre el eje $X$ y $b$ sobre el eje $Y$.

La curva empieza en $(a,0)$, da una vuelta completa en sentido antihorario y
termina en el mismo punto.

{{< /details >}}

## Problema 14

Encuentre la función vectorial $\vec r(t)$ que describa la curva $\mathscr{C}$
de intersección entre las superficies dadas. Dibuje la curva $\mathscr{C}$.
Emplee el parámetro indicado:

- a) $z=x^2+y^2$; $y=x$; $x=t$
- b) $x^2+y^2-z^2=1$; $y=2x$; $x=t$
- c) $x^2+y^2=9$; $z=9-x^2$; $x=3\cos t$
- d) $z=x^2+y^2$; $z=1$; $x=\operatorname{sen} t$
- e) $x+y+z=1$; $y=x$; $x=t$
- f) $3x-2y+z=6$; $x=1$; $y=t$

{{< details "Solución" >}}

Se reemplaza el parámetro en las dos ecuaciones y se despejan las otras
coordenadas.

**a)** $\vec r(t)=(t,\,t,\,2t^2)$. Es una parábola en el plano $y=x$.

**b)** De $t^2+4t^2-z^2=1$ sale $z=\pm\sqrt{5t^2-1}$. Es una hipérbola en el
plano $y=2x$, y cada signo da una mitad:

$$
\vec r(t)=\left(t,\,2t,\,\pm\sqrt{5t^2-1}\right),\qquad|t|\ge\frac{1}{\sqrt5}
$$

**c)** Con $y=3\operatorname{sen} t$ y $z=9-9\cos^2t$ queda una curva cerrada
sobre el cilindro:

$$
\vec r(t)=(3\cos t,\,3\operatorname{sen} t,\,9\operatorname{sen}^2t),\qquad0\le t\le2\pi
$$

**d)** $\vec r(t)=(\operatorname{sen} t,\,\cos t,\,1)$, con $0\le t\le2\pi$. Es
una circunferencia de radio 1 en el plano $z=1$.

**e)** $\vec r(t)=(t,\,t,\,1-2t)$. Es una recta que pasa por $(0,0,1)$ con
dirección $(1,1,-2)$.

**f)** De $3-2t+z=6$ sale $\vec r(t)=(1,\,t,\,3+2t)$. Es una recta que pasa por
$(1,0,3)$ con dirección $(0,1,2)$.

{{< svg src="curvas.typ" alt="Seis gráficos en tres dimensiones: una parábola, las dos ramas de una hipérbola, una curva cerrada con dos máximos sobre un cilindro, una circunferencia horizontal y dos rectas" >}}

{{< /details >}}

## Problema 15

Demuestre que el camino $f:I\subseteq\mathbb{R}\to\mathbb{R}^3$,

$$
f(t)=\left(a\cos^2t,\,\frac12b\operatorname{sen}^2t,\,\frac12c\operatorname{sen}^2t\right)
$$

se encuentra sobre el plano $\frac xa+\frac yb+\frac zc=1$.

{{< details "Solución" >}}

Se reemplazan las componentes en el primer miembro:

$$
\frac xa+\frac yb+\frac zc=\cos^2t+\frac12\operatorname{sen}^2t+\frac12\operatorname{sen}^2t=\cos^2t+\operatorname{sen}^2t=1
$$

La igualdad vale para todo $t$, así que todos los puntos del camino están en el
plano.

{{< /details >}}

## Problema 16

Demuestre que el camino $f:I\subseteq\mathbb{R}\to\mathbb{R}^3$,
$f(t)=(t^2+t+1,\,t^2-1,\,t+2)$ se encuentra sobre el plano $z=x-y$.

{{< details "Solución" >}}

Se restan las dos primeras componentes:

$$
x-y=(t^2+t+1)-(t^2-1)=t+2=z
$$

Se cumple para todo $t$.

{{< /details >}}

## Problema 17

El ejemplo anterior es un caso particular de la siguiente situación más general:
la curva descrita por el camino $f:I\subseteq\mathbb{R}\to\mathbb{R}^3$,

$$
f(t)=\left(a_1t^2+b_1t+c_1,\;a_2t^2+b_2t+c_2,\;a_3t^2+b_3t+c_3\right)
$$

es una curva plana. Esta se encuentra sobre el plano cuya ecuación es:

$$
\det\begin{bmatrix}x-c_1&y-c_2&z-c_3\\a_1&a_2&a_3\\b_1&b_2&b_3\end{bmatrix}=0
$$

Demuestre este hecho.

{{< details "Solución" >}}

Sean $A=(a_1,a_2,a_3)$, $B=(b_1,b_2,b_3)$ y $C=(c_1,c_2,c_3)$. El camino se
escribe:

$$
f(t)=t^2A+tB+C
$$

Para un punto $(x,y,z)=f(t)$ la primera fila del determinante es:

$$
(x-c_1,\,y-c_2,\,z-c_3)=t^2A+tB
$$

Es una combinación lineal de las otras dos filas, $A$ y $B$. Por eso el
determinante es cero para todo $t$.

Si $A$ y $B$ son linealmente independientes, la ecuación describe el plano que
pasa por $C$ con normal $A\times B$. Si son dependientes, el determinante es
cero en todo el espacio. En ese caso la curva está contenida en una recta, que
también es plana.

{{< /details >}}

## Problema 18

Mostrar que el rango de la función vectorial $\vec f$ definida por

$$
\vec f(t)=\left(1+\cos t,\,\operatorname{sen} t,\,2\operatorname{sen}\frac t2\right),\qquad t\in[-2\pi,2\pi]
$$

está sobre la esfera de radio 2 y centro en el origen y sobre el cilindro
$(x-1)^2+y^2=1$.

{{< details "Solución" >}}

**Cilindro.** Con $x-1=\cos t$ e $y=\operatorname{sen} t$:

$$
(x-1)^2+y^2=\cos^2t+\operatorname{sen}^2t=1
$$

**Esfera.** Se usa $2\operatorname{sen}^2\frac t2=1-\cos t$, de modo que
$z^2=2(1-\cos t)$:

$$
x^2+y^2+z^2=(1+\cos t)^2+\operatorname{sen}^2t+2-2\cos t
$$

$$
x^2+y^2+z^2=2+2\cos t+2-2\cos t=4
$$

La curva está en las dos superficies. Se conoce como curva de Viviani.

{{< /details >}}
