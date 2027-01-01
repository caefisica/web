---
title: "Mecánica Cuántica I: problemas 8, 2022-II"
layout: "exam"
exam: "Problemas 8"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1Mkbg1vF8bZbx55XGQGLG-gw6Ypkyhmqe/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 11 de noviembre de 2022.

## Problema 1

Explique con detalle el modelo de Kroning y Penney.

{{< details "Solución" >}}

El nombre correcto es modelo de **Kronig-Penney**. Es un modelo unidimensional
de un cristal: un electrón se mueve en un potencial periódico formado por pozos
y barreras repetidos. Aunque simplifica el potencial real de los iones, contiene
la razón central por la que los sólidos tienen bandas de energía permitidas y
prohibidas.

### El potencial

En una celda de periodo $d=a+b$, tomamos un pozo de ancho $a$ y una barrera de
ancho $b$:

$$
V(x)=0 \quad \text{en el pozo}, \qquad
V(x)=V_0 \quad \text{en la barrera}.
$$

El mismo potencial se repite en todas las celdas:

$$
V(x+d)=V(x).
$$

El pozo representa la región favorable cerca de un ion de la red; la barrera
representa la región entre iones vecinos.

### El teorema de Bloch

Como el potencial es periódico, las soluciones estacionarias pueden elegirse
como funciones de Bloch:

$$
\psi(x+d)=e^{iKd}\psi(x),
$$

o, equivalentemente,

$$
\psi_K(x)=e^{iKx}u_K(x), \qquad u_K(x+d)=u_K(x).
$$

Aquí $K$ es el número de onda de Bloch. No debe confundirse con el número de
onda local dentro del pozo.

### Solución dentro de una celda

Para $0<E<V_0$ definimos

$$
k = \frac{\sqrt{2mE}}{\hbar}, \qquad
\kappa = \frac{\sqrt{2m(V_0-E)}}{\hbar}.
$$

En el pozo la función oscila como una combinación de $e^{\pm ikx}$. En la
barrera no se anula: penetra como una combinación de $e^{\pm\kappa x}$. Esa
penetración es el efecto túnel que conecta una celda con la siguiente.

Se exigen cuatro condiciones:

1. continuidad de $\psi$ en las dos fronteras;
2. continuidad de $d\psi/dx$ en las dos fronteras;
3. la condición de Bloch para la función;
4. la condición de Bloch para su derivada.

Existe una solución no trivial solo cuando la energía y $K$ satisfacen

$$
\cos[K(a+b)] =
\cos(ka)\cosh(\kappa b) +
\frac{\kappa^2-k^2}{2k\kappa}\sin(ka)\sinh(\kappa b).
$$

Esta es la ecuación de dispersión del modelo. Para $E>V_0$, $\kappa$ se vuelve
imaginario y la misma ecuación puede escribirse con funciones trigonométricas.

### Bandas permitidas y prohibidas

El lado izquierdo, $\cos[K(a+b)]$, solo puede estar entre $-1$ y $1$. Por eso
una energía es posible únicamente si el lado derecho también está en ese
intervalo.

Los valores de $E$ para los que esto ocurre forman **bandas permitidas**. Los
intervalos donde el lado derecho es mayor que uno o menor que menos uno no
admiten ondas de Bloch propagantes: son **bandas prohibidas**. En los bordes de
banda,

$$
K=0 \qquad\text{o}\qquad K=\frac{\pi}{a+b}.
$$

Así, el potencial periódico convierte el espectro continuo de una partícula
libre en bandas separadas por huecos.

### El límite delta de Kronig-Penney

Una versión más simple toma barreras muy angostas y muy altas, manteniendo fija
su fortaleza $V_0b$. En ese límite, con periodo aproximadamente $a$, la ecuación
se reduce a

$$
\cos Ka = \cos ka + P\,\frac{\sin ka}{ka},
$$

donde

$$
P = \frac{mV_0ba}{\hbar^2}.
$$

El parámetro $P$ mide la opacidad de cada barrera. Si $P\to0$, se recupera la
partícula libre, $K=k$. Si $P$ es grande, los niveles se acercan a los de pozos
independientes y las bandas son angostas.

### Interpretación física

El modelo muestra tres hechos esenciales de un sólido:

- los electrones no están necesariamente atrapados en un solo ion;
- el efecto túnel entre celdas ensancha cada nivel atómico hasta formar una
  banda;
- la difracción de las ondas electrónicas en la red periódica abre huecos de
  energía en los bordes de la zona de Brillouin.

La ocupación de esas bandas por electrones determina si un material se comporta
como conductor, semiconductor o aislante. Por eso el modelo de Kronig-Penney es
la primera versión cuántica de la teoría de bandas de los sólidos.

{{< /details >}}
