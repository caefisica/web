---
title: "Electromagnetismo I: examen parcial 2021-II"
layout: "exam"
exam: "Examen parcial"
semester: "2021-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/13B8pZh6UlreeCIEEWM7zck2oggTEIpBs/view"
date: 2026-12-22
draft: false
math: true
---

Solo se permite el uso de calculadora y tablas de integración.

## Problema 1

Una esfera de radio $a$ está dividida en dos hemisferios sobre los que se
encuentran distribuidas cargas con densidades superficiales uniformes $+\sigma$
(hemisferio superior) y $-\sigma$ (hemisferio inferior), como se muestra en la
figura.

{{< svg src="hemisferios.typ" alt="Esfera de radio a centrada en el origen, con densidad de carga +σ en el hemisferio superior y −σ en el inferior" >}}

1. Determinar el campo eléctrico sobre el eje de simetría (eje $z$).
2. Determinar el potencial eléctrico sobre el eje de simetría (eje $z$).
3. Haciendo uso de las partes 1 y 2, hallar el campo y el potencial eléctrico en
   el centro de la esfera y analizar su comportamiento en los polos.
4. Obtener el campo y el potencial eléctrico en puntos tales que $|z| \gg a$.

{{< details "Solución" >}}

Conviene hallar primero el potencial y derivarlo después. Un anillo de la esfera
en el ángulo $\theta$ tiene carga $dq = \pm\sigma\, 2\pi a^2 \sin\theta\,
d\theta$, y todos sus puntos están a la distancia $\sqrt{z^2 + a^2 -
2az\cos\theta}$ del punto $z$ del eje.

**2.** Sumamos los anillos de los dos hemisferios:

$$
V(z) = \frac{\sigma a^2}{2\varepsilon_0} \left[
\int_0^{\pi/2} \frac{\sin\theta\, d\theta}{\sqrt{z^2 + a^2 - 2az\cos\theta}} -
\int_{\pi/2}^{\pi} \frac{\sin\theta\, d\theta}{\sqrt{z^2 + a^2 - 2az\cos\theta}}
\right]
$$

La primitiva del integrando es $\sqrt{z^2 + a^2 - 2az\cos\theta}/(az)$. Al
evaluar los límites,

$$
V(z) = \frac{\sigma a}{2\varepsilon_0 z}
\left[ 2\sqrt{z^2 + a^2} - |z - a| - |z + a| \right]
$$

Dentro de la esfera $|z - a| + |z + a| = 2a$, y fuera esa suma vale $2|z|$:

$$
V(z) =
\begin{cases}
\dfrac{\sigma a}{\varepsilon_0 z} \left( \sqrt{z^2 + a^2} - a \right), & |z| < a \\[2ex]
\dfrac{\sigma a}{\varepsilon_0 z} \left( \sqrt{z^2 + a^2} - |z| \right), & |z| > a
\end{cases}
$$

**1.** Por simetría el campo sobre el eje solo tiene componente $z$, y $E_z =
-dV/dz$:

$$
E_z(z) =
\begin{cases}
-\dfrac{\sigma a^2}{\varepsilon_0 z^2} \left( 1 - \dfrac{a}{\sqrt{z^2 + a^2}} \right), & |z| < a \\[2ex]
\dfrac{\sigma a^3}{\varepsilon_0 z^2 \sqrt{z^2 + a^2}}, & |z| > a
\end{cases}
$$

**3.** Cerca del centro $\sqrt{z^2 + a^2} \approx a + z^2/(2a)$. Entonces

$$
V(0) = 0, \qquad \vec{E}(0) = -\frac{\sigma}{2\varepsilon_0}\, \hat{z}
$$

El campo apunta del hemisferio positivo al negativo.

En el polo norte, $z = a$, el potencial es continuo y el campo no:

$$
V(a) = \frac{\sigma a}{\varepsilon_0} \left( \sqrt{2} - 1 \right), \qquad
E_z(a^-) = -\frac{\sigma}{\varepsilon_0} \left( 1 - \frac{1}{\sqrt{2}} \right), \qquad
E_z(a^+) = \frac{\sigma}{\sqrt{2}\, \varepsilon_0}
$$

El salto es $E_z(a^+) - E_z(a^-) = \sigma/\varepsilon_0$, como exige la ley de
Gauss al cruzar una superficie cargada. En el polo sur $V(-a) = -V(a)$, el campo
toma los mismos valores dentro y fuera, y el salto corresponde a la densidad
$-\sigma$.

**4.** Para $|z| \gg a$ usamos $\sqrt{z^2 + a^2} \approx |z| + a^2/(2|z|)$:

$$
V(z) \approx \frac{\sigma a^3}{2\varepsilon_0 z|z|}, \qquad
E_z(z) \approx \frac{\sigma a^3}{\varepsilon_0 |z|^3}
$$

Es el resultado de un dipolo $\vec{p} = 2\pi\sigma a^3\, \hat{z}$. La carga
total es cero, así que no aparece el término de carga puntual.

{{< /details >}}

## Problema 2

Considere una esfera de radio $a$ centrada en el origen de coordenadas. La
esfera está cargada en su superficie con densidad superficial de carga $\sigma =
\sigma_0 \cos\theta$. Calcular:

1. El momento monopolar.
2. El momento dipolar.
3. El momento cuadrupolar.
4. La aproximación multipolar del potencial electrostático en cualquier punto
   del espacio.

{{< details "Solución" >}}

**1.** El momento monopolar es la carga total:

$$
q = \int \sigma\, dA =
2\pi a^2 \sigma_0 \int_0^{\pi} \cos\theta \sin\theta\, d\theta = 0
$$

**2.** Por simetría alrededor del eje $z$, el dipolo solo tiene componente $z$:

$$
p_z = \int \sigma\, a\cos\theta\, dA =
2\pi a^3 \sigma_0 \int_0^{\pi} \cos^2\theta \sin\theta\, d\theta =
\frac{4}{3}\pi a^3 \sigma_0
$$

**3.** Las componentes son $Q_{ij} = \int \sigma\, (3x_i x_j - a^2
\delta_{ij})\, dA$. El factor entre paréntesis no cambia al pasar de $\vec{r}$ a
$-\vec{r}$, mientras que $\sigma_0\cos\theta$ cambia de signo. Cada par de
puntos opuestos se cancela y $Q_{ij} = 0$ para todas las componentes.

**4.** La densidad es proporcional a $P_1(\cos\theta)$, así que todos los demás
momentos también son cero. Fuera de la esfera el término dipolar es el potencial
exacto:

$$
V(r, \theta) = \frac{p_z \cos\theta}{4\pi\varepsilon_0 r^2} =
\frac{\sigma_0 a^3}{3\varepsilon_0} \frac{\cos\theta}{r^2}, \qquad r \ge a
$$

Dentro de la esfera la solución de Laplace con $l = 1$, finita en el origen y
continua en $r = a$, es

$$
V(r, \theta) = \frac{\sigma_0}{3\varepsilon_0}\, r\cos\theta, \qquad r \le a
$$

El campo interior es uniforme: $\vec{E} = -\sigma_0/(3\varepsilon_0)\, \hat{z}$.

{{< /details >}}

## Problema 3

Un cascarón cilíndrico infinito de radio $a$ es dividido longitudinalmente en
cuartos de cilindro que se fijan a potenciales $V$, $0$, $-V$, $0$
respectivamente, como se muestra en la figura. Calcular la distribución de
potencial

{{< svg src="cilindro.typ" alt="Sección del cilindro: potencial V en el primer cuadrante, 0 en el segundo, −V en el tercero y 0 en el cuarto; el ángulo θ se mide desde el eje x" >}}

1. dentro del cilindro.
2. fuera del cilindro.

{{< details "Solución" >}}

El potencial en la superficie es la suma de dos problemas más simples. Uno tiene
$\pm V/2$ según el signo de $y$ y el otro $\pm V/2$ según el signo de $x$:

$$
\phi(a, \theta) = \frac{V}{2} \left[
\operatorname{sgn}(\sin\theta) + \operatorname{sgn}(\cos\theta) \right]
$$

La suma da $V$, $0$, $-V$ y $0$ en los cuatro cuadrantes. Las series de Fourier
son

$$
\operatorname{sgn}(\sin\theta) =
\frac{4}{\pi} \sum_{n\ \text{impar}} \frac{\sin n\theta}{n}, \qquad
\operatorname{sgn}(\cos\theta) =
\frac{4}{\pi} \sum_{n\ \text{impar}} (-1)^{(n-1)/2}\, \frac{\cos n\theta}{n}
$$

**1.** Dentro, cada término de Laplace que es finito en el origen crece como
$r^n$:

$$
\phi(r, \theta) = \frac{2V}{\pi} \sum_{n\ \text{impar}}
\frac{1}{n} \left( \frac{r}{a} \right)^n
\left[ \sin n\theta + (-1)^{(n-1)/2} \cos n\theta \right]
$$

La serie se puede sumar:

$$
\phi(r, \theta) = \frac{V}{\pi} \left[
\arctan\frac{2ar\sin\theta}{a^2 - r^2} +
\arctan\frac{2ar\cos\theta}{a^2 - r^2} \right], \qquad r < a
$$

**2.** Fuera, el potencial debe quedar acotado cuando $r \to \infty$. Se
reemplaza $(r/a)^n$ por $(a/r)^n$:

$$
\phi(r, \theta) = \frac{2V}{\pi} \sum_{n\ \text{impar}}
\frac{1}{n} \left( \frac{a}{r} \right)^n
\left[ \sin n\theta + (-1)^{(n-1)/2} \cos n\theta \right]
$$

$$
\phi(r, \theta) = \frac{V}{\pi} \left[
\arctan\frac{2ar\sin\theta}{r^2 - a^2} +
\arctan\frac{2ar\cos\theta}{r^2 - a^2} \right], \qquad r > a
$$

Comprobación: cuando $r \to a$ cada arcotangente tiende a $\pm\pi/2$ según el
signo de $\sin\theta$ o de $\cos\theta$, y se recuperan los potenciales de la
superficie.

{{< /details >}}

## Problema 4

Dos superficies esféricas concéntricas de radios $a$ y $b$ ($a < b$) se
encuentran sometidas a los potenciales $V(a, \theta) = V_a$ y $V(b, \theta) =
V_b \cos\theta$. Determinar el potencial electrostático en la región comprendida
entre las superficies esféricas.

{{< details "Solución" >}}

Con simetría azimutal la solución general es $\sum_l (A_l r^l + B_l r^{-l-1})
P_l(\cos\theta)$. Los datos de contorno solo contienen $P_0 = 1$ y $P_1 =
\cos\theta$, así que basta con $l = 0$ y $l = 1$:

$$
V(r, \theta) = A_0 + \frac{B_0}{r} +
\left( A_1 r + \frac{B_1}{r^2} \right) \cos\theta
$$

Para $l = 0$ el potencial vale $V_a$ en $r = a$ y cero en $r = b$:

$$
A_0 = -\frac{a V_a}{b - a}, \qquad B_0 = \frac{ab V_a}{b - a}
$$

Para $l = 1$ vale cero en $r = a$ y $V_b$ en $r = b$:

$$
A_1 = \frac{b^2 V_b}{b^3 - a^3}, \qquad B_1 = -\frac{a^3 b^2 V_b}{b^3 - a^3}
$$

El potencial entre las esferas es

$$
V(r, \theta) = V_a\, \frac{a(b - r)}{r(b - a)} +
V_b\, \frac{b^2 (r^3 - a^3)}{r^2 (b^3 - a^3)} \cos\theta
$$

{{< /details >}}

## Problema 5

Considere una carga puntual $q$, la cual es colocada en la bisectriz de dos
conductores ideales planos que forman un ángulo de $45^\circ$ (ver figura). Si
la carga está a una distancia $d$ de los conductores, encuentre:

{{< svg src="cuna.typ" alt="Dos planos conductores conectados a tierra que forman un ángulo de 45 grados, con una carga en la bisectriz a la distancia d de cada plano" >}}

1. El potencial electrostático en el espacio entre los conductores.
2. La fuerza sobre la carga puntual.

{{< details "Solución" >}}

Como $360^\circ/45^\circ = 8$ es par, el método de imágenes funciona con siete
cargas imagen. Al reflejar la carga en los dos planos, y luego las imágenes, se
obtienen ocho cargas de signo alternado sobre una circunferencia con centro en
la arista. Su radio es la distancia de $q$ a la arista:

$$
R = \frac{d}{\sin 22.5^\circ} \approx 2.613\, d
$$

**1.** Ponemos la arista en el eje $z$ y un conductor en el plano $\varphi = 0$.
Las cargas son $q_k = (-1)^k q$, con $k = 0, 1, \dots, 7$, y están en $z = 0$, a
la distancia $R$ de la arista y en los ángulos

$$
\varphi_k = 22.5^\circ + 45^\circ k
$$

En coordenadas cilíndricas $(s, \varphi, z)$ el potencial entre los conductores,
$0 \le \varphi \le 45^\circ$, es

$$
V(s, \varphi, z) = \frac{q}{4\pi\varepsilon_0} \sum_{k=0}^{7}
\frac{(-1)^k}{\sqrt{s^2 + R^2 - 2sR\cos(\varphi - \varphi_k) + z^2}}
$$

Cada plano conductor deja las cargas en parejas de signo opuesto a igual
distancia, por lo que $V = 0$ en los dos.

**2.** La fuerza sobre $q$ es la que ejercen las siete imágenes. La imagen $k$
está a la distancia $2R\sin(k\pi/8)$. Por simetría solo queda la componente a lo
largo de la bisectriz, y la de cada imagen es su fuerza por $\sin(k\pi/8)$:

$$
F = \frac{q^2}{16\pi\varepsilon_0 R^2} \sum_{k=1}^{7}
\frac{(-1)^k}{\sin(k\pi/8)}
$$

La suma vale $-3.563$. Con $R = d/\sin 22.5^\circ$,

$$
F \approx -0.522\, \frac{q^2}{16\pi\varepsilon_0 d^2} \approx
-0.0104\, \frac{q^2}{\varepsilon_0 d^2}
$$

El signo negativo indica que la fuerza va por la bisectriz hacia la arista. Los
conductores atraen a la carga.

{{< /details >}}
