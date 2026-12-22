---
title: "Mecánica Cuántica II: examen parcial 2012-I"
layout: "exam"
exam: "Examen parcial"
semester: "2012-I"
author: "pablo-rivera"
date: 2026-12-22
draft: false
math: true
---

Examen del 4 de mayo de 2012. El examen incluye un formulario, que no se
reproduce aquí.

## Problema 1

Se tienen dos osciladores bidimensionales no acoplados, descritos por el
hamiltoniano

$$
\hat H_0=\frac{\hat p_x^2}{2m}+\frac12m\omega^2\hat x^2+\frac{\hat p_y^2}{2m}+\frac12m\omega^2\hat y^2
$$

Calcule la corrección a los autovalores de energía en primer y segundo orden
para un hamiltoniano perturbante dado por

$$
\hat H_1=\gamma\hat x^2\hat y^2
$$

{{< details "Solución" >}}

Sean $n_a$ y $n_b$ los números cuánticos en $x$ y en $y$, y
$s=\sqrt{\hbar/2m\omega}$. La energía sin perturbar es $(n_a+n_b+1)\hbar\omega$.
Los elementos de matriz de $\hat x^2$ son

$$
\begin{aligned}\langle n|\hat x^2|n\rangle&=s^2(2n+1)\\ \langle n+2|\hat x^2|n\rangle&=s^2\sqrt{(n+1)(n+2)}\\ \langle n-2|\hat x^2|n\rangle&=s^2\sqrt{n(n-1)}\end{aligned}
$$

**Primer orden.** El elemento diagonal es el producto de los dos valores medios:

$$
E^{(1)}_{n_a,n_b}=\gamma\left(\frac{\hbar}{2m\omega}\right)^2(2n_a+1)(2n_b+1)
$$

**Segundo orden.** La perturbación conecta el estado con otros en los que $n_a$,
$n_b$ o ambos cambian en dos unidades. Desde el fundamental hay tres:

| Estado final | $\langle k\lvert\hat H_1\rvert0,0\rangle$ | $E_0-E_k$       |
| ------------ | ----------------------------------------- | --------------- |
| $(2,0)$      | $\sqrt2\,\gamma s^4$                      | $-2\hbar\omega$ |
| $(0,2)$      | $\sqrt2\,\gamma s^4$                      | $-2\hbar\omega$ |
| $(2,2)$      | $2\gamma s^4$                             | $-4\hbar\omega$ |

$$
E^{(2)}_{0,0}=-\frac{\gamma^2s^8}{\hbar\omega}(1+1+1)=-\frac{3\gamma^2}{\hbar\omega}\left(\frac{\hbar}{2m\omega}\right)^4
$$

Los estados $(1,0)$ y $(0,1)$ tienen la misma energía, pero la paridad en $x$ y
en $y$ impide que $\hat H_1$ los mezcle. Para cada uno, los tres estados finales
aportan $3$, $9$ y $3$:

$$
E^{(2)}_{1,0}=E^{(2)}_{0,1}=-\frac{15\gamma^2}{\hbar\omega}\left(\frac{\hbar}{2m\omega}\right)^4
$$

**Niveles con degeneración.** Desde $n_a+n_b=2$, la perturbación conecta estados
de igual energía, como $(2,0)$ y $(0,2)$. Allí primero hay que diagonalizar
$\hat H_1$ dentro del nivel. En $n_a+n_b=2$, con la base $(2,0),(1,1),(0,2)$,

$$
\hat H_1=\gamma s^4\begin{pmatrix}5&0&2\\0&9&0\\2&0&5\end{pmatrix}
$$

y las correcciones de primer orden son $3\gamma s^4$, $7\gamma s^4$ y $9\gamma
s^4$.

{{< /details >}}

## Problema 2

Se tienen electrones en un pozo de potencial de longitud $L$ y de barreras
infinitas de la forma

$$
V(x)=\begin{cases}+\infty,&x\lt0\\ 0,&0\lt x\lt L\\ +\infty,&x\gt L\end{cases}
$$

Sobre el sistema actúa un potencial perturbante dado por

$$
H_1(x)=\begin{cases}0,&x\lt0\\ A_0\operatorname{sen}(\pi x/L),&0\lt x\lt L\\ 0,&x\gt L\end{cases}
$$

Calcule la corrección a los autovalores de energía en primer y segundo orden del
estado fundamental y del primer estado excitado.

{{< details "Solución" >}}

Las autofunciones son $\varphi_n=\sqrt{2/L}\operatorname{sen}(n\pi x/L)$ y
$E_n^{(0)}=n^2\varepsilon$, con $\varepsilon=\pi^2\hbar^2/2mL^2$. Si $k-n$ es
par,

$$
\langle k|H_1|n\rangle=-\frac{8A_0}{\pi}\,\frac{kn}{\left[(k-n)^2-1\right]\left[(k+n)^2-1\right]}
$$

Si $k-n$ es impar, el elemento es cero.

**Primer orden.** Con $k=n$ la expresión se reduce a
$\dfrac{8A_0}{\pi}\dfrac{n^2}{4n^2-1}$:

$$
E_1^{(1)}=\frac{8A_0}{3\pi}\approx0{,}849A_0,\qquad E_2^{(1)}=\frac{32A_0}{15\pi}\approx0{,}679A_0
$$

**Segundo orden, estado fundamental.** Aportan $k=3,5,7,\ldots$:

$$
E_1^{(2)}=-\frac{A_0^2}{\varepsilon}\left[\frac18\left(\frac{8}{15\pi}\right)^2+\frac{1}{24}\left(\frac{8}{105\pi}\right)^2+\cdots\right]\approx-3{,}63\times10^{-3}\,\frac{A_0^2}{\varepsilon}
$$

**Segundo orden, primer estado excitado.** Aportan $k=4,6,8,\ldots$:

$$
E_2^{(2)}=-\frac{A_0^2}{\varepsilon}\left[\frac{1}{12}\left(\frac{64}{105\pi}\right)^2+\frac{1}{32}\left(\frac{32}{315\pi}\right)^2+\cdots\right]\approx-3{,}17\times10^{-3}\,\frac{A_0^2}{\varepsilon}
$$

En ambos casos el primer término de la serie da casi todo el resultado. En
función de los datos,

$$
E_1^{(2)}\approx-7{,}35\times10^{-4}\,\frac{mL^2A_0^2}{\hbar^2},\qquad E_2^{(2)}\approx-6{,}43\times10^{-4}\,\frac{mL^2A_0^2}{\hbar^2}
$$

{{< /details >}}

## Problema 3

Un campo oscilante se propaga a través de un medio dieléctrico. Calcule el
índice de refracción del medio.

{{< details "Solución" >}}

**Modelo.** El medio tiene $N$ átomos por unidad de volumen, cada uno con un
electrón en el estado $|i\rangle$. El campo $\mathcal E(t)=\mathcal
E_0\cos\omega t$ apunta en $x$, varía poco dentro del átomo y su frecuencia está
lejos de toda resonancia. La perturbación es

$$
\hat H_1=e\hat x\,\mathcal E_0\cos\omega t
$$

**Amplitudes.** A primer orden, con $\omega_{ni}=(E_n-E_i)/\hbar$, la parte que
sigue al campo es

$$
c_n^{(1)}(t)=-\frac{e\mathcal E_0\langle n|\hat x|i\rangle}{2\hbar}\left[\frac{e^{i(\omega_{ni}+\omega)t}}{\omega_{ni}+\omega}+\frac{e^{i(\omega_{ni}-\omega)t}}{\omega_{ni}-\omega}\right]
$$

**Dipolo inducido.** El dipolo medio es $\langle p\rangle=-e\langle\hat
x\rangle$. A primer orden en el campo,

$$
\langle p\rangle=-2e\operatorname{Re}\sum_n\langle i|\hat x|n\rangle\,c_n^{(1)}(t)\,e^{-i\omega_{ni}t}
$$

$$
\langle p\rangle=\frac{e^2}{\hbar}\sum_n|\langle n|\hat x|i\rangle|^2\left[\frac{1}{\omega_{ni}-\omega}+\frac{1}{\omega_{ni}+\omega}\right]\mathcal E_0\cos\omega t
$$

**Índice.** La polarización es $P=N\langle p\rangle=\epsilon_0\chi\mathcal E$, y
en un medio no magnético $n^2=1+\chi$. Por tanto,

$$
n(\omega)=\sqrt{1+\frac{2Ne^2}{\epsilon_0\hbar}\sum_n\frac{\omega_{ni}|\langle n|\hat x|i\rangle|^2}{\omega_{ni}^2-\omega^2}}
$$

Si el medio es diluido, la raíz se aproxima por $1+\chi/2$. Si $|i\rangle$ es el
estado fundamental y $\omega$ es menor que todas las $\omega_{ni}$, el índice
crece con la frecuencia: es la dispersión normal.

{{< /details >}}

## Problema 4

Se tienen tres partículas indistinguibles. Calcule el vector de estado del
sistema de tres cuerpos cuando:

- (a) son bosones;
- (b) son fermiones.

Verifique en ambos casos que los operadores de intercambio $\hat P_{12}$, $\hat
P_{13}$ y $\hat P_{23}$ tienen sus autovalores correspondientes.

{{< details "Solución" >}}

Sean $a$, $b$ y $c$ tres estados distintos y ortonormales de una partícula. Se
escribe $|abc\rangle=|1,a\rangle\otimes|2,b\rangle\otimes|3,c\rangle$.

**(a) Bosones.** El estado es la suma simétrica de las seis permutaciones:

$$
|S\rangle=\frac{1}{\sqrt6}\left(|abc\rangle+|bca\rangle+|cab\rangle+|bac\rangle+|acb\rangle+|cba\rangle\right)
$$

El operador $\hat P_{12}$ intercambia los dos primeros lugares:

$$
\hat P_{12}|S\rangle=\frac{1}{\sqrt6}\left(|bac\rangle+|cba\rangle+|acb\rangle+|abc\rangle+|cab\rangle+|bca\rangle\right)=|S\rangle
$$

Son los mismos seis términos en otro orden. Con $\hat P_{13}$ y $\hat P_{23}$
ocurre lo mismo, de modo que los tres autovalores son $+1$.

Si hay estados repetidos cambia la norma. Con dos partículas en $a$ y una en $b$
el estado es $\frac{1}{\sqrt3}(|aab\rangle+|aba\rangle+|baa\rangle)$, y con las
tres en $a$ es $|aaa\rangle$.

**(b) Fermiones.** El estado es el determinante de Slater:

$$
|A\rangle=\frac{1}{\sqrt6}\left(|abc\rangle+|bca\rangle+|cab\rangle-|bac\rangle-|acb\rangle-|cba\rangle\right)
$$

$$
\hat P_{12}|A\rangle=\frac{1}{\sqrt6}\left(|bac\rangle+|cba\rangle+|acb\rangle-|abc\rangle-|cab\rangle-|bca\rangle\right)=-|A\rangle
$$

$$
\hat P_{13}|A\rangle=\frac{1}{\sqrt6}\left(|cba\rangle+|acb\rangle+|bac\rangle-|cab\rangle-|bca\rangle-|abc\rangle\right)=-|A\rangle
$$

$$
\hat P_{23}|A\rangle=\frac{1}{\sqrt6}\left(|acb\rangle+|bac\rangle+|cba\rangle-|bca\rangle-|abc\rangle-|cab\rangle\right)=-|A\rangle
$$

Los tres autovalores son $-1$. Si dos estados son iguales, $|A\rangle=0$: es el
principio de exclusión de Pauli.

{{< /details >}}

## Problema 5

Se tiene una cadena lineal finita de tres sitios atómicos con orbitales tipo $s$
y un electrón de valencia por sitio. Calcule los autovalores y autoestados de
energía si se considera el acoplamiento a primeros vecinos y se usa el método
_tight binding_.

{{< details "Solución" >}}

Sean $E_0$ la energía del orbital $s$ y $-t$ la energía de acoplamiento entre
vecinos, con $t\gt0$. En la base $|1\rangle,|2\rangle,|3\rangle$,

$$
\hat H=\begin{pmatrix}E_0&-t&0\\-t&E_0&-t\\0&-t&E_0\end{pmatrix}
$$

**Autovalores.** Con $x=E_0-E$, la ecuación secular es

$$
\det(\hat H-E)=x(x^2-t^2)-t^2x=x(x^2-2t^2)=0
$$

$$
E_1=E_0-\sqrt2\,t,\qquad E_2=E_0,\qquad E_3=E_0+\sqrt2\,t
$$

**Autoestados.** Al reemplazar cada autovalor y normalizar,

$$
\begin{aligned}|E_1\rangle&=\frac12\left(|1\rangle+\sqrt2\,|2\rangle+|3\rangle\right)\\ |E_2\rangle&=\frac{1}{\sqrt2}\left(|1\rangle-|3\rangle\right)\\ |E_3\rangle&=\frac12\left(|1\rangle-\sqrt2\,|2\rangle+|3\rangle\right)\end{aligned}
$$

En el estado fundamental, dos de los tres electrones ocupan $|E_1\rangle$ con
espines opuestos y el tercero ocupa $|E_2\rangle$. La energía total es
$3E_0-2\sqrt2\,t$.

{{< /details >}}

## Problema 6

Se tienen dos ensembles de partículas de espín 1, dados por

$$
|\alpha\rangle=\frac14|1,+1\rangle+\frac12|1,0\rangle+\frac14|1,-1\rangle
$$

y por

$$
\begin{aligned}|\alpha\rangle&=|1,+1\rangle\langle1,+1|\alpha\rangle+|1,0\rangle\langle1,0|\alpha\rangle+|1,-1\rangle\langle1,-1|\alpha\rangle\\ &=c_1|1,+1\rangle+c_0|1,0\rangle+c_{-1}|1,-1\rangle\end{aligned}
$$

donde

$$
|1,+1\rangle=\begin{pmatrix}1\\0\\0\end{pmatrix},\qquad|1,0\rangle=\begin{pmatrix}0\\1\\0\end{pmatrix},\qquad|1,-1\rangle=\begin{pmatrix}0\\0\\1\end{pmatrix}
$$

- (a) Calcule la matriz de densidad y el valor esperado de $\hat S_z$ usando
  ambos ensembles, donde

$$
\hat S_z=\hbar\begin{pmatrix}1&0&0\\0&0&0\\0&0&-1\end{pmatrix}
$$

- (b) Considere un campo magnético constante $\vec B=(0,0,B)$ en una región por
  donde atraviesan los dos ensembles de partículas de espín 1. Calcule la matriz
  de densidad $\rho(t)$ para ambos ensembles.

**Nota:** los coeficientes $\frac14$, $\frac12$ y $\frac14$ suman $1$, pero sus
cuadrados no. La solución los toma como las poblaciones de una mezcla, no como
amplitudes.

{{< details "Solución" >}}

**(a) Primer ensemble.** Es una mezcla con poblaciones $\frac14$, $\frac12$ y
$\frac14$:

$$
\rho=\frac14|1,+1\rangle\langle1,+1|+\frac12|1,0\rangle\langle1,0|+\frac14|1,-1\rangle\langle1,-1|=\begin{pmatrix}\frac14&0&0\\0&\frac12&0\\0&0&\frac14\end{pmatrix}
$$

$$
\operatorname{tr}\rho^2=\frac{1}{16}+\frac14+\frac{1}{16}=\frac38\lt1,\qquad\langle\hat S_z\rangle=\operatorname{tr}(\rho\hat S_z)=\hbar\left(\frac14-\frac14\right)=0
$$

**(a) Segundo ensemble.** Es un estado puro,
$\rho=|\alpha\rangle\langle\alpha|$, con $|c_1|^2+|c_0|^2+|c_{-1}|^2=1$:

$$
\rho=\begin{pmatrix}|c_1|^2&c_1c_0^\ast&c_1c_{-1}^\ast\\ c_0c_1^\ast&|c_0|^2&c_0c_{-1}^\ast\\ c_{-1}c_1^\ast&c_{-1}c_0^\ast&|c_{-1}|^2\end{pmatrix}
$$

$$
\operatorname{tr}\rho^2=1,\qquad\langle\hat S_z\rangle=\hbar\left(|c_1|^2-|c_{-1}|^2\right)
$$

Por ejemplo, con los tres coeficientes iguales a $1/\sqrt3$, todos los elementos
de $\rho$ valen $\frac13$ y $\langle\hat S_z\rangle=0$. Los dos ensembles dan
entonces el mismo $\langle\hat S_z\rangle$, y se distinguen por los elementos no
diagonales.

**(b) Evolución.** La energía de interacción con el campo es $\hat H=-\gamma
B\hat S_z=-\omega_0\hat S_z$, donde $\gamma$ es la razón giromagnética y
$\omega_0=\gamma B$. El operador de evolución es diagonal:

$$
\hat U(t)=e^{-i\hat Ht/\hbar}=\begin{pmatrix}e^{i\omega_0t}&0&0\\0&1&0\\0&0&e^{-i\omega_0t}\end{pmatrix}
$$

Con $\rho(t)=\hat U\rho(0)\hat U^\dagger$, cada elemento adquiere una fase:

$$
\rho_{mm'}(t)=\rho_{mm'}(0)\,e^{i\omega_0(m-m')t}
$$

En la mezcla sólo hay elementos diagonales, y $\rho(t)=\rho(0)$. En el estado
puro,

$$
\rho(t)=\begin{pmatrix}|c_1|^2&c_1c_0^\ast e^{i\omega_0t}&c_1c_{-1}^\ast e^{2i\omega_0t}\\ c_0c_1^\ast e^{-i\omega_0t}&|c_0|^2&c_0c_{-1}^\ast e^{i\omega_0t}\\ c_{-1}c_1^\ast e^{-2i\omega_0t}&c_{-1}c_0^\ast e^{-i\omega_0t}&|c_{-1}|^2\end{pmatrix}
$$

En ambos casos $\langle\hat S_z\rangle$ no cambia con el tiempo. En el estado
puro, los elementos no diagonales hacen que $\langle\hat S_x\rangle$ y
$\langle\hat S_y\rangle$ giren alrededor de $z$ con frecuencia $\omega_0$.

{{< /details >}}
