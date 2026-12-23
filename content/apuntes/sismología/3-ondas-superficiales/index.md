---
title: "Ondas superficiales y dispersión"
description:
  "Las ondas de Rayleigh y de Love viajan pegadas a la superficie, y su
  velocidad depende del periodo."
lead:
  "Las ondas de Rayleigh y de Love viajan pegadas a la superficie, y su
  velocidad depende del periodo."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 30
types: ["física"]
---

En el registro de un sismo lejano, las ondas más grandes llegan al final. Viajan
por la superficie y se reparten en un círculo en vez de una esfera: su amplitud
baja como $r^{-1/2}$, y la de las ondas de cuerpo, como $r^{-1}$. Este capítulo
sigue las clases 12 a 16.

|                      | Rayleigh                    | Love                                 |
| -------------------- | --------------------------- | ------------------------------------ |
| Está hecha de        | P y SV                      | SH                                   |
| Movimiento del suelo | Elipse en el plano vertical | Horizontal, perpendicular al avance  |
| Componentes          | Vertical y radial           | Transversal                          |
| Qué necesita         | Una superficie libre        | Una capa lenta sobre un medio rápido |

## Ondas de Rayleigh

Busca una onda que avance en $x$ con velocidad $c$ y decaiga con la profundidad.
Tiene una parte P y otra SV, las dos evanescentes, y eso exige $c < \beta$. En
la superficie la tracción es cero. Las dos condiciones solo se cumplen a la vez
si

$$
\left(2 - \frac{c^2}{\beta^2}\right)^2 = 4\sqrt{1 - \frac{c^2}{\alpha^2}}\sqrt{1 - \frac{c^2}{\beta^2}}. \tag{1}
$$

En un sólido de Poisson, (1) da $c = 0.919\,\beta$. La frecuencia no aparece: en
un medio uniforme la onda de Rayleigh no se dispersa.

El desplazamiento, con $k$ el número de onda y $z$ hacia abajo, es

$$
\begin{aligned}
u_x &= Ak\,\text{sen}(\omega t - kx)\left[e^{-0.85kz} - 0.58e^{-0.39kz}\right],\\
u_z &= Ak\cos(\omega t - kx)\left[-0.85e^{-0.85kz} + 1.47e^{-0.39kz}\right].
\end{aligned} \tag{2}
$$

Los dos componentes están desfasados un cuarto de ciclo, y cada punto recorre
una elipse. En la superficie el eje vertical es 1.5 veces el horizontal y el
giro es **retrógrado**: arriba de la elipse, el suelo se mueve hacia la fuente.
A la profundidad de $0.19\Lambda$ el corchete de $u_x$ cambia de signo, y más
abajo el giro se invierte.

{{< svg src="rayleigh.typ" alt="Amplitud de los desplazamientos horizontal y vertical contra la profundidad en longitudes de onda. El horizontal se anula en 0,19 y cambia de signo. El vertical crece un poco y después decae. Los dos son pequeños a una longitud de onda." caption="Amplitudes de la onda de Rayleigh con la profundidad, en un sólido de Poisson." >}}

El movimiento llega hasta cerca de una longitud de onda. Un periodo largo tiene
una longitud de onda larga y siente la roca más profunda, que suele ser más
rápida. Por eso en la Tierra la onda de Rayleigh sí se dispersa.

## Ondas de Love

Una capa de espesor $h$ y velocidad $\beta_1$ está sobre un medio con $\beta_2 >
\beta_1$. Una SH que llega al fondo más allá del ángulo crítico se refleja por
completo, y en la superficie también. Queda atrapada. Solo sobreviven los
ángulos en que los rebotes se suman en fase:

$$
\tan\left[\omega h\sqrt{\frac{1}{\beta_1^2} - \frac{1}{c^2}}\right] = \frac{\mu_2\sqrt{1 - c^2/\beta_2^2}}{\mu_1\sqrt{c^2/\beta_1^2 - 1}}, \qquad \beta_1 < c < \beta_2. \tag{3}
$$

Aquí la frecuencia sí aparece: la onda de Love siempre se dispersa. Como la
tangente se repite, hay varias soluciones para una misma $\omega$. La primera es
el **modo fundamental** y las otras son los **sobretonos**. El sobretono $n$
existe solo si

$$
T < \frac{2h}{n}\sqrt{\frac{1}{\beta_1^2} - \frac{1}{\beta_2^2}}. \tag{4}
$$

**Ejemplo.** Una corteza de 40 km con $\beta_1 = 3.9$ km/s y $\rho_1 = 2.8$
g/cm³ está sobre un manto con 4.6 km/s y 3.3 g/cm³. El primer sobretono existe
para periodos menores que 10.9 s. El modo fundamental va a 3.98 km/s con $T =
10$ s, y a 4.50 km/s con $T = 60$ s. Los periodos cortos viven en la corteza y
los largos sienten el manto.

## Velocidad de fase y de grupo

Suma dos ondas de frecuencias y números de onda casi iguales:

$$
\cos(\omega_1t - k_1x) + \cos(\omega_2t - k_2x) = 2\cos(\omega t - kx)\cos(\delta\omega\,t - \delta k\,x). \tag{5}
$$

El primer factor son las crestas, que van a la **velocidad de fase** $c =
\omega/k$. El segundo es la envolvente, que va a la **velocidad de grupo**

$$
U = \frac{d\omega}{dk} = c - \Lambda\frac{dc}{d\Lambda}. \tag{6}
$$

La energía viaja con el grupo. En la Tierra $c$ suele crecer con $\Lambda$, así
que $U < c$.

{{< svg src="dispersion.typ" alt="Velocidades de fase y de grupo de la onda de Love contra el periodo. La de fase sube de 3,9 a 4,5 kilómetros por segundo. La de grupo está siempre debajo y tiene un mínimo cerca de 15 segundos." caption="Modo fundamental de Love para la corteza del ejemplo." >}}

Medir $U$ es directo: divide la distancia entre el tiempo de llegada de cada
periodo.

**Ejemplo.** Un sismo en California se registra en Nueva York, a 4200 km. Las
ondas de 45 s llegan a los 1145 s. Entonces $U = 3.7$ km/s.

Con la curva $U(T)$ se busca el perfil $\beta(z)$ que la explica. Así se sabe
que la litosfera oceánica vieja es más rápida que la joven. También sirve el
ruido: al correlacionar meses de registro de dos estaciones aparece la onda que
viajaría de una a la otra.

## Tsunamis

Una ola en un océano de profundidad $d$ cumple $\omega^2 = gk\tanh(kd)$. Hay dos
límites:

- **Agua poco profunda**, $\Lambda\gg d$: $c = U = \sqrt{gd}$. No hay
  dispersión.
- **Agua profunda**, $\Lambda\ll d$: $c = \sqrt{g/k}$ y $U = c/2$.

Un tsunami mide cientos de kilómetros de largo, así que para él todo el océano
es poco profundo.

**Ejemplo.** Con $d = 4000$ m, $c = 198$ m/s, unos 713 km/h. Cruza 10 000 km en
14.0 h. Con 50 m de agua baja a 80 km/h. Llega menos rápido, y la ola crece
porque su energía se junta.

## Preguntas

**1.** Muestra que $u_x$ de Rayleigh se anula a $0.19\Lambda$.

{{< details "Solución" >}}

De (2), $e^{-0.85kz} = 0.58e^{-0.39kz}$. Entonces $0.46kz = -\ln0.58$ y $kz =
1.18$. Con $k = 2\pi/\Lambda$, $z = 0.19\Lambda$.

{{< /details >}}

**2.** Una onda de Love llega desde el oeste. ¿Qué componente la registra?

{{< details "Solución" >}}

La onda avanza hacia el este y el suelo se mueve de lado, en horizontal. La
registra el componente norte-sur.

{{< /details >}}

**3.** En la figura, $U$ tiene un mínimo. ¿Qué se ve en el sismograma?

{{< details "Solución" >}}

Cerca del mínimo, un rango de periodos tiene casi la misma $U$ y llega a la vez.
Se suman en un paquete grande al final del tren de ondas. Se llama **fase de
Airy**.

{{< /details >}}
