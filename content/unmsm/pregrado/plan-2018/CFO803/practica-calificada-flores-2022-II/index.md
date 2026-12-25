---
title: "Física Nuclear I: práctica calificada 2022-II (Flores)"
layout: "exam"
exam: "Práctica calificada (Flores)"
semester: "2022-II"
author: "walter-flores-vega"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Un haz de partículas alfa de 5 MeV de energía atraviesa una lámina de oro. Se
observa que una partícula de cada $5\times10^6$ sufre una dispersión tal que
incide dentro de una superficie de $0{,}5\ \text{cm}^2$, situada a 10 cm de la
lámina de oro y en una dirección que forma un ángulo de $60^\circ$ con el haz
incidente. ¿Cuál es el espesor de la lámina?

{{< details "Solución" >}}

La fracción de partículas que llega a la superficie es

$$
f = n\,t\,\frac{d\sigma}{d\Omega}\,\Delta\Omega,
$$

donde $n$ es el número de núcleos por unidad de volumen, $t$ el espesor y
$\Delta\Omega$ el ángulo sólido de la superficie vista desde la lámina.
Suponemos que la superficie está perpendicular a la dirección de dispersión:

$$
\Delta\Omega = \frac{0{,}5}{10^2} = 5\times10^{-3}\ \text{sr}.
$$

La sección eficaz de Rutherford, con $z = 2$, $Z = 79$, $E = 5\ \text{MeV}$ y
$ke^2 = 1{,}44\ \text{MeV·fm}$, es

$$
\frac{d\sigma}{d\Omega} = \left(\frac{zZke^2}{4E}\right)^2\frac{1}{\operatorname{sen}^4(\theta/2)} = \frac{(11{,}38\ \text{fm})^2}{\operatorname{sen}^4 30^\circ} = 2070\ \text{fm}^2 = 2{,}07\times10^{-23}\ \text{cm}^2.
$$

Para el oro, con densidad $19{,}3\ \text{g/cm}^3$ y masa molar
$197\ \text{g/mol}$,

$$
n = \frac{(19{,}3)(6{,}022\times10^{23})}{197} = 5{,}90\times10^{22}\ \text{cm}^{-3}.
$$

El espesor es

$$
t = \frac{f}{n\,\Delta\Omega\,(d\sigma/d\Omega)} = \frac{2\times10^{-7}}{(5{,}90\times10^{22})(5\times10^{-3})(2{,}07\times10^{-23})} = 3{,}3\times10^{-5}\ \text{cm}.
$$

La lámina mide unos $0{,}33\ \text{μm}$.

{{< /details >}}

## Problema 2

Un haz de partículas alfa incide sobre un blanco de plomo. Cierta partícula alfa
choca de frente con un núcleo de plomo y se detiene a
$6{,}5\times10^{-14}\ \text{m}$ del centro del núcleo. Suponga que el núcleo de
plomo tiene 82 protones y permanece en reposo. La masa de la partícula alfa es
$6{,}64\times10^{-27}\ \text{kg}$.

- a) Calcule la energía potencial electrostática en el instante en que se
  detiene la partícula alfa. Exprese su respuesta en joules y en MeV.
- b) ¿Qué energía cinética inicial tenía la partícula alfa?
- c) ¿Cuál es la velocidad inicial de la partícula alfa?

{{< details "Solución" >}}

**a)** La partícula alfa tiene carga $2e$ y el núcleo, $82e$. A la distancia
$r = 65\ \text{fm}$,

$$
U = \frac{k(2e)(82e)}{r} = \frac{(164)(1{,}44\ \text{MeV·fm})}{65\ \text{fm}} = 3{,}63\ \text{MeV} = 5{,}82\times10^{-13}\ \text{J}.
$$

**b)** Lejos del núcleo la energía potencial es cero y, en el punto de retorno,
la energía cinética es cero. Como el núcleo no se mueve, la energía de la
partícula se conserva:

$$
K_0 = U = 3{,}63\ \text{MeV} = 5{,}82\times10^{-13}\ \text{J}.
$$

**c)** Esta energía es mucho menor que la energía en reposo de la partícula
alfa, de unos 3727 MeV, así que basta la expresión clásica:

$$
v_0 = \sqrt{\frac{2K_0}{m}} = \sqrt{\frac{2(5{,}82\times10^{-13})}{6{,}64\times10^{-27}}} = 1{,}32\times10^{7}\ \text{m/s}.
$$

{{< /details >}}

## Problema 3

Calcule el coeficiente de atenuación de masa del $\text{Fe}_2\text{O}_3$.

{{< details "Solución" >}}

**Nota:** el enunciado no da la energía de los fotones, y el coeficiente depende
de ella. Mostramos el cálculo general y lo evaluamos para 1 MeV.

El coeficiente de un compuesto es el promedio de los coeficientes de sus
elementos, ponderado con la fracción en masa $w_i$ de cada uno:

$$
\frac{\mu}{\rho} = \sum_i w_i\left(\frac{\mu}{\rho}\right)_i.
$$

Con las masas atómicas $55{,}85$ para el hierro y $16{,}00$ para el oxígeno,

$$
w_{\text{Fe}} = \frac{2(55{,}85)}{2(55{,}85) + 3(16{,}00)} = 0{,}699, \qquad w_{\text{O}} = 1 - w_{\text{Fe}} = 0{,}301.
$$

Entonces, a cualquier energía,

$$
\left(\frac{\mu}{\rho}\right)_{\text{Fe}_2\text{O}_3} = 0{,}699\left(\frac{\mu}{\rho}\right)_{\text{Fe}} + 0{,}301\left(\frac{\mu}{\rho}\right)_{\text{O}}.
$$

Para fotones de 1 MeV, las tablas dan $0{,}0600\ \text{cm}^2/\text{g}$ para el
hierro y $0{,}0637\ \text{cm}^2/\text{g}$ para el oxígeno:

$$
\left(\frac{\mu}{\rho}\right)_{\text{Fe}_2\text{O}_3} = (0{,}699)(0{,}0600) + (0{,}301)(0{,}0637) = 0{,}061\ \text{cm}^2/\text{g}.
$$

{{< /details >}}

## Problema 4

Un neutrón tiene 1,5 MeV de energía. ¿Cuántas colisiones debe tener para reducir
su energía en un 80 % cuando se encuentra en un moderador de carbono?

{{< details "Solución" >}}

La energía final es el 20 % de la inicial, es decir, 0,3 MeV. En cada choque
elástico, el logaritmo de la energía baja en promedio

$$
\xi = 1 + \frac{\alpha\ln\alpha}{1-\alpha}, \qquad \alpha = \left(\frac{A-1}{A+1}\right)^2.
$$

Para el carbono, $A = 12$:

$$
\alpha = \left(\frac{11}{13}\right)^2 = 0{,}716, \qquad \xi = 1 + \frac{0{,}716\ln 0{,}716}{0{,}284} = 0{,}158.
$$

El número medio de colisiones es

$$
N = \frac{1}{\xi}\ln\frac{E_0}{E} = \frac{\ln 5}{0{,}158} = 10{,}2.
$$

El neutrón necesita unas 10 colisiones. El resultado depende solo del cociente
de energías, no de los 1,5 MeV.

{{< /details >}}

## Problema 5

Rayos X de 0,24 nm son dispersados y se observa el rayo dispersado a $60^\circ$
del rayo incidente. Encuentre:

- a) la longitud de onda de los fotones dispersados;
- b) la energía de los fotones y de los electrones dispersados.

{{< details "Solución" >}}

**a)** Por el efecto Compton, con $h/(m_ec) = 0{,}002426\ \text{nm}$,

$$
\lambda' = \lambda + \frac{h}{m_ec}(1-\cos 60^\circ) = 0{,}24 + 0{,}00121 = 0{,}2412\ \text{nm}.
$$

**b)** Con $hc = 1{,}2398\ \text{keV·nm}$, las energías de los fotones incidente
y dispersado son

$$
E = \frac{1{,}2398}{0{,}24} = 5{,}166\ \text{keV}, \qquad E' = \frac{1{,}2398}{0{,}24121} = 5{,}140\ \text{keV}.
$$

El electrón, que estaba casi en reposo, recibe la diferencia:

$$
K_e = E - E' = 0{,}026\ \text{keV} = 26\ \text{eV}.
$$

{{< /details >}}
