---
title: "Esfuerzo, deformación y ondas elásticas"
description:
  "De la ley de Hooke en tres dimensiones salen las dos ondas que cruzan la
  Tierra: la P y la S."
lead:
  "De la ley de Hooke en tres dimensiones salen las dos ondas que cruzan la
  Tierra: la P y la S."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 10
types: ["física"]
---

Un terremoto deforma la roca y la suelta. La roca responde como un resorte, y la
perturbación viaja. Este capítulo sigue las clases 1 a 8.

## Esfuerzo

Corta un cuerpo con un plano de normal $\hat n$. El material de un lado empuja o
jala al del otro. La fuerza por unidad de área es la **tracción** $\vec T$.
Depende de la orientación del plano, y el **tensor de esfuerzos** la da para
cualquier $\hat n$:

$$
T_i = \sigma_{ij}n_j. \tag{1}
$$

El índice repetido se suma de 1 a 3. Los términos $\sigma_{11}$, $\sigma_{22}$ y
$\sigma_{33}$ son normales a las caras de un cubo y los demás son cortantes. Un
cubo pequeño no gira solo, así que $\sigma_{ij} = \sigma_{ji}$ y quedan seis
números distintos.

Hay tres planos perpendiculares donde el cortante es cero. Sus normales son los
**ejes principales**, los vectores propios de $\sigma$, y los valores propios
son los esfuerzos principales. La presión es el promedio de los tres con el
signo cambiado, $p = -\sigma_{kk}/3$, porque aquí la tensión es positiva.

## Deformación

Si todo el cuerpo se traslada, no se deforma. Importa cómo cambia el
desplazamiento $\vec u$ de un punto a otro:

$$
e_{ij} = \frac{1}{2}\left(\frac{\partial u_i}{\partial x_j} + \frac{\partial u_j}{\partial x_i}\right). \tag{2}
$$

La traza es la **dilatación** $\theta = e_{kk} = \nabla\cdot\vec u$, el cambio
relativo de volumen. La parte antisimétrica de $\partial u_i/\partial x_j$ es
una rotación y no guarda energía elástica.

## Ley de Hooke

Para deformaciones pequeñas, el esfuerzo es proporcional a la deformación. En un
material isótropo bastan dos constantes, las de Lamé:

$$
\sigma_{ij} = \lambda\theta\,\delta_{ij} + 2\mu e_{ij}. \tag{3}
$$

$\mu$ es la **rigidez**: mide la resistencia al corte y vale cero en un fluido.
$\lambda$ no tiene un significado directo, pero se combina con $\mu$ en las
constantes que sí se miden:

| Constante              | Qué mide                                 | Fórmula                                       |
| ---------------------- | ---------------------------------------- | --------------------------------------------- |
| Módulo de volumen $K$  | Presión para reducir el volumen          | $\lambda + \frac{2}{3}\mu$                    |
| Módulo de Young $E$    | Tensión para estirar una barra           | $\dfrac{\mu(3\lambda + 2\mu)}{\lambda + \mu}$ |
| Razón de Poisson $\nu$ | Cuánto se adelgaza la barra al estirarla | $\dfrac{\lambda}{2(\lambda + \mu)}$           |

En muchas rocas $\lambda\approx\mu$. Con la igualdad exacta el material se llama
**sólido de Poisson** y tiene $\nu = 0.25$.

**Ejemplo.** Un granito tiene $\lambda = \mu = 30$ GPa. Entonces $K = 50$ GPa y
$E = 75$ GPa.

## Las dos ondas

La segunda ley de Newton para un trozo de material sin fuerzas externas es

$$
\rho\frac{\partial^2 u_i}{\partial t^2} = \frac{\partial\sigma_{ij}}{\partial x_j}. \tag{4}
$$

Pon (3) y (2) en (4), con $\lambda$ y $\mu$ constantes:

$$
\rho\,\ddot{\vec u} = (\lambda + 2\mu)\nabla(\nabla\cdot\vec u) - \mu\nabla\times(\nabla\times\vec u). \tag{5}
$$

Todo campo se separa en una parte sin rotación y otra sin divergencia, $\vec u =
\nabla\phi + \nabla\times\vec\psi$. Cada parte cumple su propia ecuación de
onda:

$$
\nabla^2\phi = \frac{1}{\alpha^2}\ddot\phi, \quad \alpha = \sqrt{\frac{\lambda + 2\mu}{\rho}}; \qquad
\nabla^2\vec\psi = \frac{1}{\beta^2}\ddot{\vec\psi}, \quad \beta = \sqrt{\frac{\mu}{\rho}}. \tag{6}
$$

- La **onda P** comprime y estira. El material se mueve en la dirección en que
  avanza la onda.
- La **onda S** corta sin cambiar el volumen. El material se mueve de lado. No
  existe en un líquido, porque ahí $\mu = 0$.

{{< svg src="ondas.typ" alt="Dos mallas deformadas por una onda que avanza a la derecha. En la onda P las líneas verticales se juntan y se separan. En la onda S las líneas verticales suben y bajan sin juntarse." caption="Una malla de roca al paso de una onda P y de una onda S. Las dos avanzan a la derecha." >}}

$\alpha$ siempre es mayor que $\beta$. En un sólido de Poisson, $\alpha =
\sqrt3\,\beta$.

**Ejemplo.** Para el granito de arriba, con $\rho = 2700$ kg/m³, $\alpha = 5.77$
km/s y $\beta = 3.33$ km/s.

### A qué distancia fue el sismo

La P llega primero. Si las dos ondas siguen el mismo camino de longitud $d$, el
retraso de la S es

$$
\Delta t = d\left(\frac{1}{\beta} - \frac{1}{\alpha}\right). \tag{7}
$$

**Ejemplo.** En la corteza, con $\alpha = 6$ km/s y $\beta = \alpha/\sqrt3$,
resulta $d = 8.2\,\Delta t$, con $d$ en kilómetros y $\Delta t$ en segundos. Un
retraso de 24 s pone el sismo a 197 km. Con tres estaciones, tres círculos se
cruzan cerca del epicentro.

## Ondas planas

Una onda armónica plana tiene la forma

$$
u = A\,e^{i(\omega t - \vec k\cdot\vec x)}, \qquad k = \frac{2\pi}{\Lambda} = \frac{\omega}{v}, \tag{8}
$$

con $\Lambda$ la longitud de onda. El vector $\vec k$ apunta hacia donde avanza
la onda. El vector **lentitud** $\vec s = \vec k/\omega$ tiene la misma
dirección y su módulo es $1/v$.

**Ejemplo.** Una onda P de 0.5 Hz a 8 km/s tiene $\Lambda = 16$ km y $k = 0.39$
km⁻¹. Un cuerpo mucho más pequeño que $\Lambda$ casi no la perturba.

La energía cinética y la elástica son iguales en promedio. Para una onda de
amplitud $A$, la densidad de energía y el flujo son

$$
\bar{\mathcal E} = \frac{1}{2}\rho A^2\omega^2, \qquad \bar F = \frac{1}{2}\rho v A^2\omega^2. \tag{9}
$$

Desde una fuente pequeña, la onda se reparte en esferas de área $4\pi r^2$. El
flujo baja como $1/r^2$ y la amplitud, como $1/r$.

## Los tres componentes

Un sismómetro registra el movimiento vertical, el norte-sur y el este-oeste.
Conviene girar los dos horizontales:

- **Radial**: sobre la línea que va de la fuente a la estación.
- **Transversal**: horizontal y perpendicular a esa línea.

La onda S se separa entonces en **SV**, que se mueve en el plano vertical del
rayo, y **SH**, que solo aparece en el componente transversal. La P aparece en
el vertical y el radial.

## Preguntas

**1.** Una onda P armónica viaja a 10 km/s y su deformación máxima es $10^{-8}$.
Halla la amplitud del desplazamiento para periodos de 1, 10 y 100 s.

{{< details "Solución" >}}

Con $u = A\cos(\omega t - kx)$, la deformación máxima es $kA$. Como $k =
2\pi/(\alpha T)$,

$$
A = \frac{10^{-8}\alpha T}{2\pi}.
$$

Son 16 µm, 0.16 mm y 1.6 mm. Para la misma deformación, una onda de periodo
largo mueve más el suelo.

{{< /details >}}

**2.** Una onda S viaja en $x$ con $u_y = A\,\text{sen}(\omega t - kx)$. Halla
la dilatación y los esfuerzos.

{{< details "Solución" >}}

Solo $\partial u_y/\partial x$ es distinta de cero, así que $e_{xy} = e_{yx} =
-\frac{1}{2}kA\cos(\omega t - kx)$ y $\theta = 0$. De (3),

$$
\sigma_{xy} = \sigma_{yx} = -\mu kA\cos(\omega t - kx),
$$

y los demás son cero. La onda S no cambia el volumen.

{{< /details >}}

**3.** Para la onda P $u_x = A\,\text{sen}(\omega t - kx)$, ¿hay esfuerzo en $y$
y en $z$, aunque nada se mueve en esas direcciones?

{{< details "Solución" >}}

Sí. La única deformación es $e_{xx} = \theta = -kA\cos(\omega t - kx)$, y (3) da

$$
\sigma_{xx} = (\lambda + 2\mu)e_{xx}, \qquad \sigma_{yy} = \sigma_{zz} = \lambda e_{xx}.
$$

La roca vecina impide que el material se expanda hacia los lados, y eso cuesta
un esfuerzo. Por eso $\alpha$ lleva $\lambda + 2\mu$ en vez de $E$.

{{< /details >}}
