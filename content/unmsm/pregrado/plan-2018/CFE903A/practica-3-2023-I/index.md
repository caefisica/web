---
title: "Teoría General de la Relatividad: práctica calificada 3, 2023-I"
layout: "exam"
exam: "Práctica calificada 3"
semester: "2023-I"
original: "https://drive.google.com/file/d/1GhaPtDLUUawY1-1i7lLs1SUz-bqlQk4_/view"
date: 2026-12-22
draft: false
math: true
---

Se pueden usar libros y apuntes. Puntaje total: 20 puntos.

Las soluciones usan la signatura $(+,-,-,-)$. En los problemas de
electromagnetismo se toma además $c = 1$, con

$$
F_{\mu\nu} = \partial_\mu A_\nu - \partial_\nu A_\mu = \begin{pmatrix} 0 & E_x & E_y & E_z \\ -E_x & 0 & -B_z & B_y \\ -E_y & B_z & 0 & -B_x \\ -E_z & -B_y & B_x & 0 \end{pmatrix}
$$

## Problema 1

Reducir las ecuaciones de Maxwell a dos ecuaciones tensoriales.

{{< details "Solución" >}}

En unidades con $c = 1$ y $\epsilon_0 = \mu_0 = 1$, las ecuaciones de Maxwell
son

$$
\nabla\cdot\vec{E} = \rho, \qquad \nabla\times\vec{B} - \partial_t\vec{E} = \vec{J}
$$

$$
\nabla\cdot\vec{B} = 0, \qquad \nabla\times\vec{E} + \partial_t\vec{B} = 0
$$

Definimos la cuadricorriente $J^\nu = (\rho, \vec{J})$. Al subir los índices de
$F_{\mu\nu}$ cambian de signo las componentes eléctricas: $F^{i0} = E_i$,
$F^{12} = -B_z$, $F^{13} = B_y$, $F^{23} = -B_x$.

**Ecuaciones con fuentes.** Son una sola ecuación:

$$
\partial_\mu F^{\mu\nu} = J^\nu
$$

- Con $\nu = 0$: $\partial_iF^{i0} = \nabla\cdot\vec{E} = \rho$.
- Con $\nu = 1$: $\partial_0F^{01} + \partial_2F^{21} + \partial_3F^{31} =
  -\partial_tE_x + \partial_yB_z - \partial_zB_y = J_x$, la componente $x$ de la
  ley de Ampère-Maxwell. Las otras dos salen igual.

**Ecuaciones sin fuentes.** También son una sola:

$$
\partial_\lambda F_{\mu\nu} + \partial_\mu F_{\nu\lambda} + \partial_\nu F_{\lambda\mu} = 0
$$

- Con $(\lambda,\mu,\nu) = (1,2,3)$: $-\partial_xB_x - \partial_yB_y -
  \partial_zB_z = 0$, es decir, $\nabla\cdot\vec{B} = 0$.
- Con $(0,1,2)$: $-\partial_tB_z - \partial_xE_y + \partial_yE_x = 0$, la
  componente $z$ de la ley de Faraday. Las otras dos salen con $(0,1,3)$ y
  $(0,2,3)$.

La segunda ecuación se cumple de manera automática si $F_{\mu\nu} = \partial_\mu
A_\nu - \partial_\nu A_\mu$.

{{< /details >}}

## Problema 2

Demuestre que las componentes del campo magnético están dadas por

$$
B^k = -\frac{1}{2}\epsilon^{klm}F_{lm}.
$$

{{< details "Solución" >}}

El campo magnético es $\vec{B} = \nabla\times\vec{A}$, es decir, $B^k =
\epsilon^{klm}\partial_lA^m$, con $A^m$ las componentes del vector $\vec{A}$.

En la signatura $(+,-,-,-)$ el cuadripotencial es $A^\mu = (\phi, \vec{A})$ y
$A_m = -A^m$. Por lo tanto

$$
F_{lm} = \partial_lA_m - \partial_mA_l = -(\partial_lA^m - \partial_mA^l)
$$

Contraemos con el símbolo de Levi-Civita. Al renombrar $l \leftrightarrow m$ en
el segundo término y usar $\epsilon^{kml} = -\epsilon^{klm}$, los dos términos
resultan iguales:

$$
\epsilon^{klm}F_{lm} = -2\,\epsilon^{klm}\partial_lA^m = -2B^k
$$

De aquí $B^k = -\tfrac{1}{2}\epsilon^{klm}F_{lm}$. Por ejemplo, $B^3 =
-\tfrac{1}{2}(F_{12} - F_{21}) = -F_{12} = B_z$.

{{< /details >}}

## Problema 3

Derive la fuerza de Lorentz en forma tensorial.

{{< details "Solución" >}}

La acción de una partícula de masa $m$ y carga $q$ en un campo electromagnético
es

$$
S = -m\int\sqrt{\eta_{\mu\nu}\dot{x}^\mu\dot{x}^\nu}\,d\tau - q\int A_\mu\dot{x}^\mu\,d\tau
$$

donde $\dot{x}^\mu = dx^\mu/d\tau = u^\mu$ y, sobre la trayectoria, $u_\mu
u^\mu = 1$. Las derivadas del lagrangiano son

$$
\frac{\partial L}{\partial\dot{x}^\mu} = -mu_\mu - qA_\mu, \qquad \frac{\partial L}{\partial x^\mu} = -q\,(\partial_\mu A_\nu)u^\nu
$$

Como $dA_\mu/d\tau = (\partial_\nu A_\mu)u^\nu$, la ecuación de Euler-Lagrange
da

$$
m\frac{du_\mu}{d\tau} = q\,(\partial_\mu A_\nu - \partial_\nu A_\mu)u^\nu
$$

$$
\frac{dp^\mu}{d\tau} = q\,F^{\mu\nu}u_\nu
$$

**Comprobación.** Con $u^\nu = \gamma(1, \vec{v})$, la componente $x$ es

$$
\frac{dp_x}{d\tau} = q\gamma\,(E_x + v_yB_z - v_zB_y)
$$

Como $d\tau = dt/\gamma$, resulta $d\vec{p}/dt = q(\vec{E} +
\vec{v}\times\vec{B})$. La componente temporal da la potencia:
$d\mathcal{E}/dt = q\vec{E}\cdot\vec{v}$.

{{< /details >}}

## Problema 4

Utilizando la transformación de Lorentz

$$
\begin{aligned} t' &= \gamma(t - \beta x) & \qquad x' &= \gamma(x - \beta t) \\ y' &= y & \qquad z' &= z \end{aligned}
$$

y la expresión usual del tensor $F_{\mu\nu}$ en función de las componentes del
campo eléctrico y el campo magnético:

- a) Encuentre explícitamente todas las componentes del tensor $F'_{\mu\nu} =
  \frac{\partial x^\alpha}{\partial x'^\mu}\frac{\partial x^\beta}{\partial
  x'^\nu}F_{\alpha\beta}$.
- b) Utilizando el resultado anterior, escriba las leyes de transformación de
  todas las componentes del campo eléctrico y del campo magnético.
- c) Demuestre que $B^2 - E^2$ es invariante de Lorentz.
- d) Demuestre que $\vec{E}\cdot\vec{B}$ es invariante de Lorentz.

{{< details "Solución" >}}

**a)** La transformación inversa es $t = \gamma(t' + \beta x')$, $x =
\gamma(x' + \beta t')$. Las derivadas no nulas son

$$
\frac{\partial t}{\partial t'} = \frac{\partial x}{\partial x'} = \gamma, \qquad \frac{\partial t}{\partial x'} = \frac{\partial x}{\partial t'} = \gamma\beta, \qquad \frac{\partial y}{\partial y'} = \frac{\partial z}{\partial z'} = 1
$$

Como $F_{\mu\nu}$ es antisimétrico, basta calcular seis componentes:

$$
\begin{aligned} F'_{01} &= \gamma^2F_{01} + \gamma^2\beta^2F_{10} = F_{01} = E_x \\ F'_{02} &= \gamma(F_{02} + \beta F_{12}) = \gamma(E_y - \beta B_z) \\ F'_{03} &= \gamma(F_{03} + \beta F_{13}) = \gamma(E_z + \beta B_y) \\ F'_{12} &= \gamma(F_{12} + \beta F_{02}) = -\gamma(B_z - \beta E_y) \\ F'_{13} &= \gamma(F_{13} + \beta F_{03}) = \gamma(B_y + \beta E_z) \\ F'_{23} &= F_{23} = -B_x \end{aligned}
$$

Las componentes diagonales son cero y $F'_{\nu\mu} = -F'_{\mu\nu}$.

**b)** Al comparar con la forma del tensor en función de los campos primados:

$$
\begin{aligned} E'_x &= E_x & \qquad B'_x &= B_x \\ E'_y &= \gamma(E_y - \beta B_z) & \qquad B'_y &= \gamma(B_y + \beta E_z) \\ E'_z &= \gamma(E_z + \beta B_y) & \qquad B'_z &= \gamma(B_z - \beta E_y) \end{aligned}
$$

**c)** Agrupamos las componentes que se mezclan entre sí:

$$
B_z'^2 - E_y'^2 = \gamma^2\left[(B_z - \beta E_y)^2 - (E_y - \beta B_z)^2\right] = \gamma^2(1 - \beta^2)(B_z^2 - E_y^2)
$$

Como $\gamma^2(1 - \beta^2) = 1$, queda $B_z'^2 - E_y'^2 = B_z^2 - E_y^2$. Del
mismo modo $B_y'^2 - E_z'^2 = B_y^2 - E_z^2$. Al sumar las dos igualdades y la
de las componentes $x$, se obtiene $B'^2 - E'^2 = B^2 - E^2$.

Es la contracción $\tfrac{1}{2}F_{\mu\nu}F^{\mu\nu} = B^2 - E^2$, un escalar.

**d)** Los productos de las componentes transversales son

$$
E'_yB'_y + E'_zB'_z = \gamma^2\left[(E_y - \beta B_z)(B_y + \beta E_z) + (E_z + \beta B_y)(B_z - \beta E_y)\right]
$$

Los términos en $\beta$ se cancelan y queda

$$
\gamma^2(1 - \beta^2)(E_yB_y + E_zB_z) = E_yB_y + E_zB_z
$$

Con $E_x' B_x' = E_xB_x$, resulta $\vec{E}\,'\cdot\vec{B}\,' =
\vec{E}\cdot\vec{B}$. Corresponde al escalar

$$
\epsilon^{\mu\nu\rho\sigma}F_{\mu\nu}F_{\rho\sigma},
$$

salvo un factor numérico.

{{< /details >}}

## Problema 5

Los campos $\vec{E}$ y $\vec{B}$ de cierto campo electromagnético forman un
ángulo $\theta$. ¿Cuál debe ser el valor del ángulo $\theta$ para que este sea
invariante de Lorentz? Fundamente matemáticamente su respuesta.

{{< details "Solución" >}}

Del [problema 4](#problema-4), la cantidad $\vec{E}\cdot\vec{B} = EB\cos\theta$
es invariante, pero los módulos $E$ y $B$ cambian con el sistema de referencia.
En general $\theta$ también cambia:

$$
\cos\theta' = \frac{EB}{E'B'}\cos\theta
$$

**Si $\theta = 90^\circ$**, entonces $\vec{E}\cdot\vec{B} = 0$ en todos los
sistemas. Los campos son perpendiculares para todo observador, siempre que
ninguno de los dos se anule.

**Si $\theta \ne 90^\circ$**, entonces $\vec{E}\cdot\vec{B} \ne 0$ y el ángulo
no puede ser invariante. En este caso siempre hay un sistema en el que los
campos son paralelos (o antiparalelos). Tomemos en él la dirección común como
eje $y$, con $\vec{E} = E\hat{y}$ y $\vec{B} = B\hat{y}$. Un boost a lo largo de
$x$ da

$$
\vec{E}\,' = \gamma(E\,\hat{y} + \beta B\,\hat{z}), \qquad \vec{B}\,' = \gamma(B\,\hat{y} - \beta E\,\hat{z})
$$

que ya no son paralelos: el primero se inclina hacia $+z$ y el segundo hacia
$-z$. Es decir, el ángulo cambia al pasar de un sistema a otro.

El único valor invariante es $\theta = 90^\circ$, como ocurre con las ondas
electromagnéticas planas en el vacío.

{{< /details >}}

## Problema 6

Utilizando la regla de transformación de la conexión, demuestre explícitamente
que las siguientes derivadas covariantes son tensores:

- a) $\nabla_\lambda T^{\mu\nu} = \partial_\lambda T^{\mu\nu} +
  \Gamma^\mu_{\lambda\sigma}T^{\sigma\nu} +
  \Gamma^\nu_{\lambda\sigma}T^{\mu\sigma}$
- b) $\nabla_\lambda T^\mu{}_\nu = \partial_\lambda T^\mu{}_\nu +
  \Gamma^\mu_{\lambda\sigma}T^\sigma{}_\nu -
  \Gamma^\sigma_{\lambda\nu}T^\mu{}_\sigma$
- c) $\nabla_\gamma T_{\mu\nu} = \partial_\lambda T_{\mu\nu} -
  \Gamma^\sigma_{\lambda\mu}T_{\sigma\nu} -
  \Gamma^\sigma_{\lambda\nu}T_{\mu\sigma}$

**Nota:** en c) el índice de la derivada covariante es $\lambda$, no $\gamma$.

{{< details "Solución" >}}

Abreviamos $\Lambda^\mu{}_\alpha = \partial x'^\mu/\partial x^\alpha$ y
$\bar\Lambda^\alpha{}_\mu = \partial x^\alpha/\partial x'^\mu$. La conexión se
transforma como

$$
\Gamma'^\mu_{\lambda\sigma} = \Lambda^\mu{}_\alpha\bar\Lambda^\beta{}_\lambda\bar\Lambda^\gamma{}_\sigma\,\Gamma^\alpha_{\beta\gamma} + \Lambda^\mu{}_\alpha\frac{\partial^2x^\alpha}{\partial x'^\lambda\partial x'^\sigma}
$$

Al derivar $\Lambda^\mu{}_\alpha\bar\Lambda^\alpha{}_\sigma = \delta^\mu_\sigma$
se ve que el término no homogéneo también se puede escribir como

$$
\Lambda^\mu{}_\alpha\frac{\partial^2x^\alpha}{\partial x'^\lambda\partial x'^\sigma} = -\bar\Lambda^\beta{}_\lambda\bar\Lambda^\gamma{}_\sigma\,\partial_\beta\Lambda^\mu{}_\gamma
$$

De aquí salen dos contracciones útiles.

**Índice contravariante.** Para un vector $V'^\sigma = \Lambda^\sigma{}_\gamma
V^\gamma$,

$$
\Gamma'^\mu_{\lambda\sigma}V'^\sigma = \Lambda^\mu{}_\alpha\bar\Lambda^\beta{}_\lambda\,\Gamma^\alpha_{\beta\gamma}V^\gamma - \bar\Lambda^\beta{}_\lambda(\partial_\beta\Lambda^\mu{}_\gamma)V^\gamma \qquad (1)
$$

**Índice covariante.** Para un covector $W'_\sigma = \bar\Lambda^\gamma{}_\sigma
W_\gamma$,

$$
\Gamma'^\sigma_{\lambda\nu}W'_\sigma = \bar\Lambda^\beta{}_\lambda\bar\Lambda^\rho{}_\nu\,\Gamma^\gamma_{\beta\rho}W_\gamma + (\partial'_\lambda\bar\Lambda^\gamma{}_\nu)W_\gamma \qquad (2)
$$

**a)** La derivada parcial de $T'^{\mu\nu} =
\Lambda^\mu{}_\alpha\Lambda^\nu{}_\rho T^{\alpha\rho}$ tiene tres términos:

$$
\partial'_\lambda T'^{\mu\nu} = \bar\Lambda^\beta{}_\lambda\left[\Lambda^\mu{}_\alpha\Lambda^\nu{}_\rho\,\partial_\beta T^{\alpha\rho} + (\partial_\beta\Lambda^\mu{}_\alpha)\Lambda^\nu{}_\rho T^{\alpha\rho} + \Lambda^\mu{}_\alpha(\partial_\beta\Lambda^\nu{}_\rho)T^{\alpha\rho}\right]
$$

Al sumar los dos términos con la conexión, la relación (1) aplicada al índice
$\mu$ y al índice $\nu$ aporta los dos últimos términos con signo contrario.
Queda

$$
\nabla'_\lambda T'^{\mu\nu} = \bar\Lambda^\beta{}_\lambda\Lambda^\mu{}_\alpha\Lambda^\nu{}_\rho\,\nabla_\beta T^{\alpha\rho}
$$

un tensor de rango (2,1).

**b)** Ahora $T'^\mu{}_\nu = \Lambda^\mu{}_\alpha\bar\Lambda^\rho{}_\nu
T^\alpha{}_\rho$ y

$$
\partial'_\lambda T'^\mu{}_\nu = \bar\Lambda^\beta{}_\lambda\Lambda^\mu{}_\alpha\bar\Lambda^\rho{}_\nu\,\partial_\beta T^\alpha{}_\rho + \bar\Lambda^\beta{}_\lambda(\partial_\beta\Lambda^\mu{}_\alpha)\bar\Lambda^\rho{}_\nu T^\alpha{}_\rho + \Lambda^\mu{}_\alpha(\partial'_\lambda\bar\Lambda^\rho{}_\nu)T^\alpha{}_\rho
$$

El segundo término se cancela con el de (1). El tercero se cancela con el de
(2), que entra con signo menos. Resulta

$$
\nabla'_\lambda T'^\mu{}_\nu = \bar\Lambda^\beta{}_\lambda\Lambda^\mu{}_\alpha\bar\Lambda^\rho{}_\nu\,\nabla_\beta T^\alpha{}_\rho
$$

un tensor de rango (1,2).

**c)** Con $T'_{\mu\nu} = \bar\Lambda^\alpha{}_\mu\bar\Lambda^\rho{}_\nu
T_{\alpha\rho}$:

$$
\partial'_\lambda T'_{\mu\nu} = \bar\Lambda^\beta{}_\lambda\bar\Lambda^\alpha{}_\mu\bar\Lambda^\rho{}_\nu\,\partial_\beta T_{\alpha\rho} + (\partial'_\lambda\bar\Lambda^\alpha{}_\mu)\bar\Lambda^\rho{}_\nu T_{\alpha\rho} + \bar\Lambda^\alpha{}_\mu(\partial'_\lambda\bar\Lambda^\rho{}_\nu)T_{\alpha\rho}
$$

La relación (2), aplicada a cada índice y restada, elimina los dos últimos
términos:

$$
\nabla'_\lambda T'_{\mu\nu} = \bar\Lambda^\beta{}_\lambda\bar\Lambda^\alpha{}_\mu\bar\Lambda^\rho{}_\nu\,\nabla_\beta T_{\alpha\rho}
$$

un tensor de rango (0,3).

{{< /details >}}

## Problema 7

La métrica del espacio-tiempo de Friedmann-Robertson-Walker (FRW) en coordenadas
cartesianas está dada por

$$
ds^2 = c^2dt^2 - a(t)^2(dx^2 + dy^2 + dz^2),
$$

donde la función $a(t)$ se conoce como factor de escala. Calcule todas las
componentes no nulas de la conexión del espacio-tiempo de FRW en estas
coordenadas.

{{< details "Solución" >}}

Usamos $x^0 = ct$, de modo que $g_{00} = 1$, $g_{ij} = -a^2\delta_{ij}$, y

$$
\Gamma^\lambda_{\mu\nu} = \frac{1}{2}g^{\lambda\sigma}\left(\partial_\mu g_{\sigma\nu} + \partial_\nu g_{\sigma\mu} - \partial_\sigma g_{\mu\nu}\right)
$$

La métrica es diagonal y solo depende de $x^0$. La única derivada no nula es

$$
\partial_0g_{ij} = -\frac{2a\dot{a}}{c}\,\delta_{ij}, \qquad \dot{a} = \frac{da}{dt}
$$

Las conexiones deben tener entonces un índice 0 y dos índices espaciales
iguales:

$$
\Gamma^0_{ij} = -\frac{1}{2}g^{00}\,\partial_0g_{ij} = \frac{a\dot{a}}{c}\,\delta_{ij}
$$

$$
\Gamma^i_{0j} = \Gamma^i_{j0} = \frac{1}{2}g^{ii}\,\partial_0g_{ij} = \frac{\dot{a}}{ca}\,\delta^i_j
$$

Es decir:

- $\Gamma^0_{11} = \Gamma^0_{22} = \Gamma^0_{33} = a\dot{a}/c$
- $\Gamma^1_{01} = \Gamma^2_{02} = \Gamma^3_{03} = \dot{a}/(ca)$, y las que se
  obtienen al intercambiar los índices de abajo.

Si se usa $t$ como coordenada en lugar de $x^0 = ct$, resultan $\Gamma^t_{ii} =
a\dot{a}/c^2$ y $\Gamma^i_{ti} = \dot{a}/a$.

{{< /details >}}

## Problema 8

La métrica de Schwarzschild en coordenadas esféricas está dada por

$$
ds^2 = A(r)c^2dt^2 - B(r)dr^2 - r^2(d\theta^2 + \sin^2\theta\,d\phi^2),
$$

donde $A(r)$ y $B(r)$ son funciones que dependen solo de la coordenada $r$ y que
se mostrarán explícitamente en las últimas semanas del curso. Calcule todas las
componentes no nulas de la conexión de dicha métrica.

{{< details "Solución" >}}

Con $x^0 = ct$, la métrica es $g_{\mu\nu} = \operatorname{diag}(A, -B, -r^2,
-r^2\sin^2\theta)$. Para una métrica diagonal, y sin suma sobre índices
repetidos,

$$
\Gamma^\mu_{\mu\nu} = \frac{1}{2}\,\partial_\nu\ln|g_{\mu\mu}|, \qquad \Gamma^\mu_{\nu\nu} = -\frac{1}{2g_{\mu\mu}}\,\partial_\mu g_{\nu\nu} \quad (\mu \ne \nu)
$$

Las derivadas que no se anulan son las de $g_{00}$, $g_{rr}$, $g_{\theta\theta}$
y $g_{\phi\phi}$ respecto de $r$, y la de $g_{\phi\phi}$ respecto de $\theta$.
Con $A' = dA/dr$ y $B' = dB/dr$:

$$
\Gamma^0_{0r} = \frac{A'}{2A}
$$

$$
\Gamma^r_{00} = \frac{A'}{2B}, \qquad \Gamma^r_{rr} = \frac{B'}{2B}, \qquad \Gamma^r_{\theta\theta} = -\frac{r}{B}, \qquad \Gamma^r_{\phi\phi} = -\frac{r\sin^2\theta}{B}
$$

$$
\Gamma^\theta_{r\theta} = \frac{1}{r}, \qquad \Gamma^\theta_{\phi\phi} = -\sin\theta\cos\theta
$$

$$
\Gamma^\phi_{r\phi} = \frac{1}{r}, \qquad \Gamma^\phi_{\theta\phi} = \cot\theta
$$

Son nueve, más las que resultan de la simetría $\Gamma^\lambda_{\mu\nu} =
\Gamma^\lambda_{\nu\mu}$.

{{< /details >}}

## Problema 9

La métrica de Schwarzschild en coordenadas esféricas está dada por

$$
ds^2 = \left(1 - \frac{r_s}{r}\right)c^2dt^2 - \left(1 - \frac{r_s}{r}\right)^{-1}dr^2 - r^2(d\theta^2 + \sin^2\theta\,d\phi^2),
$$

donde $r_s = \dfrac{2GM}{c^2}$ se conoce como el radio de Schwarzschild. Calcule
todas las componentes no nulas de la conexión de dicha métrica.

{{< details "Solución" >}}

Es la métrica del [problema 8](#problema-8) con

$$
A = 1 - \frac{r_s}{r}, \qquad B = \frac{1}{A}
$$

Entonces $A' = r_s/r^2$ y $B'/B = -A'/A$. Como $A = (r - r_s)/r$, se tiene

$$
\frac{A'}{A} = \frac{r_s}{r(r - r_s)}
$$

Al reemplazar en las conexiones generales:

$$
\Gamma^0_{0r} = \frac{r_s}{2r(r - r_s)}, \qquad \Gamma^r_{rr} = -\frac{r_s}{2r(r - r_s)}
$$

$$
\Gamma^r_{00} = \frac{AA'}{2} = \frac{r_s(r - r_s)}{2r^3}
$$

$$
\Gamma^r_{\theta\theta} = -(r - r_s), \qquad \Gamma^r_{\phi\phi} = -(r - r_s)\sin^2\theta
$$

Las angulares no dependen de $A$ ni de $B$:

$$
\Gamma^\theta_{r\theta} = \Gamma^\phi_{r\phi} = \frac{1}{r}, \qquad \Gamma^\theta_{\phi\phi} = -\sin\theta\cos\theta, \qquad \Gamma^\phi_{\theta\phi} = \cot\theta
$$

Lejos de la masa, $\Gamma^r_{00} \approx r_s/(2r^2) = GM/(c^2r^2)$: es la
aceleración de la gravedad newtoniana dividida entre $c^2$.

{{< /details >}}
