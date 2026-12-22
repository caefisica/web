---
title: "Física Moderna II: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1bjLLA2pAwgiMgrqCm16n3jM2OC-JpbgD/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 4 de noviembre de 2022. Duró 2 horas y 40 minutos y cada pregunta
valía 4 puntos.

## Problema 1

1. Estimar la longitud de onda de los electrones que han sido acelerados desde
   el reposo a través de una diferencia de potencial de 1.00 kV.
2. Una mezcla de hidrógeno ordinario y tritio (el tritio es un isótopo que tiene
   un núcleo con una masa aproximada tres veces mayor que el hidrógeno
   ordinario) se excita y se observa el espectro. ¿Qué separación tendrán las
   longitudes de onda de las líneas $H_\alpha$ de los dos tipos de hidrógeno?

{{< details "Solución" >}}

**1.** El electrón gana la energía $eV = p^2/2m$. Entonces

$$
\lambda = \frac{h}{\sqrt{2meV}} = \frac{12.26\ \text{Å}}{\sqrt{1000}} = 0.388\ \text{Å} = 3.88 \times 10^{-11}\ \text{m}
$$

No hace falta corregir por relatividad: 1 keV es mucho menor que $mc^2 =
511\ \text{keV}$.

**2.** La línea $H_\alpha$ es la transición de $n = 3$ a $n = 2$. Con un núcleo
de masa $M$, la constante de Rydberg lleva la masa reducida:

$$
\frac{1}{\lambda} = \frac{R_\infty}{1 + m/M}\left(\frac{1}{4} - \frac{1}{9}\right) \quad\Rightarrow\quad \lambda = \frac{36}{5R_\infty}\left(1 + \frac{m}{M}\right)
$$

El factor $36/(5R_\infty)$ vale 656.11 nm. Con $M_H = 1836\,m$ y $M_T \approx
3M_H$, la separación es

$$
\lambda_H - \lambda_T = \frac{36}{5R_\infty}\left(\frac{m}{M_H} - \frac{m}{3M_H}\right) = 656.11\ \text{nm} \times \frac{2}{3 \times 1836} = 0.238\ \text{nm}
$$

La línea del hidrógeno ordinario está en 656.47 nm y la del tritio en 656.23 nm,
ambas medidas en el vacío.

{{< /details >}}

## Problema 2

Demostrar en forma general que, para una barrera de estado arbitrario, la
ecuación $R + D = 1$, donde $R$ es el coeficiente de reflexión y $D$ es el
coeficiente de transmisión, es satisfecha automáticamente.

{{< details "Solución" >}}

Sea $V(x)$ una barrera real de cualquier forma, constante lejos de ella: $V =
V_1$ a la izquierda y $V = V_2$ a la derecha, con $E$ mayor que los dos valores.
La función de onda cumple

$$
-\frac{\hbar^2}{2m}\psi'' + V(x)\,\psi = E\psi
$$

Multiplicamos por $\psi^\ast$ y restamos la ecuación conjugada multiplicada por
$\psi$. Como $V$ y $E$ son reales, sus términos se cancelan:

$$
\psi^\ast \psi'' - \psi\,\psi^{\ast\prime\prime} = \frac{d}{dx}\left(\psi^\ast \psi' - \psi\,\psi^{\ast\prime}\right) = 0
$$

La corriente de probabilidad es entonces la misma en todo punto:

$$
j = \frac{\hbar}{2mi}\left(\psi^\ast \psi' - \psi\,\psi^{\ast\prime}\right) = \text{constante}
$$

Lejos de la barrera, para partículas que llegan desde la izquierda,

$$
\psi = \begin{cases} A\,e^{ik_1 x} + B\,e^{-ik_1 x}, & x \to -\infty \\ C\,e^{ik_2 x}, & x \to +\infty \end{cases} \qquad k_i = \frac{\sqrt{2m(E - V_i)}}{\hbar}
$$

Al evaluar $j$ a la izquierda, los términos cruzados se cancelan. Igualamos los
dos lados:

$$
\frac{\hbar k_1}{m}\left(|A|^2 - |B|^2\right) = \frac{\hbar k_2}{m}\,|C|^2
$$

Dividimos entre $\hbar k_1 |A|^2/m$, la corriente incidente:

$$
\underbrace{\frac{|B|^2}{|A|^2}}_{R} + \underbrace{\frac{k_2 |C|^2}{k_1 |A|^2}}_{D} = 1
$$

No usamos la forma de $V(x)$ dentro de la barrera. Solo hizo falta que fuera
real.

Si $E < V_2$, la onda a la derecha es una exponencial real que decae. Su
corriente es cero, de modo que $D = 0$ y $R = 1$, y la ecuación también se
cumple.

{{< /details >}}

## Problema 3

1. Mostrar que para todas las órbitas de Bohr en el átomo de hidrógeno, el
   cociente entre el momento dipolar magnético y el momento angular orbital es
   constante.
2. Encontrar la expresión general del momento dipolar magnético del átomo de
   hidrógeno teniendo en cuenta el movimiento del núcleo. Hacer un diagrama
   esquemático de su sistema.

{{< details "Solución" >}}

**1.** El electrón da una vuelta en el tiempo $2\pi r/v$. Equivale a una espira
de corriente $I = ev/(2\pi r)$ y área $\pi r^2$:

$$
\mu = I\,\pi r^2 = \frac{evr}{2}
$$

El momento angular es $L = mvr$. El cociente no depende de la órbita:

$$
\frac{\mu}{L} = \frac{e}{2m}
$$

Como $L = n\hbar$, el momento magnético es $\mu_n = n\,e\hbar/2m = n\mu_B$. Los
dos vectores son opuestos porque la carga del electrón es negativa.

**2.** El electrón y el núcleo giran con la misma velocidad angular $\omega$
alrededor del centro de masa:

{{< img src="centro-de-masa.png" alt="Electrón y núcleo en órbitas circulares alrededor del centro de masa, en lados opuestos y con velocidades opuestas" >}}

Con $r$ la distancia entre los dos,

$$
r_e = \frac{M}{m + M}\,r, \qquad r_p = \frac{m}{m + M}\,r
$$

Cada carga aporta $\frac{1}{2}q\,\omega r_i^2$. Las cargas tienen signos
opuestos y giran en el mismo sentido, así que sus momentos se restan:

$$
\mu = \frac{e\omega}{2}\left(r_e^2 - r_p^2\right) = \frac{e\omega r^2}{2}\,\frac{M^2 - m^2}{(M + m)^2} = \frac{e\omega r^2}{2}\,\frac{M - m}{M + m}
$$

El momento angular total es

$$
L = m\omega r_e^2 + M\omega r_p^2 = \frac{mM}{m + M}\,\omega r^2
$$

Eliminamos $\omega r^2$:

$$
\mu = \frac{e}{2}\,\frac{M - m}{mM}\,L = \frac{e}{2m}\left(1 - \frac{m}{M}\right)L
$$

La condición de Bohr se aplica al momento angular total, $L = n\hbar$:

$$
\mu_n = n\,\mu_B\left(1 - \frac{m}{M}\right)
$$

El vector apunta en sentido contrario a $\vec{L}$. Con $M \to \infty$ se
recupera el resultado de la parte 1. En el hidrógeno $m/M = 1/1836$ y la
corrección es del 0.05 %. Este cálculo solo incluye el movimiento orbital, no el
espín.

{{< /details >}}

## Problema 4

1. Encuentre las raíces del determinante secular

   $$
   \begin{vmatrix} \alpha_A - E & \beta - ES \\ \beta - ES & \alpha_B - E \end{vmatrix} = 0
   $$

2. Encuentre los coeficientes correspondientes a las dos energías.

{{< details "Solución" >}}

El determinante aparece al buscar un orbital molecular $\psi = c_A \phi_A + c_B
\phi_B$, donde $S$ es la integral de solapamiento de $\phi_A$ y $\phi_B$.

**1.** Al desarrollar el determinante queda una ecuación cuadrática en $E$:

$$
(1 - S^2)\,E^2 - (\alpha_A + \alpha_B - 2\beta S)\,E + \alpha_A \alpha_B - \beta^2 = 0
$$

Sus raíces son

$$
E_\pm = \frac{\alpha_A + \alpha_B - 2\beta S \pm \sqrt{(\alpha_A + \alpha_B - 2\beta S)^2 - 4(1 - S^2)(\alpha_A \alpha_B - \beta^2)}}{2(1 - S^2)}
$$

El radicando también se escribe $(\alpha_A - \alpha_B)^2 + 4(\beta - \alpha_A
S)(\beta - \alpha_B S)$. $E_-$ es la energía del orbital enlazante y $E_+$ la
del antienlazante.

**2.** Los coeficientes cumplen la primera fila del sistema:

$$
(\alpha_A - E)\,c_A + (\beta - ES)\,c_B = 0
$$

Para cada raíz, el cociente es

$$
\lambda_\pm = \frac{c_B}{c_A} = \frac{E_\pm - \alpha_A}{\beta - E_\pm S}
$$

La normalización $c_A^2 + c_B^2 + 2c_A c_B S = 1$ fija el valor de cada uno:

$$
c_A = \frac{1}{\sqrt{1 + \lambda_\pm^2 + 2\lambda_\pm S}}, \qquad c_B = \lambda_\pm\,c_A
$$

Si los dos átomos son iguales, $\alpha_A = \alpha_B = \alpha$ y el resultado se
reduce a

$$
E = \frac{\alpha + \beta}{1 + S}, \qquad c_A = c_B = \frac{1}{\sqrt{2(1 + S)}}
$$

$$
E = \frac{\alpha - \beta}{1 - S}, \qquad c_A = -c_B = \frac{1}{\sqrt{2(1 - S)}}
$$

Como $\beta$ es negativo, la primera es la energía más baja en los casos
usuales.

{{< /details >}}

## Problema 5

Suponiendo que la separación de equilibrio en las moléculas de H³⁵Cl y H³⁷Cl es
la misma e igual a 1.27 Å, calcular para cada una:

1. La constante $B$ para los niveles rotacionales.
2. La energía de los dos primeros niveles excitados rotacionales.
3. Las frecuencias y longitudes de onda de las transiciones $\ell = 0 \to \ell =
   1$ y $\ell = 1 \to \ell = 2$.
4. La diferencia de frecuencia entre líneas sucesivas.

{{< details "Solución" >}}

Los niveles del rotor rígido son

$$
E_\ell = B\,\ell(\ell + 1), \qquad B = \frac{\hbar^2}{2I}, \qquad I = \mu r_0^2
$$

La masa reducida es $\mu = m_H m_{Cl}/(m_H + m_{Cl})$. Usamos $m_H =
1.0078\ \text{u}$, $m_{35} = 34.969\ \text{u}$ y $m_{37} = 36.966\ \text{u}$.

**1.** Las masas reducidas, los momentos de inercia y las constantes son

| Molécula | $\mu$ (u) | $I$ (kg m²)              | $B$ (meV) | $B/hc$ (cm⁻¹) |
| -------- | --------- | ------------------------ | --------- | ------------- |
| H³⁵Cl    | 0.9796    | $2.6236 \times 10^{-47}$ | 1.3228    | 10.669        |
| H³⁷Cl    | 0.9811    | $2.6276 \times 10^{-47}$ | 1.3208    | 10.653        |

**2.** Los dos primeros niveles excitados son $E_1 = 2B$ y $E_2 = 6B$:

| Molécula | $E_1$ (meV) | $E_2$ (meV) |
| -------- | ----------- | ----------- |
| H³⁵Cl    | 2.646       | 7.937       |
| H³⁷Cl    | 2.642       | 7.925       |

**3.** La transición de $\ell$ a $\ell + 1$ tiene la frecuencia $\nu = 2B(\ell +
1)/h$, y $\lambda = c/\nu$:

| Molécula | $\nu_{0\to1}$ (THz) | $\lambda_{0\to1}$ (µm) | $\nu_{1\to2}$ (THz) | $\lambda_{1\to2}$ (µm) |
| -------- | ------------------- | ---------------------- | ------------------- | ---------------------- |
| H³⁵Cl    | 0.6397              | 468.6                  | 1.2795              | 234.3                  |
| H³⁷Cl    | 0.6388              | 469.3                  | 1.2775              | 234.7                  |

**4.** Las líneas sucesivas están igualmente espaciadas:

$$
\Delta\nu = \frac{2B}{h} = \begin{cases} 0.6397\ \text{THz}, & \text{H}^{35}\text{Cl} \\ 0.6388\ \text{THz}, & \text{H}^{37}\text{Cl} \end{cases}
$$

Los dos isótopos difieren en solo 0.15 %, que es la diferencia entre sus masas
reducidas.

{{< /details >}}
