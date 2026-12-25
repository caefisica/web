---
title: "Física Nuclear I: práctica calificada 1, 2019-II (Bravo)"
layout: "exam"
exam: "Práctica calificada 1 (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
date: 2026-12-22
draft: false
math: true
---

La práctica dura una hora.

## Problema 1

Considere el nucleído $^{54}\text{Ca}$, que fue sintetizado en un laboratorio
japonés hace unos 5 años.

- a) Calcule el número total de quarks que contiene su núcleo.
- b) Calcule el isoespín de este nucleído.

{{< details "Solución" >}}

**a)** El $^{54}\text{Ca}$ tiene 20 protones ($uud$) y 34 neutrones ($udd$).
Cada nucleón tiene tres quarks de valencia:

$$
3(54) = 162\ \text{quarks}.
$$

Son $2(20) + 34 = 74$ quarks $u$ y $20 + 2(34) = 88$ quarks $d$.

**b)** La tercera componente del isoespín es

$$
T_3 = \frac{Z - N}{2} = \frac{20 - 34}{2} = -7.
$$

En el estado fundamental el isoespín toma el menor valor compatible con esta
componente, $T = |T_3| = 7$. Si se usa la convención opuesta, con el neutrón en
$+1/2$, cambia el signo de $T_3$, pero no $T$.

{{< /details >}}

## Problema 2

Calcule un estimado de la energía cinética de los quarks que contienen los
nucleones, considerando que se mueven en un pozo potencial rectangular de
paredes infinitas.

{{< details "Solución" >}}

**Momento.** En un pozo infinito de ancho $L$, el estado de menor energía tiene
media longitud de onda dentro del pozo, $\lambda = 2L$:

$$
p = \frac{h}{\lambda} = \frac{\pi\hbar}{L}.
$$

Tomamos $L$ igual al diámetro del nucleón, unos $1{,}7\ \text{fm}$:

$$
pc = \frac{\pi(197{,}3\ \text{MeV·fm})}{1{,}7\ \text{fm}} \approx 365\ \text{MeV}.
$$

**Energía cinética.** Los quarks $u$ y $d$ tienen masas de pocos MeV, mucho
menores que $pc$. Por eso su movimiento es ultrarrelativista y no vale
$p^2/(2m)$:

$$
K \approx pc \approx 365\ \text{MeV por quark}.
$$

Los tres quarks de un nucleón pueden ocupar este mismo nivel, porque tienen
colores distintos. Suman $3(365) \approx 1100\ \text{MeV}$, del orden de la
energía en reposo del nucleón, $939\ \text{MeV}$.

El cálculo es para una dimensión y solo da el orden de magnitud. Aun así,
muestra que casi toda la masa del nucleón viene de la energía de los quarks y
los gluones, y no de la masa de los quarks.

{{< /details >}}

## Problema 3

Considere el acoplamiento de tres operadores de momento angular orbital $l = 1$.

- a) Describa el método para llevar a cabo la deducción de las funciones de onda
  de momento angular.
- b) De manera detallada deduzca todas las funciones de onda con $M_L = 0$.

{{< details "Solución" >}}

**a) Método.** Se acoplan primero dos momentos y el resultado se acopla con el
tercero:

$$
\vec L_{12} = \vec l_1 + \vec l_2, \qquad \vec L = \vec L_{12} + \vec l_3.
$$

- Con $l_1 = l_2 = 1$ se obtiene $L_{12} = 2, 1, 0$.
- Al sumar $l_3 = 1$: $L_{12} = 2$ da $L = 3, 2, 1$; $L_{12} = 1$ da $L = 2, 1,
  0$; $L_{12} = 0$ da $L = 1$.
- En cada paso se parte del estado de mayor proyección, que es un solo producto.
  El operador $L_- = l_{1-} + l_{2-}$ baja la proyección, y los estados con $L$
  menor se hallan por ortogonalidad. Los coeficientes que resultan son los de
  Clebsch-Gordan.

Hay $3^3 = 27$ estados: $7 + 5 + 3 + 5 + 3 + 1 + 3 = 27$. Cada valor de $L$
aporta un estado con $M_L = 0$, así que hay siete.

**b) Primer paso.** Escribimos $|m_1\,m_2\rangle$ y $\bar 1$ en lugar de $-1$.
Los estados de dos partículas $|L_{12}, M_{12}\rangle$ que hacen falta son

$$
|2,\pm1\rangle: \quad \frac{|1\,0\rangle + |0\,1\rangle}{\sqrt2}, \qquad \frac{|0\,\bar 1\rangle + |\bar 1\,0\rangle}{\sqrt2},
$$

$$
|2,0\rangle = \frac{|1\,\bar 1\rangle + 2|0\,0\rangle + |\bar 1\,1\rangle}{\sqrt6},
$$

$$
|1,\pm1\rangle: \quad \frac{|1\,0\rangle - |0\,1\rangle}{\sqrt2}, \qquad \frac{|0\,\bar 1\rangle - |\bar 1\,0\rangle}{\sqrt2},
$$

$$
|1,0\rangle = \frac{|1\,\bar 1\rangle - |\bar 1\,1\rangle}{\sqrt2}, \qquad |0,0\rangle = \frac{|1\,\bar 1\rangle - |0\,0\rangle + |\bar 1\,1\rangle}{\sqrt3}.
$$

**Segundo paso.** Para $M_L = 0$ se combinan $M_{12} = 1, 0, -1$ con $m_3 = -1,
0, 1$. Los coeficientes son:

| $L_{12}$ | $L$ | $M_{12} = 1$  | $M_{12} = 0$  | $M_{12} = -1$ |
| -------- | --- | ------------- | ------------- | ------------- |
| 2        | 3   | $\sqrt{1/5}$  | $\sqrt{3/5}$  | $\sqrt{1/5}$  |
| 2        | 2   | $\sqrt{1/2}$  | $0$           | $-\sqrt{1/2}$ |
| 2        | 1   | $\sqrt{3/10}$ | $-\sqrt{2/5}$ | $\sqrt{3/10}$ |
| 1        | 2   | $\sqrt{1/6}$  | $\sqrt{2/3}$  | $\sqrt{1/6}$  |
| 1        | 1   | $\sqrt{1/2}$  | $0$           | $-\sqrt{1/2}$ |
| 1        | 0   | $\sqrt{1/3}$  | $-\sqrt{1/3}$ | $\sqrt{1/3}$  |
| 0        | 1   |               | $1$           |               |

**Resultado.** En términos de $|m_1\,m_2\,m_3\rangle$, las siete funciones con
$M_L = 0$ son las siguientes.

Para $L_{12} = 2$, con $L = 3$, $2$ y $1$:

$$
\frac{1}{\sqrt{10}}\left(|1\,0\,\bar 1\rangle + |0\,1\,\bar 1\rangle + |1\,\bar 1\,0\rangle + |\bar 1\,1\,0\rangle + |0\,\bar 1\,1\rangle + |\bar 1\,0\,1\rangle + 2|0\,0\,0\rangle\right),
$$

$$
\frac12\left(|1\,0\,\bar 1\rangle + |0\,1\,\bar 1\rangle - |0\,\bar 1\,1\rangle - |\bar 1\,0\,1\rangle\right),
$$

$$
\frac{1}{2\sqrt{15}}\left(3|1\,0\,\bar 1\rangle + 3|0\,1\,\bar 1\rangle - 2|1\,\bar 1\,0\rangle - 2|\bar 1\,1\,0\rangle + 3|0\,\bar 1\,1\rangle + 3|\bar 1\,0\,1\rangle - 4|0\,0\,0\rangle\right).
$$

Para $L_{12} = 1$, con $L = 2$, $1$ y $0$:

$$
\frac{1}{2\sqrt3}\left(|1\,0\,\bar 1\rangle - |0\,1\,\bar 1\rangle + 2|1\,\bar 1\,0\rangle - 2|\bar 1\,1\,0\rangle + |0\,\bar 1\,1\rangle - |\bar 1\,0\,1\rangle\right),
$$

$$
\frac12\left(|1\,0\,\bar 1\rangle - |0\,1\,\bar 1\rangle - |0\,\bar 1\,1\rangle + |\bar 1\,0\,1\rangle\right),
$$

$$
\frac{1}{\sqrt6}\left(|1\,0\,\bar 1\rangle - |0\,1\,\bar 1\rangle - |1\,\bar 1\,0\rangle + |\bar 1\,1\,0\rangle + |0\,\bar 1\,1\rangle - |\bar 1\,0\,1\rangle\right).
$$

Para $L_{12} = 0$, con $L = 1$:

$$
\frac{1}{\sqrt3}\left(|1\,\bar 1\,0\rangle - |0\,0\,0\rangle + |\bar 1\,1\,0\rangle\right).
$$

La función con $L = 3$ no cambia al intercambiar dos partículas, y la de $L = 0$
cambia de signo.

{{< /details >}}

## Problema 4

Un haz de protones de $m_pc^2$ de energía cinética interactúa con átomos de
$^2\text{H}$ que se mueven en sentido contrario con una rapidez $c/2$, respecto
al sistema de laboratorio.

- a) Determine la velocidad relativa de los protones relativo a los átomos de
  $^2\text{H}$.
- b) Determine la velocidad del centro de masa de este sistema de dos
  partículas.
- c) Calcule la energía total de las partículas en el sistema de laboratorio y
  centro de masa.

{{< details "Solución" >}}

**a)** La energía total del protón es $2m_pc^2$, así que $\gamma_p = 2$ y
$\beta_p = \sqrt{1 - 1/4} = 0{,}866$. El deuterio se mueve con $\beta_d =
-0{,}5$. La velocidad del protón vista desde el deuterio es

$$
\beta_{\text{rel}} = \frac{\beta_p - \beta_d}{1 - \beta_p\beta_d} = \frac{0{,}866 + 0{,}5}{1 + (0{,}866)(0{,}5)} = 0{,}953,
$$

es decir, $0{,}953c$.

**b)** Con $m_pc^2 = 938{,}3\ \text{MeV}$ y $m_dc^2 = 1875{,}6\ \text{MeV}$, las
energías y los momentos en el laboratorio son

$$
E_p = 2(938{,}3) = 1876{,}5\ \text{MeV}, \qquad p_pc = \beta_pE_p = 1625{,}1\ \text{MeV},
$$

$$
E_d = \frac{1875{,}6}{\sqrt{1 - 0{,}25}} = 2165{,}8\ \text{MeV}, \qquad p_dc = -0{,}5E_d = -1082{,}9\ \text{MeV}.
$$

La velocidad del centro de masa es

$$
\beta_{\text{cm}} = \frac{(p_p + p_d)c}{E_p + E_d} = \frac{542{,}2}{4042{,}3} = 0{,}134.
$$

Se mueve con $0{,}134c$ en el sentido de los protones.

**c)** En el laboratorio, la energía total es $E = E_p + E_d =
4042\ \text{MeV}$. En el sistema del centro de masa el momento total es cero, y
del invariante $E^2 - (pc)^2$ se obtiene

$$
E_{\text{cm}} = \sqrt{(4042{,}3)^2 - (542{,}2)^2} = 4006\ \text{MeV}.
$$

De esta energía, $2814\ \text{MeV}$ son la energía en reposo y
$1192\ \text{MeV}$, la energía cinética disponible.

{{< /details >}}

## Problema 5

- a) Deduzca el valor de la unidad de masa de los químicos en unidades de masa
  de los físicos.
- b) Calcule la energía en eV que se libera en la combustión de una molécula de
  TNT, $\text{C}_6\text{H}_2(\text{NO}_2)_3\text{CH}_3$.

{{< details "Solución" >}}

**a)** Antes de 1961 había dos escalas basadas en el oxígeno:

- la de los físicos asignaba 16 unidades al isótopo $^{16}\text{O}$;
- la de los químicos asignaba 16 unidades a la masa media del oxígeno natural,
  que incluye $^{17}\text{O}$ y $^{18}\text{O}$.

La unidad de los químicos es, entonces, un poco mayor. Con las abundancias
99,757 %, 0,038 % y 0,205 %, la masa media del oxígeno natural es

$$
0{,}99757(15{,}9949) + 0{,}00038(16{,}9991) + 0{,}00205(17{,}9992) = 15{,}9994.
$$

Si se divide entre la masa del $^{16}\text{O}$, resulta

$$
\frac{15{,}9994}{15{,}9949} = 1{,}00028.
$$

Por lo tanto, 1 unidad química equivale a $1{,}00028$ unidades físicas. El valor
aceptado en su época fue $1{,}000275$.

**b)** La combustión completa es

$$
\text{C}_7\text{H}_5\text{N}_3\text{O}_6 + \frac{21}{4}\,\text{O}_2 \rightarrow 7\,\text{CO}_2 + \frac52\,\text{H}_2\text{O} + \frac32\,\text{N}_2.
$$

Con las entalpías de formación $-393{,}5$ para el $\text{CO}_2$, $-285{,}8$ para
el agua líquida y $-63$ para el TNT, en kJ/mol, se liberan

$$
7(393{,}5) + 2{,}5(285{,}8) - 63 = 3406\ \text{kJ/mol}.
$$

Como $1\ \text{eV}$ por molécula equivale a $96{,}5\ \text{kJ/mol}$, son unos
$35\ \text{eV}$ por molécula.

**Si se trata de la explosión.** El TNT detona sin tomar oxígeno del aire y
libera mucho menos, unos $4{,}18\times10^6\ \text{J/kg}$. Con una masa molar de
$227{,}1\ \text{g/mol}$, son $949\ \text{kJ/mol}$:

$$
\frac{949}{96{,}5} \approx 9{,}8\ \text{eV por molécula}.
$$

En ambos casos es una energía de pocos eV por enlace, un millón de veces menor
que la de una reacción nuclear.

**Nota:** en la hoja, la segunda parte lleva la letra c).

{{< /details >}}
