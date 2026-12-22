---
title: "Mecánica Cuántica I: examen parcial 2021-II"
layout: "exam"
exam: "Examen parcial"
semester: "2021-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1sslNvARya6xoEocxfWQF8CnJuv36YLaG/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

a) Determine los autovalores y autovectores de la matriz dada por

$$
\hat{A} = \begin{pmatrix}
a & -bi & 0 & 0 \\
bi & a & -bi & 0 \\
0 & bi & a & -bi \\
0 & 0 & bi & a
\end{pmatrix},
$$

donde $a$ y $b$ son constantes.

b) Calcule la inversa de la matriz

$$
\hat{B} = \begin{pmatrix}
a & -bi & 0 \\
bi & a & -bi \\
0 & bi & a
\end{pmatrix}.
$$

{{< details "Solución" >}}

**a)** Escribimos $\hat{A} = a\,I + b\,T$. Los autovectores de $\hat{A}$ son los
de $T$, y si $T\mathbf{v} = \mu\mathbf{v}$, el autovalor de $\hat{A}$ es $a +
b\mu$.

La ecuación $T\mathbf{v} = \mu\mathbf{v}$, componente por componente, es

$$
i\,v_{j-1} - i\,v_{j+1} = \mu\,v_j, \qquad v_0 = v_5 = 0.
$$

Con el cambio $v_j = i^{\,j-1} s_j$ las fases desaparecen y queda

$$
s_{j-1} + s_{j+1} = \mu\,s_j, \qquad s_0 = s_5 = 0.
$$

La solución que se anula en $j = 0$ es $s_j = \sin(j\alpha)$, con $\mu =
2\cos\alpha$. La condición $s_5 = 0$ da $\alpha = k\pi/5$, con $k = 1, 2, 3, 4$.
Entonces

$$
\lambda_k = a + 2b\cos\frac{k\pi}{5}.
$$

Con el número $\varphi = \frac{1 + \sqrt{5}}{2} \approx 1.618$, los cuatro
autovalores son

$$
\lambda_1 = a + b\varphi, \quad
\lambda_2 = a + \frac{b}{\varphi}, \quad
\lambda_3 = a - \frac{b}{\varphi}, \quad
\lambda_4 = a - b\varphi.
$$

Los autovectores normalizados, con $N = \frac{1}{\sqrt{2(1 + \varphi^2)}}$, son

$$
\mathbf{v}_1 = N\begin{pmatrix} 1 \\ i\varphi \\ -\varphi \\ -i \end{pmatrix},
\quad
\mathbf{v}_2 = N\begin{pmatrix} \varphi \\ i \\ 1 \\ i\varphi \end{pmatrix},
$$

$$
\mathbf{v}_3 = N\begin{pmatrix} \varphi \\ -i \\ 1 \\ -i\varphi \end{pmatrix},
\quad
\mathbf{v}_4 = N\begin{pmatrix} 1 \\ -i\varphi \\ -\varphi \\ i \end{pmatrix}.
$$

Si $a$ y $b$ son reales, $\hat{A}$ es hermítica. Por eso los autovalores salen
reales y los autovectores, ortogonales.

**b)** El determinante, desarrollado por la primera fila, es

$$
\det\hat{B} = a(a^2 - b^2) - ab^2 = a(a^2 - 2b^2).
$$

La inversa existe si $a \neq 0$ y $a^2 \neq 2b^2$. Con la matriz adjunta,

$$
\hat{B}^{-1} = \frac{1}{a(a^2 - 2b^2)}
\begin{pmatrix}
a^2 - b^2 & iab & -b^2 \\
-iab & a^2 & iab \\
-b^2 & -iab & a^2 - b^2
\end{pmatrix}.
$$

Al multiplicar $\hat{B}\hat{B}^{-1}$ se obtiene la identidad.

{{< /details >}}

## Problema 2

a) Determine los autoestados de $\hat{S}_n = \hat{\mathbf{S}} \cdot \mathbf{n}$
para partículas de espín 1, donde el operador de espín $\hat{\mathbf{S}} =
\hat{S}_x\mathbf{i} + \hat{S}_y\mathbf{j} + \hat{S}_z\mathbf{k}$ y $\mathbf{n} =
\sin\theta\cos\phi\,\mathbf{i} + \sin\theta\sin\phi\,\mathbf{j} +
\cos\theta\,\mathbf{k}$.

b) Determine la forma matricial de $\hat{S}_n$ y las matrices de transformación
a $\hat{S}_x$, $\hat{S}_y$ y $\hat{S}_z$.

{{< details "Solución" >}}

Conviene empezar por la matriz de $\hat{S}_n$, porque con ella se hallan los
autoestados. Usamos la base $|1\rangle$, $|0\rangle$, $|-1\rangle$ de
$\hat{S}_z$.

**b)** Para espín 1,

$$
\hat{S}_x = \frac{\hbar}{\sqrt{2}}
\begin{pmatrix} 0 & 1 & 0 \\ 1 & 0 & 1 \\ 0 & 1 & 0 \end{pmatrix},
\quad
\hat{S}_y = \frac{\hbar}{\sqrt{2}}
\begin{pmatrix} 0 & -i & 0 \\ i & 0 & -i \\ 0 & i & 0 \end{pmatrix},
$$

$$
\hat{S}_z = \hbar
\begin{pmatrix} 1 & 0 & 0 \\ 0 & 0 & 0 \\ 0 & 0 & -1 \end{pmatrix}.
$$

Al sumar cada una por su componente de $\mathbf{n}$,

$$
\hat{S}_n = \hbar\begin{pmatrix}
\cos\theta & \frac{\sin\theta}{\sqrt{2}}e^{-i\phi} & 0 \\
\frac{\sin\theta}{\sqrt{2}}e^{i\phi} & 0 & \frac{\sin\theta}{\sqrt{2}}e^{-i\phi} \\
0 & \frac{\sin\theta}{\sqrt{2}}e^{i\phi} & -\cos\theta
\end{pmatrix}.
$$

**a)** La ecuación característica es $\lambda(\lambda^2 - \hbar^2) = 0$, así que
los autovalores son $\hbar$, $0$ y $-\hbar$. Los autoestados normalizados son

$$
|1\rangle_n = \begin{pmatrix}
\frac{1 + \cos\theta}{2}e^{-i\phi} \\ \frac{\sin\theta}{\sqrt{2}} \\
\frac{1 - \cos\theta}{2}e^{i\phi}
\end{pmatrix},
\quad
|0\rangle_n = \begin{pmatrix}
-\frac{\sin\theta}{\sqrt{2}}e^{-i\phi} \\ \cos\theta \\
\frac{\sin\theta}{\sqrt{2}}e^{i\phi}
\end{pmatrix},
$$

$$
|-1\rangle_n = \begin{pmatrix}
\frac{1 - \cos\theta}{2}e^{-i\phi} \\ -\frac{\sin\theta}{\sqrt{2}} \\
\frac{1 + \cos\theta}{2}e^{i\phi}
\end{pmatrix}.
$$

**Matrices de transformación.** La matriz $U(\theta, \phi)$ que tiene estos tres
autoestados como columnas es unitaria y cumple

$$
\hat{S}_n = U\,\hat{S}_z\,U^\dagger.
$$

Cada eje sale al elegir los ángulos:

- Eje $x$: $\theta = \pi/2$, $\phi = 0$.
- Eje $y$: $\theta = \pi/2$, $\phi = \pi/2$.
- Eje $z$: $\theta = 0$. La matriz es diagonal y solo contiene fases. Con
  $\phi = 0$ es la identidad.

$$
U_x = \begin{pmatrix}
\frac{1}{2} & -\frac{1}{\sqrt{2}} & \frac{1}{2} \\
\frac{1}{\sqrt{2}} & 0 & -\frac{1}{\sqrt{2}} \\
\frac{1}{2} & \frac{1}{\sqrt{2}} & \frac{1}{2}
\end{pmatrix},
\quad
U_y = \begin{pmatrix}
-\frac{i}{2} & \frac{i}{\sqrt{2}} & -\frac{i}{2} \\
\frac{1}{\sqrt{2}} & 0 & -\frac{1}{\sqrt{2}} \\
\frac{i}{2} & \frac{i}{\sqrt{2}} & \frac{i}{2}
\end{pmatrix}.
$$

Con ellas, $\hat{S}_x = U_x\hat{S}_zU_x^\dagger$ y $\hat{S}_y =
U_y\hat{S}_zU_y^\dagger$.

{{< /details >}}

## Problema 3

Expresar el momento angular intrínseco total o espín total $s = 0$ de dos
partículas de espín 1/2 que se encuentran en los estados $|{+\mathbf{n}},
{-\mathbf{n}}\rangle$ y $|{-\mathbf{n}}, {+\mathbf{n}}\rangle$, donde las
partículas simples de espín 1/2 tienen los autoestados dados por

$$
|{+\mathbf{n}}\rangle = \cos\frac{\theta}{2}\,|{+z}\rangle +
e^{i\phi}\sin\frac{\theta}{2}\,|{-z}\rangle \tag{1}
$$

$$
|{-\mathbf{n}}\rangle = \sin\frac{\theta}{2}\,|{+z}\rangle -
e^{i\phi}\cos\frac{\theta}{2}\,|{-z}\rangle \tag{2}
$$

Además calcule el operador de rotación del estado de dos partículas
correlacionadas de espín total $s = 0$ alrededor del eje $\mathbf{n}$ y un
ángulo $\xi$.

{{< details "Solución" >}}

**Estado en la base de n.** En la base de $z$, el estado de espín total cero es

$$
|0, 0\rangle = \frac{1}{\sqrt{2}}\left(|{+z}, {-z}\rangle -
|{-z}, {+z}\rangle\right).
$$

Calculamos la misma combinación con los estados (1) y (2). Los términos $|{+z},
{+z}\rangle$ y $|{-z}, {-z}\rangle$ se cancelan, y quedan

$$
|{+\mathbf{n}}, {-\mathbf{n}}\rangle - |{-\mathbf{n}}, {+\mathbf{n}}\rangle =
-e^{i\phi}\left(\cos^2\frac{\theta}{2} + \sin^2\frac{\theta}{2}\right)
\left(|{+z}, {-z}\rangle - |{-z}, {+z}\rangle\right).
$$

Por lo tanto,

$$
|0, 0\rangle = -\frac{e^{-i\phi}}{\sqrt{2}}
\left(|{+\mathbf{n}}, {-\mathbf{n}}\rangle -
|{-\mathbf{n}}, {+\mathbf{n}}\rangle\right).
$$

El factor $-e^{-i\phi}$ es una fase global y no cambia ninguna medición. El
estado tiene la misma forma en cualquier eje: los dos espines siempre salen
opuestos.

**Rotación.** El operador de rotación de las dos partículas es

$$
\hat{R}(\xi\mathbf{n}) = e^{-i(\hat{S}_{1n} + \hat{S}_{2n})\xi/\hbar} =
e^{-i\hat{S}_{1n}\xi/\hbar}\,e^{-i\hat{S}_{2n}\xi/\hbar}.
$$

Cada partícula con espín $\pm\hbar/2$ sobre $\mathbf{n}$ gana la fase $e^{\mp
i\xi/2}$. Entonces

$$
\hat{R}\,|{+\mathbf{n}}, {-\mathbf{n}}\rangle =
e^{-i\xi/2}e^{i\xi/2}\,|{+\mathbf{n}}, {-\mathbf{n}}\rangle =
|{+\mathbf{n}}, {-\mathbf{n}}\rangle,
$$

y lo mismo ocurre con $|{-\mathbf{n}}, {+\mathbf{n}}\rangle$. En consecuencia

$$
\hat{R}(\xi\mathbf{n})\,|0, 0\rangle = |0, 0\rangle.
$$

Sobre el estado $s = 0$, el operador de rotación es la identidad para cualquier
eje y cualquier ángulo.

{{< /details >}}

## Problema 4

El operador

$$
\hat{R}(\theta\mathbf{i}) = e^{-\hat{S}_x\theta/\hbar}
$$

rota los autoestados de espín un ángulo $\theta$ contra las agujas del reloj
alrededor del eje $x$.

a) Demostrar que el operador de rotación puede ser expresado en la forma

$$
\hat{R}(\theta\mathbf{i}) = \cos\frac{\theta}{2} -
\frac{2i}{\hbar}\hat{S}_x\sin\frac{\theta}{2}.
$$

_Sugerencia_: Usar los autoestados $|{+\mathbf{z}}\rangle$ y
$|{-\mathbf{z}}\rangle$ como bases. Expandir el operador
$\hat{R}(\theta\mathbf{i})$ en una serie de Taylor y examinar explícitamente
$\hat{S}_x^2$, $\hat{S}_x^3$, y así sucesivamente.

b) Determine cuál de los resultados $|\alpha_{12}^{(+)}\rangle$ o
$|\alpha_{12}^{(-)}\rangle$ de la medición del estado de Bell por Alice produce
un estado $|\alpha\rangle$ para la partícula medida por Bob que está rotado por
el operador $\hat{R}(\pi\mathbf{i})$.

c) Determine cuál de los resultados de la medición por Alice de los estados de
Bell produce un estado de la partícula de Bob que está rotado sobre el estado
$|\alpha\rangle$ por el operador $\hat{R}(\pi\mathbf{k})$.

{{< details "Solución" >}}

Al exponente del enunciado le falta la unidad imaginaria. El operador de
rotación es $\hat{R}(\theta\mathbf{i}) = e^{-i\hat{S}_x\theta/\hbar}$, y solo
así se llega a la expresión de la parte a).

**a)** En la base de $z$, para espín 1/2,

$$
\hat{S}_x = \frac{\hbar}{2}\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix},
\qquad
\hat{S}_x^2 = \left(\frac{\hbar}{2}\right)^2 I,
\qquad
\hat{S}_x^3 = \left(\frac{\hbar}{2}\right)^2\hat{S}_x.
$$

Las potencias pares son múltiplos de la identidad y las impares, de $\hat{S}_x$.
En la serie de Taylor separamos unas de otras:

$$
\hat{R} = \sum_{n\ \text{par}}\frac{1}{n!}\left(-\frac{i\theta}{2}\right)^n +
\frac{2}{\hbar}\hat{S}_x
\sum_{n\ \text{impar}}\frac{1}{n!}\left(-\frac{i\theta}{2}\right)^n.
$$

La primera suma es $\cos(\theta/2)$ y la segunda es $-i\sin(\theta/2)$. Queda

$$
\hat{R}(\theta\mathbf{i}) = \cos\frac{\theta}{2} -
\frac{2i}{\hbar}\hat{S}_x\sin\frac{\theta}{2}.
$$

**b)** El enunciado no define los estados de Bell ni el par que comparten Alice
y Bob. Usamos la teleportación habitual: Alice tiene la partícula 1 en el estado
$|\alpha\rangle = a|{+z}\rangle + b|{-z}\rangle$, y las partículas 2 (de Alice)
y 3 (de Bob) están en el estado de espín total cero. Los estados de Bell de las
partículas 1 y 2 son

$$
|\Psi^{(\pm)}\rangle = \frac{|{+z}, {-z}\rangle \pm |{-z}, {+z}\rangle}{\sqrt{2}},
\qquad
|\Phi^{(\pm)}\rangle = \frac{|{+z}, {+z}\rangle \pm |{-z}, {-z}\rangle}{\sqrt{2}}.
$$

Al escribir el estado de las tres partículas con esos estados de Bell, a la
partícula de Bob le corresponde, salvo una fase global:

| Resultado de Alice        | Estado de Bob                             |
| ------------------------- | ----------------------------------------- |
| $\lvert\Psi^{(-)}\rangle$ | $a\lvert{+z}\rangle + b\lvert{-z}\rangle$ |
| $\lvert\Psi^{(+)}\rangle$ | $a\lvert{+z}\rangle - b\lvert{-z}\rangle$ |
| $\lvert\Phi^{(-)}\rangle$ | $b\lvert{+z}\rangle + a\lvert{-z}\rangle$ |
| $\lvert\Phi^{(+)}\rangle$ | $b\lvert{+z}\rangle - a\lvert{-z}\rangle$ |

Con $\theta = \pi$, la parte a) da $\hat{R}(\pi\mathbf{i}) =
-\frac{2i}{\hbar}\hat{S}_x$, que intercambia $|{+z}\rangle$ y $|{-z}\rangle$ y
agrega el factor $-i$. El estado de Bob es entonces $|\alpha\rangle$ rotado
cuando Alice obtiene $|\Phi^{(-)}\rangle$: el resultado con el signo menos.

Otra rotación igual devuelve el estado original, salvo una fase, así que Bob
recupera $|\alpha\rangle$ si aplica $\hat{R}(\pi\mathbf{i})$ a su partícula.

**c)** Del mismo modo,

$$
\hat{R}(\pi\mathbf{k}) = e^{-i\hat{S}_z\pi/\hbar} =
-i\begin{pmatrix} 1 & 0 \\ 0 & -1 \end{pmatrix}.
$$

Este operador cambia el signo de $b$ con respecto al de $a$. Es lo que ocurre
cuando Alice obtiene $|\Psi^{(+)}\rangle$.

{{< /details >}}

## Problema 5

El aniquilamiento de un positronio en el estado fundamental produce dos fotones
que viajan en direcciones opuestas en el sistema de referencia del positronio a
lo largo de la dirección $z$. El estado de polarización del sistema de dos
fotones está dado por

$$
|\alpha\rangle = \frac{1}{\sqrt{2}}|R, R\rangle - \frac{1}{\sqrt{2}}|L, L\rangle.
$$

a) ¿Cuál es la probabilidad de que en una medición del estado de polarización
circular de dos fotones se encontrarían ambos hacia la derecha?

b) ¿Cuál es la probabilidad de que el primer fotón se encuentre en polarización
$x$ y el segundo fotón se encuentre en polarización $y$, tal que el sistema se
encuentre en el estado $|x, y\rangle$? ¿Cuál es la probabilidad de que se
encuentre en el estado $|y, x\rangle$?

c) Compare la probabilidad para que dos fotones se encuentren en el estado $|x,
x\rangle$ o en el estado $|y, y\rangle$ con el cual se obtendría el estado de
dos fotones $|R, R\rangle$ o $|L, L\rangle$ en vez de la superposición de
$|\alpha\rangle$.

**Nota**: Puesto que los fotones viajan en direcciones opuestas a lo largo del
eje $z$, si el fotón 1 viaja en la dirección positiva del eje $z$, entonces el
fotón 2 viaja hacia la dirección negativa del eje $z$. Consecuentemente,

$$
|R\rangle_2 = \frac{1}{\sqrt{2}}|x\rangle_2 - \frac{i}{\sqrt{2}}|y\rangle_2
\quad \text{y} \quad
|L\rangle_2 = \frac{1}{\sqrt{2}}|x\rangle_2 + \frac{i}{\sqrt{2}}|y\rangle_2.
$$

{{< details "Solución" >}}

**a)** La amplitud es $\langle R, R|\alpha\rangle = 1/\sqrt{2}$, y la
probabilidad es $1/2$.

**b)** Para el fotón 1, $|R\rangle_1 = \frac{1}{\sqrt{2}}(|x\rangle_1 +
i|y\rangle_1)$ y $|L\rangle_1 = \frac{1}{\sqrt{2}}(|x\rangle_1 - i|y\rangle_1)$.
Con la nota para el fotón 2,

$$
|R, R\rangle = \frac{1}{2}\left(|x, x\rangle - i|x, y\rangle + i|y, x\rangle +
|y, y\rangle\right),
$$

$$
|L, L\rangle = \frac{1}{2}\left(|x, x\rangle + i|x, y\rangle - i|y, x\rangle +
|y, y\rangle\right).
$$

En la resta se cancelan $|x, x\rangle$ y $|y, y\rangle$:

$$
|\alpha\rangle = \frac{i}{\sqrt{2}}\left(|y, x\rangle - |x, y\rangle\right).
$$

La probabilidad de $|x, y\rangle$ es $1/2$ y la de $|y, x\rangle$ también es
$1/2$.

**c)** En el estado $|\alpha\rangle$, las probabilidades de $|x, x\rangle$ y de
$|y, y\rangle$ son cero. Las polarizaciones lineales de los dos fotones siempre
salen perpendiculares.

Si el estado fuera solo $|R, R\rangle$ o solo $|L, L\rangle$, cada uno de los
cuatro resultados tendría probabilidad $\left|\frac{1}{2}\right|^2 =
\frac{1}{4}$. La diferencia viene de la interferencia entre los dos términos de
$|\alpha\rangle$, y una medición de polarización lineal permite distinguir los
casos.

{{< /details >}}
