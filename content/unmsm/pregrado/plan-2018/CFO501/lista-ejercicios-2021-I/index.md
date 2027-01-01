---
title: "Óptica: lista de ejercicios 2021-I (García)"
layout: "exam"
exam: "Lista de ejercicios"
semester: "2021-I"
original: "https://drive.google.com/file/d/1VMvM9TBCKr5GGrZGkbNxr2m5s_CZbsMJ/view"
date: 2027-01-01
draft: false
math: true
---

La polarización del fotón como sistema cuántico de dos niveles: la óptica más
elemental es ya mecánica cuántica completa.

## Problema 1

Muestre que en la representación
$|\theta\rangle=\frac{1}{\sqrt2}\begin{pmatrix}e^{-i\theta}\\
e^{i\theta}\end{pmatrix}$, el observador $\hat P_\theta$ (polarización lineal
del fotón en la dirección $\theta$) es representado por la matriz:

$$
\hat P_\theta=\frac12\begin{pmatrix}1 & e^{-2i\theta}\\ e^{2i\theta} & 1\end{pmatrix}
$$

{{< details "Solución" >}}

El proyector sobre el estado $|\theta\rangle$ es el producto externo $\hat
P_\theta=|\theta\rangle\langle\theta|$. Calculando componente a componente con
la representación dada:

$$
\hat P_\theta=\frac12\begin{pmatrix}e^{-i\theta}\\ e^{i\theta}\end{pmatrix}\begin{pmatrix}e^{i\theta} & e^{-i\theta}\end{pmatrix}=\frac12\begin{pmatrix}e^{-i\theta}e^{i\theta} & e^{-2i\theta}\\ e^{2i\theta} & e^{i\theta}e^{-i\theta}\end{pmatrix}=\frac12\begin{pmatrix}1 & e^{-2i\theta}\\ e^{2i\theta} & 1\end{pmatrix}
$$

Las propiedades de proyector se verifican directo: es hermítico (los fuera de
diagonal son conjugados) e idempotente, $\hat P_\theta^2=\hat P_\theta$, porque
las fases se cancelan en el producto. Que la polarización diagonal viva en la
esfera de Bloch con el ángulo doblado, $2\theta$, es la geometría de la luz: un
giro de 90° del polarizador cruza al estado ortogonal, no uno de 180°.

{{< /details >}}

## Problema 2

Un haz de fotones linealmente polarizados en la dirección x incide, en
secuencia, sobre un par de analizadores de polarización. El primero de ellos
tiene su eje de transmisión máxima orientado en el ángulo $\theta_1$ con la
dirección x, y el segundo tiene su eje de transmisión máxima orientado en el
ángulo $\theta_2$ con la dirección x.

**(a)** ¿Cuál es la probabilidad de que un fotón pase a través de los dos
analizadores?

**(b)** Para $\theta_2$ fijo, ¿cuál es el valor de $\theta_1$ para el cual el
valor de esa transmisión a través de los dos analizadores será máximo?

{{< details "Solución" >}}

**(a)** Cada analizador proyecta el estado sobre su propia dirección: la
probabilidad compuesta es el producto de las dos proyecciones. La ley de Malus
cuántica da $\cos^2$ del ángulo relativo en cada etapa:

$$
P=\cos^2\theta_1\cos^2(\theta_2-\theta_1)
$$

La primera factoriza la probabilidad de pasar el primer analizador — medida que
deja al fotón polarizado en $\theta_1$— y la segunda la de pasar el segundo
partiendo de ese nuevo estado. Es la regla de la medida cuántica hecha luz: la
primera medición cambia el estado, no solo filtra.

**(b)** Maximizando en $\theta_1$: la derivada
$\frac{d}{d\theta_1}[\cos^2\theta_1\cos^2(\theta_2-\theta_1)]=-\operatorname{sen}2\theta_1\cos^2(\theta_2-\theta_1)+\cos^2\theta_1\operatorname{sen}2(\theta_2-\theta_1)$
se anula cuando los dos términos se igualan, y sustituir $\theta_1=\theta_2/2$
deja la misma expresión a ambos lados —la solución es la bisectriz

$$
\boxed{\theta_1=\frac{\theta_2}{2}}
$$

El resultado óptimo reparte el giro en dos pasos iguales. Es la versión cuántica
del clásico rompecabezas de los tres polarizadores: un polarizador intermedio a
45° deja pasar luz donde dos cruzados no dejaban pasar nada, y la ganancia
máxima se logra cuando el giro total se divide por igual. La lección física
profunda: la transmisión no está escrita en el fotón original —se construye en
cada medición.

{{< /details >}}
