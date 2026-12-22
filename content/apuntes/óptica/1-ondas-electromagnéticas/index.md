---
title: "Ondas electromagnéticas"
description:
  "Cómo se describe una onda que viaja, qué relación hay entre los campos de la
  luz y cuánta energía y momento transporta."
lead:
  "Cómo se describe una onda que viaja, qué relación hay entre los campos de la
  luz y cuánta energía y momento transporta."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 10
types: ["física"]
---

## Una onda que viaja

Toma una forma cualquiera $f(x)$. Si la desplazas con rapidez $v$ hacia $+x$ sin
deformarla, en el instante $t$ tienes

$$
\psi(x, t) = f(x - vt). \tag{1}
$$

Con $f(x + vt)$, la forma viaja hacia $-x$. Por eso, para saber hacia dónde va
una onda, agrupa $x$ y $t$ en una sola combinación y mira el signo.

**Ejemplo.** En $\psi = A\,e^{-4x^2 + 24xt - 36t^2}$, el exponente es un
cuadrado perfecto: $-4(x - 3t)^2$. La onda es un pulso que viaja hacia $+x$ con
rapidez 3, en las unidades de $x$ y $t$.

Al derivar (1) dos veces respecto de $x$ y de $t$ aparece la **ecuación de
onda**:

$$
\frac{\partial^2\psi}{\partial x^2} = \frac{1}{v^2}\frac{\partial^2\psi}{\partial t^2}. \tag{2}
$$

Es lineal. La suma de dos soluciones también es solución, y de ahí salen la
interferencia y la difracción.

### La onda armónica

La forma más útil es un coseno:

$$
\psi(x, t) = A\cos(kx - \omega t + \varphi). \tag{3}
$$

| Magnitud          | Símbolo   | Relación                    |
| ----------------- | --------- | --------------------------- |
| Longitud de onda  | $\lambda$ | $\lambda = 2\pi/k$          |
| Periodo           | $T$       | $T = 2\pi/\omega$           |
| Frecuencia        | $\nu$     | $\nu = 1/T$                 |
| Rapidez de fase   | $v$       | $v = \omega/k = \lambda\nu$ |
| Fase en el origen | $\varphi$ | Depende de cuándo empiezas  |

## La luz

Las ecuaciones de Maxwell en el vacío dan la ecuación (2) para cada componente
de $\vec{E}$ y de $\vec{B}$, con la rapidez

$$
c = \frac{1}{\sqrt{\varepsilon_0\mu_0}} = 2.998\times10^8\ \text{m/s}.
$$

Una onda plana que viaja hacia $+x$ es

$$
\vec{E} = E_0\cos(kx - \omega t)\,\hat{y}, \qquad
\vec{B} = \frac{E_0}{c}\cos(kx - \omega t)\,\hat{z}. \tag{4}
$$

De Maxwell salen tres reglas, válidas para toda onda plana en el vacío:

- $\vec{E}$ y $\vec{B}$ son perpendiculares entre sí y a la dirección de avance.
- $\vec{E}\times\vec{B}$ apunta hacia donde va la onda.
- Los dos campos están en fase, y $E = cB$ en cada punto.

{{< svg src="onda.typ" alt="Onda plana en perspectiva. El campo eléctrico oscila en el plano vertical y el magnético en el horizontal. Los dos se anulan en los mismos puntos del eje x." caption="Los campos de una onda plana. $\vec{E}$ y $\vec{B}$ crecen y se anulan a la vez." >}}

### Dentro de un material

En un medio transparente la luz avanza con $v = c/n$, donde $n$ es el **índice
de refracción**. La frecuencia la fija la fuente y no cambia al entrar. Cambia
la longitud de onda:

$$
\lambda = \frac{\lambda_0}{n}. \tag{5}
$$

Aquí $\lambda_0$ es la longitud de onda en el vacío. También cambia la relación
entre los campos: $E = vB$, así que $B_0 = nE_0/c$.

## La energía

Los campos guardan energía. Por unidad de volumen,

$$
u_E = \frac{1}{2}\varepsilon_0E^2, \qquad u_B = \frac{B^2}{2\mu_0}. \tag{6}
$$

Como $B = E/c$, las dos son iguales, y la densidad total es $u =
\varepsilon_0E^2$. Esa energía avanza con rapidez $c$. La potencia por unidad de
área es el **vector de Poynting**:

$$
\vec{S} = \frac{1}{\mu_0}\vec{E}\times\vec{B}, \qquad S = uc = \varepsilon_0cE^2. \tag{7}
$$

En la luz visible, $S$ oscila unas $10^{15}$ veces por segundo. Ningún detector
la sigue, y todos miden su promedio, la **irradiancia** o intensidad. El
promedio de $\cos^2$ es $\frac{1}{2}$:

$$
I = \langle S\rangle = \frac{1}{2}\varepsilon_0cE_0^2. \tag{8}
$$

En un medio de índice $n$, se multiplica por $n$. Lo importante es que $I\propto
E_0^2$: si duplicas la amplitud, la intensidad se cuadruplica.

## El momento

La luz también transporta momento lineal. Una energía $U$ que avanza en una
dirección lleva $p = U/c$. Al chocar con una superficie, ejerce la **presión de
radiación**:

$$
P = \frac{I}{c}\ \text{(si se absorbe)}, \qquad P = \frac{2I}{c}\ \text{(si se refleja)}. \tag{9}
$$

Al reflejarse, el momento se invierte y su cambio es el doble. La ecuación (9)
supone incidencia perpendicular.

**Ejemplo.** Un puntero láser de 5 mW tiene un haz de 1 mm de radio. Su
intensidad es

$$
I = \frac{5\times10^{-3}}{\pi(10^{-3})^2} = 1.6\times10^3\ \text{W/m}^2,
$$

mayor que la del Sol a mediodía, que es de unos $10^3\ \text{W/m}^2$. Por (8),
$E_0 = 1.1\times10^3$ V/m y $B_0 = E_0/c = 3.7\times10^{-6}$ T. Sobre un espejo,
la fuerza es $2\times(5\times10^{-3})/c = 3.3\times10^{-11}$ N.

## La forma del frente de onda

Un **frente de onda** une los puntos con la misma fase. Si nada absorbe la luz,
la misma potencia cruza cada frente, y la amplitud depende de cómo crece su
área:

| Onda       | Fuente     | Área del frente | Intensidad   | Amplitud          |
| ---------- | ---------- | --------------- | ------------ | ----------------- |
| Plana      | Muy lejana | Constante       | Constante    | Constante         |
| Cilíndrica | Una línea  | $2\pi rL$       | $\sim 1/r$   | $\sim 1/\sqrt{r}$ |
| Esférica   | Un punto   | $4\pi r^2$      | $\sim 1/r^2$ | $\sim 1/r$        |

Lejos de una fuente puntual, un pedazo pequeño del frente esférico parece plano.
Por eso la luz del Sol o de una estrella se trata como una onda plana.

## Preguntas

**1.** En un vidrio, el campo de una onda es $E = 30\cos\left[2\pi\left(\frac{x}
{400\ \text{nm}} - (5\times10^{14}\ \text{Hz})\,t\right)\right]$ V/m. Halla el
índice del vidrio, la longitud de onda en el vacío, la amplitud de $\vec{B}$ y
la intensidad.

{{< details "Solución" >}}

La rapidez es $v = \lambda\nu = (400\times10^{-9})(5\times10^{14}) =
2.0\times10^8$ m/s. Entonces $n = c/v = 1.5$ y $\lambda_0 = n\lambda = 600$ nm.

La amplitud magnética es $B_0 = E_0/v = 1.5\times10^{-7}$ T. La intensidad es
$I = \frac{1}{2}n\varepsilon_0cE_0^2 = 1.8\ \text{W/m}^2$.

{{< /details >}}

**2.** Un foco emite 3 W de luz visible por igual en todas direcciones. Un
puntero de 1 mW tiene un haz de 1 mm de radio. Compara sus intensidades a 2 m.
¿Por qué el puntero es más peligroso para el ojo?

{{< details "Solución" >}}

La luz del foco se reparte en una esfera: $I = 3/(4\pi\,2^2) = 0.060\
\text{W/m}^2$. La del puntero casi no se abre: $I = 10^{-3}/(\pi\,10^{-6}) =
320\ \text{W/m}^2$. Es unas 5000 veces mayor.

Además, los rayos del puntero llegan paralelos y el ojo los concentra en un
punto muy pequeño de la retina.

{{< /details >}}

**3.** Una vela solar es un espejo delgado que el Sol empuja con su luz. ¿Qué
área por kilogramo necesita para que ese empuje iguale la atracción del Sol?
¿Depende de la distancia? A la distancia de la Tierra, $I = 1361\ \text{W/m}^2$
y la gravedad del Sol es $5.93\times10^{-3}\ \text{m/s}^2$.

{{< details "Solución" >}}

El empuje es $2IA/c$ y la atracción, $mg$:

$$
\frac{A}{m} = \frac{gc}{2I} = \frac{(5.93\times10^{-3})(3.00\times10^8)}{2(1361)} \approx 650\ \text{m}^2/\text{kg}.
$$

No depende de la distancia. La intensidad y la gravedad caen las dos como
$1/r^2$, y el cociente no cambia.

{{< /details >}}
