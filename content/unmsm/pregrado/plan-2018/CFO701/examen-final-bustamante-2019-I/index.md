---
title: "Electromagnetismo II: examen final 2019-I (Bustamante)"
layout: "exam"
exam: "Examen final (Bustamante)"
semester: "2019-I"
author: "angel-guillermo-bustamante-dominguez"
original: "https://drive.google.com/file/d/1_hMNTbAifrPq12qKNkpErpgx-e2miHYX/view"
date: 2026-12-22
draft: false
math: true
---

Solo está disponible la parte B del examen: 1 hora y 30 minutos. En la hoja
estos problemas llevan los números 11-12-13, 14-15-16 y 17-18-19-20.

## Problema 1

Una onda monocromática polarizada circularmente cae oblicuamente sobre el plano
de la frontera de un dieléctrico. Determine la polarización de las ondas
reflejadas y refractadas.

{{< details "Solución" >}}

Se separa la onda incidente en dos componentes: $E_\perp$, perpendicular al
plano de incidencia, y $E_\parallel$, contenida en él. En la polarización
circular las dos tienen la misma amplitud $E_0$ y un desfase de $\pm90°$.

Sean $\theta_1$ el ángulo de incidencia y $\theta_2$ el de refracción, con
$n_1\operatorname{sen}\theta_1=n_2\operatorname{sen}\theta_2$. Las fórmulas de
Fresnel para los campos reflejado ($r$) y refractado ($t$) son

$$
r_\perp=-\frac{\operatorname{sen}(\theta_1-\theta_2)}{\operatorname{sen}(\theta_1+\theta_2)},\qquad r_\parallel=\frac{\tan(\theta_1-\theta_2)}{\tan(\theta_1+\theta_2)},
$$

$$
t_\perp=\frac{2\cos\theta_1\operatorname{sen}\theta_2}{\operatorname{sen}(\theta_1+\theta_2)},\qquad t_\parallel=\frac{t_\perp}{\cos(\theta_1-\theta_2)}.
$$

Los cuatro coeficientes son reales. El desfase entre las componentes sigue
siendo de $90°$, salvo un cambio de signo, pero sus amplitudes ya no son
iguales. Por eso las dos ondas quedan **polarizadas elípticamente**, con los
ejes de la elipse paralelo y perpendicular al plano de incidencia.

**Onda refractada.** La relación entre los semiejes es

$$
\frac{E_\parallel}{E_\perp}=\frac{t_\parallel}{t_\perp}=\frac{1}{\cos(\theta_1-\theta_2)}\gt1.
$$

El eje mayor está en el plano de incidencia. Los dos coeficientes son positivos,
así que el sentido de giro es el mismo de la onda incidente.

**Onda reflejada.** La relación entre los semiejes es

$$
\frac{|E_\parallel|}{|E_\perp|}=\left|\frac{r_\parallel}{r_\perp}\right|=\frac{|\cos(\theta_1+\theta_2)|}{\cos(\theta_1-\theta_2)}\lt1.
$$

El eje mayor es perpendicular al plano de incidencia. Hay tres casos, según el
ángulo de Brewster, $\tan\theta_B=n_2/n_1$:

- Si $\theta_1\lt\theta_B$, el sentido de giro, visto por quien recibe la onda,
  es opuesto al de la onda incidente.
- Si $\theta_1=\theta_B$, entonces $\theta_1+\theta_2=90°$ y $r_\parallel=0$. La
  onda reflejada queda **polarizada linealmente**, perpendicular al plano de
  incidencia.
- Si $\theta_1\gt\theta_B$, $r_\parallel$ cambia de signo y el sentido de giro
  es el de la onda incidente.

**Casos límite.** En incidencia normal las dos relaciones valen $1$: ambas ondas
son circulares y la reflejada gira en sentido opuesto.

Si $n_1\gt n_2$ y $\theta_1$ supera el ángulo crítico, hay reflexión total. Los
coeficientes $r_\perp$ y $r_\parallel$ tienen módulo $1$ y fases distintas, así
que la onda reflejada es en general elíptica, con los ejes a $45°$ del plano de
incidencia.

{{< /details >}}

## Problema 2

Una celda delgada cilíndrica de carga eléctrica tiene una longitud $l$ y un
radio $a$, donde $l\gg a$. La densidad de carga superficial en la cáscara es
$\sigma$. La cáscara gira alrededor de su eje con una velocidad angular $\omega$
que aumenta lentamente con el tiempo como $\omega=kt$, donde $k$ es una
constante y $t\ge0$, como en la figura. Dejando de lado los efectos de bordes,
determine:

- a) El campo magnético dentro del cilindro.
- b) El campo eléctrico que entra en el cilindro.
- c) La energía del campo eléctrico total y la energía del campo magnético total
  dentro del cilindro.

{{< svg src="cilindro.typ" alt="Cáscara cilíndrica de radio a y longitud l que gira con velocidad angular omega alrededor de su eje, el eje z" >}}

**Nota:** «celda» debe leerse «cáscara», y en la parte b se pide el campo
eléctrico dentro del cilindro.

{{< details "Solución" >}}

**a)** La carga que gira forma una corriente superficial $K=\sigma\omega a$,
igual que un solenoide largo. El campo es uniforme dentro y nulo fuera:

$$
\vec B=\mu_0K\,\hat z=\mu_0\sigma ak\,t\,\hat z.
$$

**b)** La carga de una cáscara cilíndrica larga no produce campo electrostático
en su interior. El único campo es el inducido por el cambio de $\vec B$. Por la
ley de Faraday en un círculo de radio $r\lt a$,

$$
2\pi rE_\phi=-\pi r^2\frac{dB}{dt}\quad\Rightarrow\quad \vec E=-\frac{\mu_0\sigma ak}{2}\,r\,\hat\phi.
$$

El campo no depende del tiempo. Por eso no hay corriente de desplazamiento y el
resultado de la parte a es consistente.

**c)** La energía eléctrica dentro del cilindro es

$$
U_E=\int_0^a\frac{\varepsilon_0E^2}{2}\,2\pi rl\,dr=\frac{\pi\varepsilon_0l}{4}\mu_0^2\sigma^2a^2k^2\int_0^ar^3dr=\frac{\pi}{16}\,\varepsilon_0\mu_0^2\sigma^2k^2a^6l.
$$

La energía magnética es

$$
U_B=\frac{B^2}{2\mu_0}\,\pi a^2l=\frac\pi2\,\mu_0\sigma^2k^2a^4l\,t^2.
$$

El cociente es $U_E/U_B=a^2/(8c^2t^2)$. La energía eléctrica es despreciable
cuando $t\gg a/c$, el tiempo que tarda la luz en cruzar el cilindro.

{{< /details >}}

## Problema 3

Cinco dipolos puntuales idénticos con momentos $\vec d=\vec d_0\cos(\omega t)$
están situados como se señala en las figuras A y B. El vector $\vec d_0$ es
constante y la distancia entre los dipolos es igual a la longitud de la onda
emitida $c/\omega$. Determinar para los dos casos señalados el valor medio de la
intensidad $dI$ de radiación en el ángulo sólido $d\Omega$ respecto al tiempo de
un periodo $T=2\pi/\omega$. Hallar las direcciones para las cuales la radiación
resultará ser máxima.

{{< svg src="dipolos.typ" alt="Figura A: cinco dipolos sobre el eje z, dirigidos a lo largo de z. Figura B: cinco dipolos sobre el eje x, también dirigidos a lo largo de z. En ambas el dipolo central está en el origen" >}}

**Nota:** la longitud de onda es $\lambda=2\pi c/\omega$, no $c/\omega$. La
solución usa una distancia $b$ cualquiera y luego da el resultado para
$b=\lambda$ y para $b=c/\omega$.

{{< details "Solución" >}}

**Un dipolo.** Lejos del dipolo, la intensidad media por unidad de ángulo sólido
es, en unidades gaussianas,

$$
\frac{dI_1}{d\Omega}=\frac{d_0^2\,\omega^4}{8\pi c^3}\operatorname{sen}^2\theta,
$$

donde $\theta$ es el ángulo entre $\vec d_0$ (el eje $z$) y la dirección de
observación $\hat n$. En el SI el factor es $\mu_0d_0^2\omega^4/(32\pi^2c)$.

**Cinco dipolos.** Los campos de dos dipolos vecinos llegan con un desfase
$\delta=\frac{\omega b}{c}\,\hat n\cdot\hat e$, donde $\hat e$ es la dirección
de la fila. La suma de las cinco amplitudes es

$$
\sum_{m=-2}^{2}e^{im\delta}=\frac{\operatorname{sen}(5\delta/2)}{\operatorname{sen}(\delta/2)}.
$$

La intensidad media es entonces

$$
\frac{dI}{d\Omega}=\frac{d_0^2\,\omega^4}{8\pi c^3}\operatorname{sen}^2\theta\;\frac{\operatorname{sen}^2(5\delta/2)}{\operatorname{sen}^2(\delta/2)}.
$$

El último factor vale como máximo $25$, cuando $\delta$ es múltiplo de $2\pi$ y
los cinco campos llegan en fase.

**Caso A.** La fila está en el eje $z$ y $\hat n\cdot\hat e=\cos\theta$. Para
$b=\lambda$, $\delta=2\pi\cos\theta$:

$$
\frac{dI_A}{d\Omega}=\frac{d_0^2\,\omega^4}{8\pi c^3}\operatorname{sen}^2\theta\;\frac{\operatorname{sen}^2(5\pi\cos\theta)}{\operatorname{sen}^2(\pi\cos\theta)}.
$$

Los campos están en fase para $\theta=90°$ y también a lo largo del eje $z$,
pero en esa dirección un dipolo no radia. El máximo está en **todas las
direcciones del plano $xy$**, con una intensidad 25 veces la de un dipolo.

**Caso B.** La fila está en el eje $x$ y $\hat n\cdot\hat
e=\operatorname{sen}\theta\cos\phi$. Para $b=\lambda$:

$$
\frac{dI_B}{d\Omega}=\frac{d_0^2\,\omega^4}{8\pi c^3}\operatorname{sen}^2\theta\;\frac{\operatorname{sen}^2(5\pi\operatorname{sen}\theta\cos\phi)}{\operatorname{sen}^2(\pi\operatorname{sen}\theta\cos\phi)}.
$$

El máximo pide $\theta=90°$ y $\cos\phi=0$ o $\pm1$. Las direcciones son **los
ejes $x$ e $y$**, en los dos sentidos, otra vez con 25 veces la intensidad de un
dipolo.

**Si la distancia es $b=c/\omega$.** Entonces $\delta=\cos\theta$ en el caso A y
$\delta=\operatorname{sen}\theta\cos\phi$ en el caso B. El desfase nunca pasa de
$1$ radián, así que los campos solo están en fase para $\delta=0$. En el caso A
el máximo sigue en todo el plano $xy$. En el caso B solo queda **el eje $y$**,
en los dos sentidos.

{{< /details >}}
