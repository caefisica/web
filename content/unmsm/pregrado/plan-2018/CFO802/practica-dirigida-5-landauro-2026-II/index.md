---
title: "Física del Estado Sólido I: práctica dirigida 5, 2026-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 5 (Landauro)"
semester: "2026-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/1DArEG_PozqObiqci73Tya_dVP10U2EoR/view"
date: 2026-12-29
draft: false
math: true
---

## Problema 1

**Termodinámica del gas de electrones libres.** Para un gas de electrones libres
con un número fijo de electrones que ocupan un volumen $V$ y con la energía de
Fermi $E_F$, mostrar matemáticamente que:

- (a) $\frac{\partial E_F}{\partial V} = -\frac{2E_F}{3V}$.
- (b) La energía cinética promedio de los electrones es $3E_F/5$.
- (c) La presión del gas de electrones es $2E_T/(3V)$, donde $E_T$ es la energía
  cinética electrónica total.
- (d) El módulo _bulk_ del gas de electrones es $10E_T/(9V)$.

Este problema se repite de la
[práctica dirigida 5 de 2022-II](../practica-dirigida-5-landauro-2022-ii/#problema-1),
donde está resuelto.

## Problema 2

**Parámetros de Fermi en unidades prácticas.** Un gas de electrones libres (en
tres dimensiones) con densidad de portadores de carga $n$ posee, a $T = 0\
\text{K}$, el vector de onda de Fermi $k_F = (3\pi^2n)^{1/3}$. Muestre que la
energía de Fermi $E_F = (\hbar k_F)^2/(2m)$ y la temperatura de Fermi $T_F =
E_F/k_B$ de un gas de electrones libres también pueden ser obtenidos por medio
de las siguientes relaciones prácticas:

$$
E_F = 7{,}86\ \text{eV}\cdot\left(\frac{n}{10^{23}\ \text{cm}^{-3}}\right)^{2/3} \qquad\text{y}\qquad T_F = 9{,}12\times10^4\ \text{K}\cdot\left(\frac{n}{10^{23}\ \text{cm}^{-3}}\right)^{2/3}.
$$

Está resuelto en la parte (a) del
[problema 2 de la práctica dirigida 5 de 2022-II](../practica-dirigida-5-landauro-2022-ii/#problema-2).

## Problema 3

**Densidad de estados (DOS) en baja dimensionalidad.** Determine analíticamente
la densidad de estados $g(E)$ para un gas de electrones libres confinado en:

- (a) Dos dimensiones (2D), demostrando que es independiente de la energía $E$.
- (b) Una dimensión (1D), demostrando que es proporcional a $1/\sqrt{E}$.

{{< details "Solución" >}}

En los dos casos se cuentan los estados con energía menor que $E$, con dos
espines por cada $k$, y se deriva respecto de $E$. La energía es $E =
\hbar^2k^2/(2m)$, es decir, $k = \sqrt{2mE}/\hbar$.

**(a)** En un área $A$ cada $\vec{k}$ ocupa $(2\pi)^2/A$. Los estados con
energía menor que $E$ llenan un círculo de radio $k$. Por unidad de área son

$$
\mathcal{N}(E) = 2\,\frac{\pi k^2}{(2\pi)^2} = \frac{k^2}{2\pi} = \frac{mE}{\pi\hbar^2} \quad\Rightarrow\quad g_{2D}(E) = \frac{d\mathcal{N}}{dE} = \frac{m}{\pi\hbar^2}.
$$

No depende de $E$.

**(b)** En una longitud $L$ cada $k$ ocupa $2\pi/L$. Los estados con energía
menor que $E$ llenan el segmento de $-k$ a $k$. Por unidad de longitud son

$$
\mathcal{N}(E) = 2\,\frac{2k}{2\pi} = \frac{2}{\pi\hbar}\sqrt{2mE} \quad\Rightarrow\quad g_{1D}(E) = \frac{1}{\pi\hbar}\sqrt{\frac{2m}{E}}\propto\frac{1}{\sqrt{E}}.
$$

En general, $\mathcal{N}\propto k^D\propto E^{D/2}$ en $D$ dimensiones, así que
$g\propto E^{D/2-1}$. En tres dimensiones resulta la conocida $\sqrt{E}$.

{{< /details >}}

## Problema 4

**Cálculo numérico para un metal real (cobre).** El cobre (Cu) cristaliza en una
estructura FCC con una constante de red $a = 0{,}361\ \text{nm}$. Asumiendo que
cada átomo de cobre aporta un electrón de conducción al gas de electrones:

- (a) Calcule la densidad de electrones $n$ (en $\text{m}^{-3}$).
- (b) Calcule la energía de Fermi $E_F$ (en eV) y la velocidad de Fermi $v_F$
  (en m/s).

{{< details "Solución" >}}

**(a)** La celda cúbica FCC tiene cuatro átomos y cada uno aporta un electrón:

$$
n = \frac{4}{a^3} = \frac{4}{(0{,}361\times10^{-9}\ \text{m})^3} = 8{,}50\times10^{28}\ \text{m}^{-3}.
$$

**(b)** El vector de onda de Fermi es

$$
k_F = (3\pi^2n)^{1/3} = 1{,}36\times10^{10}\ \text{m}^{-1}.
$$

Con él,

$$
E_F = \frac{\hbar^2k_F^2}{2m} = 1{,}13\times10^{-18}\ \text{J} = 7{,}05\ \text{eV}, \qquad v_F = \frac{\hbar k_F}{m} = 1{,}57\times10^6\ \text{m/s}.
$$

La fórmula del [problema 2](#problema-2) da lo mismo: $7{,}86\,(0{,}850)^{2/3} =
7{,}05\ \text{eV}$. La velocidad es un $0{,}5\,\%$ de la de la luz, así que
basta la mecánica no relativista.

{{< /details >}}

## Problema 5

**Teorema de Bloch y densidad de probabilidad.** De acuerdo al teorema de Bloch,
la función de onda de un electrón en un potencial periódico $V(x) = V(x+a)$
tiene la forma $\psi_k(x) = e^{ikx}u_k(x)$, donde $u_k(x) = u_k(x+a)$. Demuestre
que la densidad de probabilidad de encontrar al electrón es exactamente
periódica con la periodicidad de la red, es decir,
$|\psi_k(x+a)|^2 = |\psi_k(x)|^2$.

{{< details "Solución" >}}

Se evalúa la función en $x+a$ y se usa que $u_k$ es periódica:

$$
\psi_k(x+a) = e^{ik(x+a)}u_k(x+a) = e^{ika}\,e^{ikx}u_k(x) = e^{ika}\,\psi_k(x).
$$

En un cristal infinito, o con condiciones de contorno periódicas, $k$ es real.
Entonces $|e^{ika}| = 1$ y

$$
|\psi_k(x+a)|^2 = |e^{ika}|^2\,|\psi_k(x)|^2 = |\psi_k(x)|^2.
$$

La función de onda cambia de fase de una celda a otra, pero la probabilidad es
la misma en todas: el electrón está repartido por todo el cristal. Además,
$|\psi_k(x)|^2 = |u_k(x)|^2$, así que la densidad depende solo de la parte
periódica.

{{< /details >}}

## Problema 6

**Esquema extendido y reducido.** Para un electrón libre unidimensional, la
relación de dispersión es $E = \hbar^2k^2/2m$. Dibuje el esquema de zonas
extendido, reducido y periódico de $E(k)$ mostrando al menos las tres primeras
zonas de Brillouin. Identifique claramente los puntos donde se esperarían los
_gaps_ de energía si se aplicara un pequeño potencial periódico perturbativo.

{{< details "Solución" >}}

Sea $a$ el periodo y $E_1 = \frac{\hbar^2}{2m}\left(\frac{\pi}{a}\right)^2$ la
energía en el borde de la primera zona. La zona $n$ está entre
$(n-1)\frac{\pi}{a}$ y $n\frac{\pi}{a}$, a los dos lados del origen.

{{< svg src="zonas.typ" alt="Tres gráficas de E entre E1 contra k. Extendido: una parábola de menos 3 pi sobre a a 3 pi sobre a, con puntos en más y menos pi sobre a, a energía 1, y en más y menos 2 pi sobre a, a energía 4. Reducido: las tres bandas entre menos pi sobre a y pi sobre a, que se tocan en los bordes a energía 1 y en el centro a energía 4. Periódico: esas bandas repetidas en todas las zonas." >}}

- **Extendido.** Cada zona muestra su propia banda, y la curva es una sola
  parábola.
- **Reducido.** Los tramos se trasladan a la primera zona con un vector
  recíproco: $E_n(k) = \frac{\hbar^2}{2m}(k+G)^2$, con $G = 0,
  \pm\frac{2\pi}{a}, \ldots$
- **Periódico.** El esquema reducido se repite en todas las zonas, porque $k$ y
  $k+G$ describen el mismo estado.

**Dónde pueden abrirse los _gaps_.** Dos ondas que difieren en un vector
recíproco $G\ne 0$ tienen la misma energía si $k^2 = (k-G)^2$, o sea $k = G/2 =
\pm n\pi/a$. En esos cruces se abre una brecha de primer orden solo si $V_G\ne
0$, como se demuestra en el [problema 7](#problema-7).

| Bandas | Esquema extendido |   Esquema reducido   | Energía |
| :----: | :---------------: | :------------------: | :-----: |
| 1 y 2  |  $k = \pm\pi/a$   | bordes, $k=\pm\pi/a$ |  $E_1$  |
| 2 y 3  |  $k = \pm2\pi/a$  |   centro, $k = 0$    | $4E_1$  |
| 3 y 4  |  $k = \pm3\pi/a$  | bordes, $k=\pm\pi/a$ | $9E_1$  |

{{< /details >}}

## Problema 7

**Determinante secular y _gap_ de energía.** Utilizando la ecuación central para
un electrón casi libre en la frontera de la zona de Brillouin ($k = G/2$),
escriba y resuelva el determinante secular ($2\times2$) asumiendo que solo los
coeficientes $C_{G/2}$ y $C_{-G/2}$ son dominantes. Demuestre que la magnitud
del _gap_ de energía es $E_g = 2|V_G|$, donde $V_G$ es el coeficiente de Fourier
del potencial periódico.

{{< details "Solución" >}}

Se escribe $V(x) = \sum_GV_Ge^{iGx}$ y $\psi(x) = \sum_kC_ke^{ikx}$. La ecuación
de Schrödinger se convierte en la ecuación central:

$$
(\lambda_k-E)\,C_k+\sum_{G'}V_{G'}\,C_{k-G'} = 0, \qquad \lambda_k = \frac{\hbar^2k^2}{2m}.
$$

Se toma $V_0 = 0$, que solo fija el origen de la energía. Como $V(x)$ es real,
$V_{-G} = V_G^{\ast}$.

En $k = G/2$ los estados $G/2$ y $-G/2$ tienen la misma energía cinética,
$\lambda = \frac{\hbar^2}{2m}\left(\frac{G}{2}\right)^2$. Si solo cuentan sus
coeficientes, quedan dos ecuaciones:

$$
\begin{aligned}
(\lambda-E)\,C_{G/2}+V_G\,C_{-G/2} &= 0,\\
V_G^{\ast}\,C_{G/2}+(\lambda-E)\,C_{-G/2} &= 0.
\end{aligned}
$$

Tienen solución distinta de cero si el determinante es nulo:

$$
\begin{vmatrix}\lambda-E&V_G\\V_G^{\ast}&\lambda-E\end{vmatrix} = (\lambda-E)^2-|V_G|^2 = 0 \quad\Rightarrow\quad E_{\pm} = \lambda\pm|V_G|.
$$

El _gap_ es la diferencia entre las dos soluciones:

$$
E_g = E_+-E_- = 2|V_G|.
$$

**Interpretación.** Si $V_G$ es real y no nulo, las ecuaciones dan $C_{G/2} =
\pm C_{-G/2}$. Los estados son ondas estacionarias, $\cos(Gx/2)$ y
$\operatorname{sen}(Gx/2)$, que acumulan la carga en lugares distintos de la
celda. Por eso el potencial les da energías diferentes.

{{< /details >}}

## Problema 8

**Cadena dimerizada y velocidad de grupo.** Para un modelo unidimensional de
electrones bajo un esquema de enlace fuerte con distancias diferentes alternadas
entre los átomos vecinos (una red con dos átomos por base):

- (a) Identifique y especifique los límites de la primera zona de Brillouin.
- (b) Grafique cualitativamente la estructura de bandas (la relación $E(k)$)
  mostrando la apertura del _gap_ en el borde de la zona.
- (c) Muestre que la velocidad de grupo de un electrón, $v_g =
  (1/\hbar)(\partial E_{\pm}(k)/\partial k)$, es cero exactamente en la frontera
  de la primera zona de Brillouin.

{{< details "Solución" >}}

Sea $a$ la distancia media entre átomos. Las dos distancias se alternan, y la
celda tiene dos átomos, A y B, y mide $2a$. Sean $\beta_1$ el _hopping_ dentro
de la celda y $\beta_2$ el que une celdas vecinas.

**Relación de dispersión.** Con la energía de cada átomo como origen, las
amplitudes $c_A$ y $c_B$ de un estado de Bloch cumplen

$$
E\,c_A = \left(\beta_1+\beta_2e^{-2ika}\right)c_B, \qquad E\,c_B = \left(\beta_1+\beta_2e^{2ika}\right)c_A.
$$

Para que exista una solución con amplitudes no ambas nulas, el determinante del
sistema debe anularse. Así se obtiene

$$
E_{\pm}(k) = \pm\left[\beta_1^2+\beta_2^2+2\beta_1\beta_2\cos(2ka)\right]^{1/2} = \pm\left[(\beta_1-\beta_2)^2+4\beta_1\beta_2\cos^2(ka)\right]^{1/2}.
$$

**(a)** El periodo de la red es $2a$, así que la primera zona de Brillouin va de
$-\frac{\pi}{2a}$ a $\frac{\pi}{2a}$, la mitad que en la cadena sin dimerizar.

**(b) y (c)** Es la relación del
[problema 8 de la práctica dirigida 5 de 2022-II](../practica-dirigida-5-landauro-2022-ii/#problema-8),
donde están la gráfica de las bandas y el cálculo de $v_g$. En la frontera, si
$\beta_1\ne\beta_2$, queda un _gap_ $2|\beta_1-\beta_2|$ y la velocidad de grupo
es cero.

¿Qué cambia si se elimina la dimerización? Con $\beta_1=\beta_2=\beta\ne 0$ las
bandas se tocan. Cerca de $k=\pi/(2a)$, escribe $k=\pi/(2a)+q$. Entonces
$E_\pm=\pm 2|\beta\operatorname{sen}(qa)|\approx\pm 2|\beta|a|q|$. Las
pendientes laterales de cada banda tienen signos opuestos. En el cruce no se
puede dividir por $E_\pm$ para obtener la velocidad.

{{< /details >}}

## Problema 9

**Densidad de estados de una banda unidimensional.** Calcule matemáticamente la
densidad de estados electrónicos, $g(E)$, para la banda de energía
unidimensional de enlaces fuertes (_tight-binding_) dada por:

$$
E_k = E_0-2t\cos(ka)
$$

donde $t$ es la integral de transferencia (_hopping_) y $a$ es la constante de
red.

Sugerencia: recuerde que $g(E)\,dE = 2\cdot(L/2\pi)\,dk$, donde el factor 2
incluye la degeneración por espín.

**Nota:** la sugerencia cuenta un solo signo de $k$. Como $k$ y $-k$ tienen la
misma energía, hace falta otro factor 2, que la solución incluye.

Este problema se repite de la
[práctica dirigida 5 de 2022-II](../practica-dirigida-5-landauro-2022-ii/#problema-9),
donde está resuelto por unidad de longitud.

## Problema 10

**Energía cinética en la frontera de la zona (red 2D).** Un metal bidimensional
cristaliza en una red cuadrada. Asumiendo que el modelo del electrón libre es
aplicable, muestre que la energía cinética de un electrón en la esquina
(vértice) de la frontera de la primera zona de Brillouin es exactamente dos
veces mayor que la de un electrón en el centro de una zona fronteriza (borde
plano).

Este problema se repite de la
[práctica dirigida 5 de 2022-II](../practica-dirigida-5-landauro-2022-ii/#problema-10),
donde está resuelto.

## Problema 11

**Intervalos de energía: electrón libre en el aluminio.** Determine el intervalo
de energía (en eV) entre la banda más baja y la siguiente banda más baja en el
centro de la primera zona de Brillouin (punto $\Gamma$, $k = 0$) para el
aluminio. El aluminio cristaliza en una estructura FCC con una constante de red
de $a = 0{,}405\ \text{nm}$. Asuma la validez del modelo del electrón libre en
el esquema de zonas reducido.

Este problema se repite de la
[práctica dirigida 5 de 2022-II](../practica-dirigida-5-landauro-2022-ii/#problema-11),
donde está resuelto.

## Problema 12

**Análisis de _gaps_ en el punto $M$ (red cuadrada 2D).** Considere electrones
en una red cuadrada bidimensional. El potencial periódico está dado por la
función:

$$
U(x,y) = 4U\cos\left(\frac{2\pi x}{a}\right)\cos\left(\frac{2\pi y}{a}\right)
$$

donde $a$ es la constante de red. Encuentre (en forma analítica aproximada) la
amplitud del _gap_ de energía (energía prohibida) exactamente en el punto $M$ de
la primera zona de Brillouin, definido por $\vec{k}_M =
(\pi/a)(\hat{e}_x+\hat{e}_y)$.

Este problema se repite de la
[práctica dirigida 5 de 2022-II](../practica-dirigida-5-landauro-2022-ii/#problema-12),
donde está resuelto.
