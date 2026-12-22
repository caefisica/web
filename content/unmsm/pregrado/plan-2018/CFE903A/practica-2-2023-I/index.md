---
title: "Teoría General de la Relatividad: práctica calificada 2, 2023-I"
layout: "exam"
exam: "Práctica calificada 2"
semester: "2023-I"
original: "https://drive.google.com/file/d/1mRZMgXL9fJd_gldUywk-4hBdKMfBvXfk/view"
date: 2026-12-22
draft: false
math: true
---

Se pueden usar libros y apuntes. Puntaje total: 20 puntos.

## Problema 1

Utilizando la relación de cambio de base $\hat{e}'_a = \dfrac{\partial
x^b}{\partial x'^a}\hat{e}_b$:

- a) Encuentre la matriz de transformación entre las bases de coordenadas
  cartesianas y las bases de coordenadas cilíndricas. (1 punto)
- b) Encuentre la matriz de transformación entre las bases de coordenadas
  cartesianas y las bases de coordenadas esféricas. (1 punto)
- c) Encuentre la matriz de transformación entre las bases de coordenadas
  cilíndricas y las bases de coordenadas esféricas. (1 punto)

{{< details "Solución" >}}

La relación da la **base coordenada**, cuyos vectores no son todos unitarios. En
cada matriz, la fila $a$ contiene las componentes de $\hat{e}'_a$ en la base
anterior.

**a)** Con $x = \rho\cos\phi$, $y = \rho\sin\phi$, $z = z$:

$$
\begin{pmatrix} \hat{e}_\rho \\ \hat{e}_\phi \\ \hat{e}_z \end{pmatrix} = \begin{pmatrix} \cos\phi & \sin\phi & 0 \\ -\rho\sin\phi & \rho\cos\phi & 0 \\ 0 & 0 & 1 \end{pmatrix}\begin{pmatrix} \hat{e}_x \\ \hat{e}_y \\ \hat{e}_z \end{pmatrix}
$$

**b)** Con $x = r\sin\theta\cos\phi$, $y = r\sin\theta\sin\phi$, $z =
r\cos\theta$:

$$
\begin{pmatrix} \hat{e}_r \\ \hat{e}_\theta \\ \hat{e}_\phi \end{pmatrix} = \begin{pmatrix} \sin\theta\cos\phi & \sin\theta\sin\phi & \cos\theta \\ r\cos\theta\cos\phi & r\cos\theta\sin\phi & -r\sin\theta \\ -r\sin\theta\sin\phi & r\sin\theta\cos\phi & 0 \end{pmatrix}\begin{pmatrix} \hat{e}_x \\ \hat{e}_y \\ \hat{e}_z \end{pmatrix}
$$

**c)** Con $\rho = r\sin\theta$, $\phi = \phi$, $z = r\cos\theta$:

$$
\begin{pmatrix} \hat{e}_r \\ \hat{e}_\theta \\ \hat{e}_\phi \end{pmatrix} = \begin{pmatrix} \sin\theta & 0 & \cos\theta \\ r\cos\theta & 0 & -r\sin\theta \\ 0 & 1 & 0 \end{pmatrix}\begin{pmatrix} \hat{e}_\rho \\ \hat{e}_\phi \\ \hat{e}_z \end{pmatrix}
$$

El producto de la matriz de c) por la de a) da la matriz de b), como debe ser
por la regla de la cadena.

Si se quieren bases ortonormales, se divide cada vector por su módulo:
$|\hat{e}_\phi| = \rho = r\sin\theta$ y $|\hat{e}_\theta| = r$. La matriz
inversa, que lleva de la base nueva a la anterior, es la de $\partial
x'^a/\partial x^b$.

{{< /details >}}

## Problema 2

(3 puntos) Dado el tensor de Levi-Civita de cuarto orden
$\epsilon^{\alpha\beta\gamma\delta}$ y la relación

$$
\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\beta\gamma\delta} = \begin{vmatrix} \delta^\mu_\alpha & \delta^\mu_\beta & \delta^\mu_\gamma & \delta^\mu_\delta \\ \delta^\nu_\alpha & \delta^\nu_\beta & \delta^\nu_\gamma & \delta^\nu_\delta \\ \delta^\rho_\alpha & \delta^\rho_\beta & \delta^\rho_\gamma & \delta^\rho_\delta \\ \delta^\sigma_\alpha & \delta^\sigma_\beta & \delta^\sigma_\gamma & \delta^\sigma_\delta \end{vmatrix},
$$

determine:

- a) $\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\beta\gamma\delta}$
- b) $\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\beta\gamma\sigma}$
- c) $\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\beta\rho\sigma}$
- d) $\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\nu\rho\sigma}$
- e) $\epsilon^{\mu\nu\rho\sigma}\epsilon_{\mu\nu\rho\sigma}$

{{< details "Solución" >}}

**a)** Desarrollamos el determinante por la última columna. Cada menor es un
determinante de $3 \times 3$, que escribimos como

$$
\delta^{\mu\nu\rho}_{\alpha\beta\gamma} = \begin{vmatrix} \delta^\mu_\alpha & \delta^\mu_\beta & \delta^\mu_\gamma \\ \delta^\nu_\alpha & \delta^\nu_\beta & \delta^\nu_\gamma \\ \delta^\rho_\alpha & \delta^\rho_\beta & \delta^\rho_\gamma \end{vmatrix}
$$

Entonces

$$
\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\beta\gamma\delta} = \delta^\sigma_\delta\,\delta^{\mu\nu\rho}_{\alpha\beta\gamma} - \delta^\rho_\delta\,\delta^{\mu\nu\sigma}_{\alpha\beta\gamma} + \delta^\nu_\delta\,\delta^{\mu\rho\sigma}_{\alpha\beta\gamma} - \delta^\mu_\delta\,\delta^{\nu\rho\sigma}_{\alpha\beta\gamma}
$$

Son 24 términos, uno por cada permutación, con signo más si es par y menos si es
impar.

**b)** Hacemos $\delta = \sigma$ y sumamos. El primer término da
$\delta^\sigma_\sigma = 4$. En cada uno de los otros tres, la delta reemplaza
$\sigma$ por el índice que falta y, al reordenar las filas, queda
$-\delta^{\mu\nu\rho}_{\alpha\beta\gamma}$. El total es $4 - 3 = 1$:

$$
\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\beta\gamma\sigma} = \delta^{\mu\nu\rho}_{\alpha\beta\gamma}
$$

En forma explícita:

$$
\delta^{\mu\nu\rho}_{\alpha\beta\gamma} = \delta^\mu_\alpha(\delta^\nu_\beta\delta^\rho_\gamma - \delta^\nu_\gamma\delta^\rho_\beta) - \delta^\mu_\beta(\delta^\nu_\alpha\delta^\rho_\gamma - \delta^\nu_\gamma\delta^\rho_\alpha) + \delta^\mu_\gamma(\delta^\nu_\alpha\delta^\rho_\beta - \delta^\nu_\beta\delta^\rho_\alpha)
$$

**c)** Con $\gamma = \rho$, el mismo argumento da el factor $4 - 2 = 2$:

$$
\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\beta\rho\sigma} = 2\left(\delta^\mu_\alpha\delta^\nu_\beta - \delta^\mu_\beta\delta^\nu_\alpha\right)
$$

**d)** Con $\beta = \nu$: $2(4\delta^\mu_\alpha - \delta^\mu_\alpha)$, es decir,

$$
\epsilon^{\mu\nu\rho\sigma}\epsilon_{\alpha\nu\rho\sigma} = 6\,\delta^\mu_\alpha
$$

**e)** Con $\alpha = \mu$:

$$
\epsilon^{\mu\nu\rho\sigma}\epsilon_{\mu\nu\rho\sigma} = 6 \cdot 4 = 24 = 4!
$$

La relación dada corresponde a tomar $\epsilon^{0123} = \epsilon_{0123} = 1$. Si
los índices se bajan con una métrica lorentziana, $\epsilon_{0123} =
-\epsilon^{0123}$ y todos los resultados cambian de signo.

{{< /details >}}

## Problema 3

Para tensores antisimétricos de 3er y 4to rango, mostrar que:

- a) $T_{[\alpha\beta\gamma]} = \frac{1}{3!}(T_{\alpha[\beta\gamma]} +
  T_{\beta[\alpha\gamma]} + T_{\gamma[\alpha\beta]})$ (1,5 puntos)
- b) $T_{[\alpha\beta\gamma\delta]} =
  \frac{1}{4!}(T_{\alpha[\beta\gamma\delta]} - T_{\beta[\alpha\gamma\delta]} +
  T_{\gamma[\alpha\beta\delta]} - T_{\gamma[\alpha\beta\gamma]})$ (1,5 puntos)

**Nota:** el enunciado tiene dos erratas. En a) el segundo término debe llevar
signo menos (o escribirse $T_{\beta[\gamma\alpha]}$). En b) el último término
debe ser $T_{\delta[\alpha\beta\gamma]}$. Además, los factores $1/3!$ y $1/4!$
son correctos solo si los corchetes de la derecha son la suma con signos sin
normalizar, por ejemplo $T_{\alpha[\beta\gamma]} = T_{\alpha\beta\gamma} -
T_{\alpha\gamma\beta}$.

{{< details "Solución" >}}

La parte antisimétrica completa se define con la suma sobre todas las
permutaciones, con signo más para las pares y menos para las impares.

**a)** Para tres índices:

$$
T_{[\alpha\beta\gamma]} = \frac{1}{3!}\left(T_{\alpha\beta\gamma} - T_{\alpha\gamma\beta} - T_{\beta\alpha\gamma} + T_{\beta\gamma\alpha} + T_{\gamma\alpha\beta} - T_{\gamma\beta\alpha}\right)
$$

Agrupamos los términos según el primer índice:

$$
T_{[\alpha\beta\gamma]} = \frac{1}{3!}\left[(T_{\alpha\beta\gamma} - T_{\alpha\gamma\beta}) - (T_{\beta\alpha\gamma} - T_{\beta\gamma\alpha}) + (T_{\gamma\alpha\beta} - T_{\gamma\beta\alpha})\right]
$$

Cada paréntesis es un corchete sin normalizar:

$$
T_{[\alpha\beta\gamma]} = \frac{1}{3!}\left(T_{\alpha[\beta\gamma]} - T_{\beta[\alpha\gamma]} + T_{\gamma[\alpha\beta]}\right)
$$

Con el signo más del enunciado la igualdad falla: al intercambiar $\alpha$ y
$\beta$, el lado derecho no cambiaría de signo como debe.

**b)** De las 24 permutaciones de $\alpha\beta\gamma\delta$, seis empiezan con
cada índice. Llevar el índice que ocupa el lugar $n$ hasta el primero requiere
$n - 1$ intercambios, y eso da el signo $(-1)^{n-1}$. Las seis permutaciones de
los tres índices restantes forman el corchete sin normalizar:

$$
T_{[\alpha\beta\gamma\delta]} = \frac{1}{4!}\left(T_{\alpha[\beta\gamma\delta]} - T_{\beta[\alpha\gamma\delta]} + T_{\gamma[\alpha\beta\delta]} - T_{\delta[\alpha\beta\gamma]}\right)
$$

Si los corchetes de la derecha ya incluyen sus factores $1/2!$ y $1/3!$, los
factores de delante pasan a ser $1/3$ y $1/4$.

{{< /details >}}

## Problema 4

Sea $A^\mu$ un cuadrivector. Encuentre la regla de transformación de las
componentes $\partial_\nu A^\mu$ de la gradiente de $A^\mu$ y demuestre que
estas se transforman como tensor únicamente ante transformaciones de coordenadas
lineales. (1 punto)

{{< details "Solución" >}}

Partimos de $A'^\mu = \dfrac{\partial x'^\mu}{\partial x^\alpha}A^\alpha$ y de
$\dfrac{\partial}{\partial x'^\nu} = \dfrac{\partial x^\beta}{\partial
x'^\nu}\dfrac{\partial}{\partial x^\beta}$. La regla del producto da

$$
\partial'_\nu A'^\mu = \frac{\partial x^\beta}{\partial x'^\nu}\frac{\partial x'^\mu}{\partial x^\alpha}\,\partial_\beta A^\alpha + \frac{\partial x^\beta}{\partial x'^\nu}\frac{\partial^2x'^\mu}{\partial x^\beta\partial x^\alpha}\,A^\alpha
$$

El primer término es la regla de un tensor de rango (1,1). El segundo sobra.
Para que se anule con cualquier $A^\alpha$, y como la matriz $\partial
x^\beta/\partial x'^\nu$ es invertible, hace falta que

$$
\frac{\partial^2x'^\mu}{\partial x^\beta\partial x^\alpha} = 0
$$

Al integrar dos veces, $x'^\mu = \Lambda^\mu{}_\alpha x^\alpha + b^\mu$ con
$\Lambda$ y $b$ constantes. Es decir, $\partial_\nu A^\mu$ es un tensor solo
ante transformaciones lineales (más una traslación), como las de Lorentz. Para
las demás se necesita la derivada covariante.

{{< /details >}}

## Problema 5

Considere las coordenadas polares en un espacio bidimensional plano. Las
ecuaciones de transformación de coordenadas entre las coordenadas polares $(r,
\theta)$, a las cuales consideraremos como coordenadas primadas, y las
cartesianas $(x, y)$ son

$$
\begin{aligned} x &= r\cos\theta & \qquad r &= \sqrt{x^2 + y^2} \\ y &= r\sin\theta & \qquad \theta &= \tan^{-1}\left(\frac{y}{x}\right) \end{aligned}
$$

Considere también la función escalar $\phi = bxy =
br^2\cos(\theta)\sin(\theta)$, donde $b$ es una constante arbitraria.

- a) Calcule las cuatro derivadas parciales $\partial x^\mu/\partial x^{\nu'}$
  para las transformaciones mostradas. (1 punto)
- b) Use la definición básica de la gradiente para calcular las componentes
  $\partial_\mu\phi$ de la gradiente de $\phi$ en ambos sistemas coordenados. (1
  punto)
- c) Demuestre que si se toma las componentes de la gradiente de $\phi$ en el
  sistema coordenado cartesiano y se las transforma utilizando la regla de
  transformación de tensor covariante de rango 1, se obtienen las componentes de
  la gradiente en el sistema coordenado polar. (1 punto)

{{< details "Solución" >}}

**a)** Al derivar $x$ e $y$ respecto de las coordenadas primadas:

$$
\frac{\partial x}{\partial r} = \cos\theta, \qquad \frac{\partial x}{\partial\theta} = -r\sin\theta
$$

$$
\frac{\partial y}{\partial r} = \sin\theta, \qquad \frac{\partial y}{\partial\theta} = r\cos\theta
$$

**b)** En cartesianas, de $\phi = bxy$:

$$
\partial_x\phi = by, \qquad \partial_y\phi = bx
$$

En polares, de $\phi = br^2\cos\theta\sin\theta$:

$$
\partial_r\phi = 2br\cos\theta\sin\theta, \qquad \partial_\theta\phi = br^2(\cos^2\theta - \sin^2\theta)
$$

**c)** La regla es $\partial'_\nu\phi = \dfrac{\partial x^\mu}{\partial
x'^\nu}\,\partial_\mu\phi$. Para la componente $r$:

$$
\frac{\partial x}{\partial r}\,by + \frac{\partial y}{\partial r}\,bx = b(r\sin\theta)\cos\theta + b(r\cos\theta)\sin\theta = 2br\cos\theta\sin\theta
$$

Para la componente $\theta$:

$$
\frac{\partial x}{\partial\theta}\,by + \frac{\partial y}{\partial\theta}\,bx = -br^2\sin^2\theta + br^2\cos^2\theta
$$

Son las mismas componentes de b).

{{< /details >}}

## Problema 6

Sean $A^\alpha$, $B^{\alpha\beta\rho}$ y $C^{\alpha\beta\rho\sigma}$ las
componentes contravariantes de tres tensores en cierto sistema coordenado.
Demuestre que

$$
T^{\alpha\beta}{}_{\rho\gamma\sigma} = A^\alpha B_{\rho\gamma\sigma}A^\beta - B^{\alpha\beta\omega}C_{\omega\rho\gamma\sigma}
$$

representa a las componentes de un tensor. (1 punto)

{{< details "Solución" >}}

Abreviamos $\Lambda^{\alpha}{}_\mu = \partial x'^\alpha/\partial x^\mu$ y
$\bar\Lambda^\mu{}_\alpha = \partial x^\mu/\partial x'^\alpha$, que cumplen
$\Lambda^\alpha{}_\mu\bar\Lambda^\nu{}_\alpha = \delta^\nu_\mu$. Las componentes
covariantes de $B$ y $C$ se obtienen bajando índices con la métrica y son
también tensores.

**Primer término.** Cada factor aporta sus propias matrices:

$$
A'^\alpha B'_{\rho\gamma\sigma}A'^\beta = \Lambda^\alpha{}_\mu\Lambda^\beta{}_\nu\bar\Lambda^\kappa{}_\rho\bar\Lambda^\lambda{}_\gamma\bar\Lambda^\tau{}_\sigma\;A^\mu B_{\kappa\lambda\tau}A^\nu
$$

**Segundo término.** Aparece además el producto de las matrices del índice
sumado $\omega$:

$$
B'^{\alpha\beta\omega}C'_{\omega\rho\gamma\sigma} = \Lambda^\alpha{}_\mu\Lambda^\beta{}_\nu\left(\Lambda^\omega{}_\eta\bar\Lambda^\xi{}_\omega\right)\bar\Lambda^\kappa{}_\rho\bar\Lambda^\lambda{}_\gamma\bar\Lambda^\tau{}_\sigma\;B^{\mu\nu\eta}C_{\xi\kappa\lambda\tau}
$$

El paréntesis es $\delta^\xi_\eta$, así que queda
$B^{\mu\nu\eta}C_{\eta\kappa\lambda\tau}$ con los mismos cinco factores del
primer término. Al restar,

$$
T'^{\alpha\beta}{}_{\rho\gamma\sigma} = \Lambda^\alpha{}_\mu\Lambda^\beta{}_\nu\bar\Lambda^\kappa{}_\rho\bar\Lambda^\lambda{}_\gamma\bar\Lambda^\tau{}_\sigma\;T^{\mu\nu}{}_{\kappa\lambda\tau}
$$

que es la regla de un tensor de rango (2,3).

{{< /details >}}

## Problema 7

Dado un tensor de componentes $T^{\alpha\beta}{}_{\gamma\rho}$:

- a) Encuentre una expresión para $T^\alpha{}_{\beta\gamma\rho}$ y demuestre que
  representa las componentes de un tensor. (1,5 puntos)
- b) Encuentre una expresión para $T^{\alpha\beta}{}_\gamma{}^\rho$ y demuestre
  que representa las componentes de un tensor. (1,5 puntos)

{{< details "Solución" >}}

Los índices se bajan con $g_{\mu\nu}$ y se suben con $g^{\mu\nu}$. Abreviamos
$\Lambda^\alpha{}_\mu = \partial x'^\alpha/\partial x^\mu$ y
$\bar\Lambda^\mu{}_\alpha = \partial x^\mu/\partial x'^\alpha$.

**a)** La expresión es

$$
T^\alpha{}_{\beta\gamma\rho} = g_{\beta\sigma}T^{\alpha\sigma}{}_{\gamma\rho}
$$

En el sistema primado:

$$
g'_{\beta\sigma}T'^{\alpha\sigma}{}_{\gamma\rho} = \left(\bar\Lambda^\kappa{}_\beta\bar\Lambda^\lambda{}_\sigma g_{\kappa\lambda}\right)\left(\Lambda^\alpha{}_\mu\Lambda^\sigma{}_\nu\bar\Lambda^\xi{}_\gamma\bar\Lambda^\eta{}_\rho T^{\mu\nu}{}_{\xi\eta}\right)
$$

Como $\bar\Lambda^\lambda{}_\sigma\Lambda^\sigma{}_\nu = \delta^\lambda_\nu$,
resulta

$$
T'^\alpha{}_{\beta\gamma\rho} = \Lambda^\alpha{}_\mu\bar\Lambda^\kappa{}_\beta\bar\Lambda^\xi{}_\gamma\bar\Lambda^\eta{}_\rho\;T^\mu{}_{\kappa\xi\eta}
$$

la regla de un tensor de rango (1,3).

**b)** La expresión es

$$
T^{\alpha\beta}{}_\gamma{}^\rho = g^{\rho\sigma}T^{\alpha\beta}{}_{\gamma\sigma}
$$

En el sistema primado, ahora con
$\Lambda^\sigma{}_\lambda\bar\Lambda^\eta{}_\sigma = \delta^\eta_\lambda$:

$$
g'^{\rho\sigma}T'^{\alpha\beta}{}_{\gamma\sigma} = \left(\Lambda^\rho{}_\kappa\Lambda^\sigma{}_\lambda g^{\kappa\lambda}\right)\left(\Lambda^\alpha{}_\mu\Lambda^\beta{}_\nu\bar\Lambda^\xi{}_\gamma\bar\Lambda^\eta{}_\sigma T^{\mu\nu}{}_{\xi\eta}\right)
$$

$$
T'^{\alpha\beta}{}_\gamma{}^\rho = \Lambda^\alpha{}_\mu\Lambda^\beta{}_\nu\bar\Lambda^\xi{}_\gamma\Lambda^\rho{}_\kappa\;T^{\mu\nu}{}_\xi{}^\kappa
$$

la regla de un tensor de rango (3,1).

{{< /details >}}

## Problema 8

Demuestre que $\epsilon^{\alpha\beta\gamma\delta}$ se transforma como una
densidad tensorial y que $\xi^{\alpha\beta\gamma\delta} =
\sqrt{-g}\,\epsilon^{\alpha\beta\gamma\delta}$ se transforma como un tensor,
donde $\epsilon^{\alpha\beta\gamma\delta}$ representa el símbolo de Levi-Civita
y $g$ el determinante del tensor métrico. (3 puntos)

**Nota:** con los índices arriba, el tensor es
$\epsilon^{\alpha\beta\gamma\delta}/\sqrt{-g}$. El factor $\sqrt{-g}$
corresponde al símbolo con los índices abajo, $\xi_{\alpha\beta\gamma\delta} =
\sqrt{-g}\,\epsilon_{\alpha\beta\gamma\delta}$. La solución demuestra las dos
versiones correctas.

{{< details "Solución" >}}

El símbolo vale $+1$, $-1$ o $0$ en cualquier sistema de coordenadas. Sea $J =
\det(\partial x'^\alpha/\partial x^\mu)$.

**Densidad tensorial.** La definición del determinante se puede escribir como

$$
\frac{\partial x'^\alpha}{\partial x^\mu}\frac{\partial x'^\beta}{\partial x^\nu}\frac{\partial x'^\gamma}{\partial x^\rho}\frac{\partial x'^\delta}{\partial x^\sigma}\,\epsilon^{\mu\nu\rho\sigma} = J\,\epsilon^{\alpha\beta\gamma\delta}
$$

Por lo tanto

$$
\epsilon'^{\alpha\beta\gamma\delta} = J^{-1}\,\frac{\partial x'^\alpha}{\partial x^\mu}\frac{\partial x'^\beta}{\partial x^\nu}\frac{\partial x'^\gamma}{\partial x^\rho}\frac{\partial x'^\delta}{\partial x^\sigma}\,\epsilon^{\mu\nu\rho\sigma}
$$

Es la regla de un tensor, salvo por el factor $J^{-1}$: una densidad tensorial.
Del mismo modo, con los índices abajo y la matriz inversa, cuyo determinante es
$J^{-1}$,

$$
\epsilon'_{\alpha\beta\gamma\delta} = J\,\frac{\partial x^\mu}{\partial x'^\alpha}\frac{\partial x^\nu}{\partial x'^\beta}\frac{\partial x^\rho}{\partial x'^\gamma}\frac{\partial x^\sigma}{\partial x'^\delta}\,\epsilon_{\mu\nu\rho\sigma}
$$

**Determinante de la métrica.** De $g'_{\alpha\beta} = \dfrac{\partial
x^\mu}{\partial x'^\alpha}\dfrac{\partial x^\nu}{\partial x'^\beta}g_{\mu\nu}$
se obtiene $g' = J^{-2}g$. Para transformaciones con $J \gt 0$,

$$
\sqrt{-g'} = J^{-1}\sqrt{-g}
$$

**Tensor.** Al multiplicar, los factores se cancelan. Con los índices abajo:

$$
\sqrt{-g'}\,\epsilon'_{\alpha\beta\gamma\delta} = \frac{\partial x^\mu}{\partial x'^\alpha}\frac{\partial x^\nu}{\partial x'^\beta}\frac{\partial x^\rho}{\partial x'^\gamma}\frac{\partial x^\sigma}{\partial x'^\delta}\,\sqrt{-g}\,\epsilon_{\mu\nu\rho\sigma}
$$

Con los índices arriba, el factor que cancela $J^{-1}$ es $1/\sqrt{-g'} =
J/\sqrt{-g}$:

$$
\frac{\epsilon'^{\alpha\beta\gamma\delta}}{\sqrt{-g'}} = \frac{\partial x'^\alpha}{\partial x^\mu}\frac{\partial x'^\beta}{\partial x^\nu}\frac{\partial x'^\gamma}{\partial x^\rho}\frac{\partial x'^\delta}{\partial x^\sigma}\,\frac{\epsilon^{\mu\nu\rho\sigma}}{\sqrt{-g}}
$$

En cambio, $\sqrt{-g}\,\epsilon^{\alpha\beta\gamma\delta}$ conserva un factor
$J^{-2}$ y solo es tensor si $J = 1$. Si $J \lt 0$, los dos tensores cambian
además de signo: son pseudotensores.

{{< /details >}}
