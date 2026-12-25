---
title: "Física Nuclear I: práctica calificada 3, 2017-II (Bravo)"
layout: "exam"
exam: "Práctica calificada 3 (Bravo)"
semester: "2017-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/1Nm0tUsrB8VI5HcGqkqcOlKZliPmIRKWz/view"
date: 2026-12-22
draft: false
math: true
---

La práctica dura 90 minutos.

## Problema 1

Determine el alcance de tritones de 100 MeV de energía cinética en aire,
teniendo como referencia las gráficas proporcionadas.

{{< details "Solución" >}}

**Relación con los protones.** La copia no incluye las gráficas. Las de alcance
suelen darse para protones, y para otra partícula de masa $M$ y carga $Z$ se usa

$$
R(E) = \frac{M}{Z^2}\,R_p\left(\frac{E}{M}\right),
$$

con $M$ en masas del protón. El tritón tiene $M \approx 3$ y $Z = 1$. Se frena
como un protón con la misma rapidez, de $100/3 = 33{,}3\ \text{MeV}$, pero llega
tres veces más lejos.

**Alcance del protón.** Al integrar la fórmula de Bethe para el aire, con un
potencial medio de excitación de $85{,}7\ \text{eV}$, se obtiene
$R_p(33{,}3\ \text{MeV}) = 1{,}21\ \text{g/cm}^2$. Con la densidad del aire a
$20\ \text{°C}$, $1{,}205\times10^{-3}\ \text{g/cm}^3$, son unos 10 m.

**Alcance del tritón.**

$$
R_t = 3(10\ \text{m}) \approx 30\ \text{m}.
$$

{{< /details >}}

## Problema 2

Considere un arreglo sándwich de dos placas, una de plomo de 20 cm de grosor y
una de cobre, sobre el cual incide de manera perpendicular un haz de protones de
un GeV de energía cinética.

- a) Determine el grosor de la placa de cobre de manera que la energía de estos
  protones después de atravesar las placas sea de 0,5 GeV.
- b) Determine el grosor mínimo de la placa de cobre de manera que los protones
  sean completamente frenados.

{{< details "Solución" >}}

Suponemos que el haz atraviesa primero el plomo. La copia no incluye las curvas
de alcance, así que usamos los alcances que resultan de integrar la fórmula de
Bethe, en $\text{g/cm}^2$:

| Energía            | Plomo | Cobre |
| ------------------ | ----- | ----- |
| $1000\ \text{MeV}$ | $616$ | $470$ |
| $720\ \text{MeV}$  | $389$ | $295$ |
| $500\ \text{MeV}$  | $227$ | $171$ |

**Energía al salir del plomo.** La placa tiene $20(11{,}35) =
227\ \text{g/cm}^2$. El alcance que le queda al protón es $616 - 227 =
389\ \text{g/cm}^2$ de plomo, que corresponde a unos $720\ \text{MeV}$.

**a)** En el cobre, la energía debe bajar de 720 a 500 MeV. El espesor es la
diferencia de alcances, con $\rho = 8{,}96\ \text{g/cm}^3$:

$$
x = \frac{295 - 171}{8{,}96} \approx 14\ \text{cm}.
$$

**b)** Para frenarlos por completo, el espesor debe ser igual al alcance de los
protones de 720 MeV:

$$
x = \frac{295}{8{,}96} \approx 33\ \text{cm}.
$$

Este cálculo solo cuenta la pérdida de energía por ionización. En placas tan
gruesas, muchos protones chocan además con los núcleos y salen del haz antes.

{{< /details >}}

## Problema 3

Teniendo en cuenta el modelo de capas y la regla de Schmidt calcule el momento
magnético de los nucleídos $^{69}\text{Ga}$ e $^{89}\text{Y}$. Compare sus
resultados con los valores experimentales.

{{< details "Solución" >}}

En los dos núcleos el número de neutrones es par y el de protones, impar. El
momento magnético se debe al protón impar, con $g_\ell = 1$ y $g_s = 5{,}586$.

**Galio 69.** Tiene 31 protones. Los primeros 28 completan una capa y los otros
3 están en $2p_{3/2}$, así que $j = \ell + 1/2 = 3/2$:

$$
\mu = \left(\ell + \frac{g_s}{2}\right)\mu_N = (1 + 2{,}793)\,\mu_N = 3{,}79\,\mu_N.
$$

**Itrio 89.** Tiene 39 protones. Los primeros 38 llenan los niveles hasta
$1f_{5/2}$ y el último está en $2p_{1/2}$, así que $j = \ell - 1/2 = 1/2$:

$$
\mu = \frac{j}{j+1}\left(\ell + 1 - \frac{g_s}{2}\right)\mu_N = \frac13(2 - 2{,}793)\,\mu_N = -0{,}264\,\mu_N.
$$

**Comparación con la medida.**

| Núcleo           | $I^\pi$ | Schmidt           | Experimental      |
| ---------------- | ------- | ----------------- | ----------------- |
| $^{69}\text{Ga}$ | $3/2^-$ | $3{,}79\,\mu_N$   | $2{,}02\,\mu_N$   |
| $^{89}\text{Y}$  | $1/2^-$ | $-0{,}264\,\mu_N$ | $-0{,}137\,\mu_N$ |

La regla acierta el espín, la paridad y el signo, pero no el valor. Los momentos
medidos quedan entre las dos líneas de Schmidt, porque el nucleón impar altera
la coraza y su $g_s$ dentro del núcleo es menor que el del protón libre.

{{< /details >}}

## Problema 4

Calcule el grosor de una lámina de plomo que puede atenuar un haz de rayos X de
136 keV por un factor de 100. Exprese el resultado en mm.

{{< details "Solución" >}}

La intensidad cumple $I = I_0e^{-\mu x}$. Para que $I_0/I = 100$,

$$
x = \frac{\ln 100}{\mu} = \frac{4{,}605}{\mu}.
$$

Los coeficientes másicos del plomo son $5{,}55\ \text{cm}^2/\text{g}$ a 100 keV
y $2{,}01\ \text{cm}^2/\text{g}$ a 150 keV. Al interpolar en escala logarítmica
se obtiene $\mu/\rho \approx 2{,}57\ \text{cm}^2/\text{g}$ a 136 keV. Con
$\rho = 11{,}35\ \text{g/cm}^3$,

$$
\mu = (2{,}57)(11{,}35) = 29{,}2\ \text{cm}^{-1}, \qquad x = \frac{4{,}605}{29{,}2} = 0{,}158\ \text{cm} \approx 1{,}6\ \text{mm}.
$$

{{< /details >}}

## Problema 5

Calcule el desdoblamiento Zeeman nuclear en $^1\text{H}$ bajo la acción de un
campo magnético de 10 T. Describa el resultado con una gráfica y exprese el
resultado en joules y en eV.

{{< details "Solución" >}}

El protón tiene $I = 1/2$ y $g = 5{,}586$. En el campo, su nivel se separa en
dos, con $m = \pm 1/2$:

$$
E_m = -g\mu_NBm.
$$

La diferencia de energía es

$$
\Delta E = g\mu_NB = (5{,}586)(3{,}152\times10^{-8}\ \text{eV/T})(10\ \text{T}) = 1{,}76\times10^{-6}\ \text{eV} = 2{,}82\times10^{-25}\ \text{J}.
$$

{{< svg src="zeeman.typ" alt="Energía del protón en función del campo magnético. Sin campo hay un solo nivel. Con campo se separa en dos rectas: sube la de m igual a menos un medio y baja la de m igual a más un medio. A 10 teslas la separación es de 1,76 microelectronvoltios." >}}

El estado de menor energía es $m = +1/2$, con el momento magnético paralelo al
campo. Un fotón de frecuencia $\nu = \Delta E/h = 426\ \text{MHz}$ provoca la
transición entre los dos niveles. Es la base de la resonancia magnética nuclear.

{{< /details >}}

## Problema 6

Calcule la energía de enlace del último neutrón en $^{41}\text{Ca}$ y compare
este valor con la energía de enlace promedio/nucleón en $^{40}\text{Ca}$.

{{< details "Solución" >}}

Con las masas atómicas $M(^{40}\text{Ca}) = 39{,}962591\ \text{u}$,
$M(^{41}\text{Ca}) = 40{,}962278\ \text{u}$ y $m_n = 1{,}008665\ \text{u}$, la
energía de enlace del último neutrón es

$$
S_n = \left[39{,}962591 + 1{,}008665 - 40{,}962278\right](931{,}494\ \text{MeV}) = 8{,}36\ \text{MeV}.
$$

La energía de enlace del $^{40}\text{Ca}$ es

$$
B = \left[20(1{,}007825) + 20(1{,}008665) - 39{,}962591\right](931{,}494\ \text{MeV}) = 342{,}1\ \text{MeV},
$$

y su promedio, $342{,}1/40 = 8{,}55\ \text{MeV}$ por nucleón.

Los dos valores son parecidos: el último neutrón del $^{41}\text{Ca}$ está
ligado un poco menos que el promedio. En cambio, sacar un neutrón del
$^{40}\text{Ca}$ cuesta $15{,}6\ \text{MeV}$, porque ese núcleo tiene completas
sus capas de 20 protones y 20 neutrones. El neutrón 21 está solo en la capa
siguiente, en el nivel $1f_{7/2}$.

{{< /details >}}
