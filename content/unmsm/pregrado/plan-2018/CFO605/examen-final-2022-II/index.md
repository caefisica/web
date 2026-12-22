---
title: "Física Moderna II: examen final 2022-II"
layout: "exam"
exam: "Examen final"
semester: "2022-II"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1i1qK3LpJ_2mH9zp_1Y5ZrNTP7V2fJwgN/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 23 de diciembre de 2022. Duró 2 horas y cada pregunta valía 4 puntos.
El encabezado del original dice «examen parcial», pero por la fecha es el examen
final.

## Problema 1

Demuestre que

$$
\langle \Delta n_1^2 \rangle_G = \Delta n_1^\ast
$$

$\langle \Delta n_1^2 \rangle_G$ es el valor medio de $\Delta n_1^2$ calculado
con la distribución gaussiana

$$
P_G(n_1) = \frac{1}{\sqrt{2\pi}\,\Delta n_1^\ast}\, e^{-(n_1 - \langle n_1 \rangle)^2 / 2(\Delta n_1^\ast)^2}
$$

y $\Delta n_1^\ast$ es la desviación estándar calculada con la distribución
binomial.

{{< details "Solución" >}}

El enunciado omite un cuadrado. El lado izquierdo es una varianza y el derecho
una desviación estándar, así que lo que se puede demostrar es

$$
\langle \Delta n_1^2 \rangle_G = (\Delta n_1^\ast)^2
$$

Escribimos $\sigma = \Delta n_1^\ast$ y $u = n_1 - \langle n_1 \rangle$. Para un
número grande de partículas, $n_1$ se trata como continuo y los límites se
extienden a $\pm\infty$:

$$
\langle \Delta n_1^2 \rangle_G = \frac{1}{\sqrt{2\pi}\,\sigma} \int_{-\infty}^{\infty} u^2 e^{-u^2/2\sigma^2}\,du
$$

Integramos por partes, con $u\,e^{-u^2/2\sigma^2}\,du = d\left(-\sigma^2
e^{-u^2/2\sigma^2}\right)$:

$$
\int_{-\infty}^{\infty} u^2 e^{-u^2/2\sigma^2}\,du = \left[-\sigma^2 u\,e^{-u^2/2\sigma^2}\right]_{-\infty}^{\infty} + \sigma^2 \int_{-\infty}^{\infty} e^{-u^2/2\sigma^2}\,du
$$

El primer término es cero y la última integral vale $\sqrt{2\pi}\,\sigma$. Por
tanto

$$
\langle \Delta n_1^2 \rangle_G = \frac{\sigma^2 \sqrt{2\pi}\,\sigma}{\sqrt{2\pi}\,\sigma} = \sigma^2 = (\Delta n_1^\ast)^2
$$

En la distribución binomial, con $N$ partículas y probabilidades $p$ y $q = 1 -
p$, esa varianza es $(\Delta n_1^\ast)^2 = Npq$. La gaussiana conserva entonces
la dispersión de la binomial que aproxima.

{{< /details >}}

## Problema 2

1. Calcule la densidad del cromo.
2. Calcule el número de vecinos más próximos de un átomo en las redes cúbica
   simple (SC), cúbica centrada en el cuerpo (BCC) y cúbica centrada en las
   caras (FCC).

{{< details "Solución" >}}

**1.** El enunciado no da datos. Tomamos de tablas que el cromo cristaliza en
una red BCC de lado $a = 2.88\ \text{Å}$ y que su masa atómica es 52.0 u. La
celda BCC contiene 2 átomos: uno en el centro y ocho octavos en los vértices.

$$
\rho = \frac{2m}{a^3} = \frac{2 \times 52.0 \times 1.661 \times 10^{-27}\ \text{kg}}{(2.88 \times 10^{-10}\ \text{m})^3} = 7.23 \times 10^3\ \text{kg/m}^3
$$

Son unos $7.2\ \text{g/cm}^3$.

**2.** Son 6 en la SC, 8 en la BCC y 12 en la FCC. La cuenta está en el
[problema 3 de la práctica 2](../practica-2-2022-ii/#problema-3).

{{< /details >}}

## Problema 3

Un objeto pequeño de 1 mg de masa está confinado a moverse entre dos paredes
rígidas separadas por 1 cm.

1. Encuentre la velocidad mínima del objeto.
2. Si la velocidad es de 3 cm/s, encuentre el valor correspondiente de $n$.

{{< details "Solución" >}}

Es un pozo infinito de ancho $L$. Sus energías son

$$
E_n = \frac{n^2 h^2}{8mL^2} = \frac{1}{2}mv_n^2 \quad\Rightarrow\quad v_n = \frac{nh}{2mL}
$$

**1.** La velocidad mínima corresponde a $n = 1$:

$$
v_1 = \frac{6.626 \times 10^{-34}}{2\,(10^{-6})(10^{-2})} = 3.31 \times 10^{-26}\ \text{m/s}
$$

A esa velocidad el objeto parece en reposo.

**2.** Con $v = 0.03\ \text{m/s}$:

$$
n = \frac{2mLv}{h} = \frac{v}{v_1} = \frac{0.03}{3.31 \times 10^{-26}} = 9.06 \times 10^{23}
$$

Con un $n$ tan grande no se nota que la energía es discreta, y el objeto se
comporta de manera clásica.

{{< /details >}}

## Problema 4

La función de onda inicial de una partícula es

$$
\Psi(x, 0) = C \exp(-|x|/x_0)
$$

donde $C$ y $x_0$ son constantes. Dibuje esta función. Encuentre $C$ en términos
de $x_0$, de modo que $\Psi(x, 0)$ esté normalizada.

{{< details "Solución" >}}

La función es par, vale $C$ en el origen y decae a los dos lados. En $x = 0$
tiene un pico, porque su derivada salta de $C/x_0$ a $-C/x_0$.

{{< img src="funcion-de-onda.png" alt="Gráfica de la función: un pico de altura C en x igual a cero que cae a C/e en x0 y en menos x0" >}}

La normalización pide

$$
1 = |C|^2 \int_{-\infty}^{\infty} e^{-2|x|/x_0}\,dx = 2|C|^2 \int_0^\infty e^{-2x/x_0}\,dx = |C|^2 x_0
$$

Elegimos $C$ real y positivo:

$$
C = \frac{1}{\sqrt{x_0}}
$$

{{< /details >}}

## Problema 5

Modelo de fuerzas centrales para el deuterón: modelamos la interacción entre el
protón y el neutrón por

$$
V(r) = -A\,e^{-r/a}
$$

Resuelva la ecuación de Schrödinger para la energía del estado fundamental
($\ell = 0$) y determine la ecuación de valores propios. Dato: $a =
2\ \text{fm}$.

{{< details "Solución" >}}

Sea $\mu$ la masa reducida del protón y el neutrón. Con $\ell = 0$ y $\psi =
u(r)/(\sqrt{4\pi}\,r)$, la ecuación radial es

$$
\frac{d^2 u}{dr^2} + \frac{2\mu}{\hbar^2}\left(A\,e^{-r/a} - |E|\right)u = 0
$$

con $u(0) = 0$ y $u \to 0$ en el infinito. Cambiamos de variable:

$$
z = \beta\,e^{-r/2a}, \qquad \beta = \frac{2a\sqrt{2\mu A}}{\hbar}, \qquad \nu = \frac{2a\sqrt{2\mu|E|}}{\hbar}
$$

Como $dz/dr = -z/2a$, la segunda derivada es

$$
\frac{d^2 u}{dr^2} = \frac{1}{4a^2}\left(z^2\frac{d^2 u}{dz^2} + z\frac{du}{dz}\right)
$$

Al reemplazar queda la ecuación de Bessel de orden $\nu$:

$$
z^2\frac{d^2 u}{dz^2} + z\frac{du}{dz} + (z^2 - \nu^2)\,u = 0
$$

Cuando $r \to \infty$, $z \to 0$. La solución $J_{-\nu}$ (o $Y_\nu$, si $\nu$ es
entero) diverge ahí, de modo que

$$
u(r) = N J_\nu\left(\beta\,e^{-r/2a}\right)
$$

La condición $u(0) = 0$ da la ecuación de valores propios:

$$
J_\nu(\beta) = 0, \qquad \text{es decir} \qquad J_{2a\sqrt{2\mu|E|}/\hbar}\left(\frac{2a\sqrt{2\mu A}}{\hbar}\right) = 0
$$

Dada $A$, el estado fundamental es el que tiene el mayor $\nu$ que cumple la
ecuación. En él $\beta$ es el primer cero de $J_\nu$, y $u$ no se anula en
ningún otro punto.

El enunciado no da $A$. La podemos hallar con la energía de enlace medida del
deuterón, $|E| = 2.22\ \text{MeV}$. Con $\mu c^2 = 469.5\ \text{MeV}$ y $a =
2\ \text{fm}$:

$$
\nu = \frac{2a\sqrt{2\mu c^2 |E|}}{\hbar c} = \frac{4\ \text{fm} \times 45.7\ \text{MeV}}{197.3\ \text{MeV fm}} = 0.926
$$

El primer cero de $J_{0.926}$ está en $\beta = 3.73$, y entonces

$$
A = \frac{\hbar^2 \beta^2}{8\mu a^2} = 36\ \text{MeV}
$$

Para que exista un estado ligado hace falta que $\beta$ supere 2.405, el primer
cero de $J_0$. Eso exige $A > 15\ \text{MeV}$.

{{< /details >}}
