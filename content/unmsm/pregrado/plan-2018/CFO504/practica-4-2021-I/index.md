---
title: "Física Matemática III: cuarta práctica 2021-I"
layout: "exam"
exam: "Cuarta práctica calificada"
semester: "2021-I"
author: "juan-carlos-gonzalez-gonzalez"
original: "https://drive.google.com/file/d/1X_qjz-GWWmXDHFcFrpQWWy_1UzbMzEPS/view"
date: 2026-12-22
draft: false
math: true
---

Práctica de setiembre de 2021.

## Problema 1

**Aproximación de Born de primer orden.** Encuentre los vectores propios en el
problema de dos péndulos acoplados que se muestra en la figura, el cual está
perturbado por un resorte adicional débil ($k' \ll k$, y $k' \ll mg/L$).

{{< img src="pendulos.png" alt="Dos péndulos iguales de longitud L y masa m, con ángulos θ1 y θ2, unidos por un resorte fuerte k; la segunda masa está unida a la pared derecha por un resorte débil k'" >}}

{{< details "Solución" >}}

Para ángulos pequeños las ecuaciones de movimiento son

$$
\ddot\theta_1 = -\frac{g}{L}\theta_1 - \frac{k}{m}(\theta_1-\theta_2)
$$

$$
\ddot\theta_2 = -\frac{g}{L}\theta_2 - \frac{k}{m}(\theta_2-\theta_1) - \frac{k'}{m}\theta_2
$$

Con $\theta_i = v_ie^{i\omega t}$ el problema de valores propios es $(A+B)v =
\omega^2v$, donde

$$
A = \begin{pmatrix} g/L+k/m & -k/m \\ -k/m & g/L+k/m \end{pmatrix}, \qquad
B = \begin{pmatrix} 0 & 0 \\ 0 & k'/m \end{pmatrix}
$$

**Sin perturbación.** Los modos de $A$ son

$$
v_1 = \frac{1}{\sqrt2}\begin{pmatrix}1\\1\end{pmatrix},\ \ \omega_1^2 = \frac{g}{L};
\qquad
v_2 = \frac{1}{\sqrt2}\begin{pmatrix}1\\-1\end{pmatrix},\ \ \omega_2^2 = \frac{g}{L}+\frac{2k}{m}
$$

**Primer orden.** Los elementos de la perturbación son $B_{11} = B_{22} = k'/2m$
y $B_{12} = B_{21} = -k'/2m$. Los dos valores propios suben en $k'/2m$:

$$
\omega_1^2 \approx \frac{g}{L} + \frac{k'}{2m}, \qquad
\omega_2^2 \approx \frac{g}{L} + \frac{2k}{m} + \frac{k'}{2m}
$$

Los vectores propios se corrigen con

$$
v_1' = v_1 + \frac{B_{21}}{\omega_1^2-\omega_2^2}\,v_2 = v_1 + \frac{k'}{4k}\,v_2,
\qquad
v_2' = v_2 - \frac{k'}{4k}\,v_1
$$

es decir,

$$
v_1' = \frac{1}{\sqrt2}\begin{pmatrix}1+k'/4k\\1-k'/4k\end{pmatrix}, \qquad
v_2' = \frac{1}{\sqrt2}\begin{pmatrix}1-k'/4k\\-1-k'/4k\end{pmatrix}
$$

En el modo lento el péndulo sujeto a la pared oscila un poco menos que el otro.

{{< /details >}}

## Problema 2

**Aproximación de Born de primer orden.** La densidad lineal de una cuerda tensa
está expresada por

$$
\rho(x) = \rho_0\left(1+\epsilon e^{-|x|}\right)
$$

donde $\epsilon$ es un parámetro pequeño ($\epsilon \ll 1$). Una onda viajera
dada asintóticamente por $e^{-i(kx-\omega t)}$ está incidiendo desde «menos
infinito» ($k^2 = \omega^2\rho_0/T$). Calcule la sección transversal
retrodispersada ($\sigma_-$) en la aproximación de Born.

{{< details "Solución" >}}

Con $u(x,t) = y(x)e^{i\omega t}$ la ecuación de la cuerda es

$$
y'' + k^2y = -\epsilon k^2e^{-|x|}y
$$

La función de Green con ondas salientes, para el factor temporal $e^{i\omega
t}$, es

$$
G(x,x') = \frac{i}{2k}\,e^{-ik|x-x'|}
$$

En la aproximación de Born se reemplaza $y$ en el lado derecho por la onda
incidente $e^{-ikx}$:

$$
y(x) \approx e^{-ikx} - \frac{i\epsilon k}{2}\int_{-\infty}^{\infty}
e^{-ik|x-x'|}\,e^{-|x'|}\,e^{-ikx'}\,dx'
$$

Muy a la izquierda, $|x-x'| = x'-x$ y la onda dispersada es $f_-e^{ikx}$, con

$$
f_- = -\frac{i\epsilon k}{2}\int_{-\infty}^{\infty}e^{-|x'|}e^{-2ikx'}\,dx'
= -\frac{i\epsilon k}{2}\cdot\frac{2}{1+4k^2} = -\frac{i\epsilon k}{1+4k^2}
$$

La sección retrodispersada es la fracción de energía que regresa:

$$
\sigma_- = |f_-|^2 = \frac{\epsilon^2k^2}{(1+4k^2)^2}
$$

Aquí $x$ y $1/k$ se miden en la unidad de longitud que usa $e^{-|x|}$.

{{< /details >}}

## Problema 3

**Análisis tensorial.** Escriba la matriz asociada al tensor de tensiones de un
punto P dentro del cubo, que se muestra en la figura adjunta, en un sólido.
Encuentre el valor de $a$ de forma que exista un plano sobre el que no actúe
ninguna tensión.

{{< img src="cubo.png" alt="Cubo con ejes x a la derecha, y hacia arriba y z hacia el frente. En la cara derecha actúan a según x, 2 según y y 3 según z; en la cara superior, 2 según x y 1 según y; en la cara frontal, 3 según x y 3 según z" >}}

{{< details "Solución" >}}

Cada fila de la matriz corresponde a una cara del cubo. Las caras $x$, $y$ y $z$
dan

$$
\sigma = \begin{pmatrix} a & 2 & 3 \\ 2 & 1 & 0 \\ 3 & 0 & 3 \end{pmatrix}
$$

La tensión sobre un plano de normal $\mathbf n$ es $\sigma\mathbf n$. Para que
sea cero con $\mathbf n \neq 0$ se necesita

$$
\det\sigma = 3a - 12 - 9 = 3a - 21 = 0 \quad\Longrightarrow\quad a = 7
$$

Las dos últimas filas de $\sigma\mathbf n = 0$ dan $n_y = -2n_x$ y $n_z = -n_x$.
La normal del plano sin tensión es

$$
\mathbf n = \frac{1}{\sqrt6}\,(1,\,-2,\,-1)
$$

{{< /details >}}

## Problema 4

**Análisis tensorial.** Utilizando la matriz asociada al tensor de tensiones
referida a un sistema ortogonal XYZ del ejercicio 3, determine la nueva matriz
asociada al tensor de tensiones para un sistema ortogonal UVW, tal que los ejes
U y V formen $30^\circ$ con los ejes X e Y, respectivamente; y el eje W sea
coincidente con el eje Z, como se muestra en la figura.

{{< img src="ejes.png" alt="Ejes X, Y y Z con origen en P; los ejes U y V están girados 30° en sentido antihorario respecto de X e Y, y W coincide con Z" >}}

{{< details "Solución" >}}

Las filas de la matriz de rotación son los ejes nuevos expresados en los
antiguos:

$$
R = \begin{pmatrix} \sqrt3/2 & 1/2 & 0 \\ -1/2 & \sqrt3/2 & 0 \\ 0 & 0 & 1 \end{pmatrix}
$$

El tensor se transforma como $\sigma' = R\,\sigma\,R^T$. Con $a = 7$,

$$
\sigma' = \begin{pmatrix}
\frac{11}{2}+\sqrt3 & 1-\frac{3\sqrt3}{2} & \frac{3\sqrt3}{2} \\[4pt]
1-\frac{3\sqrt3}{2} & \frac{5}{2}-\sqrt3 & -\frac{3}{2} \\[4pt]
\frac{3\sqrt3}{2} & -\frac{3}{2} & 3
\end{pmatrix}
\approx \begin{pmatrix} 7.23 & -1.60 & 2.60 \\ -1.60 & 0.77 & -1.50 \\ 2.60 & -1.50 & 3 \end{pmatrix}
$$

La traza sigue siendo $11$ y el determinante sigue siendo $0$, como debe ser en
una rotación.

{{< /details >}}
