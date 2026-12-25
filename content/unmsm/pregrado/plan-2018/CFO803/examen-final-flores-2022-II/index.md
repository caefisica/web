---
title: "Física Nuclear I: examen final 2022-II (Flores)"
layout: "exam"
exam: "Examen final (Flores)"
semester: "2022-II"
author: "walter-flores-vega"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Explique acertadamente el siguiente gráfico.

{{< svg src="energia-de-enlace.typ" alt="Curva de la energía de enlace por nucleón, en MeV, en función del número másico A. Sube con rapidez para los núcleos ligeros, con un pico en el helio 4, llega a su máximo de 8,8 MeV en el hierro 56 y baja despacio hasta el uranio 235. A la izquierda se marca el rendimiento de la fusión y a la derecha el de la fisión, desde la masa 119." >}}

{{< details "Solución" >}}

**Qué muestra.** El gráfico da la energía de enlace por nucleón, $B/A$, en
función del número másico $A$. La energía de enlace es la que se necesita para
separar el núcleo en sus protones y neutrones:

$$
B = \left[Zm_p + (A-Z)m_n - M_{\text{núcleo}}\right]c^2.
$$

Cuanto mayor es $B/A$, más ligado está el núcleo.

**Núcleos ligeros.** La curva sube con rapidez, porque en un núcleo pequeño casi
todos los nucleones están en la superficie y tienen pocos vecinos. El
$^4\text{He}$ sobresale, con 7,1 MeV por nucleón, porque tiene completas sus
capas de protones y de neutrones.

**Meseta.** Desde $A \approx 20$ la curva casi no varía, alrededor de 8 MeV por
nucleón. Esto indica que la fuerza nuclear es de corto alcance: cada nucleón
solo interactúa con sus vecinos.

**Máximo.** Está cerca del hierro, con 8,8 MeV por nucleón. Los núcleos de esta
zona son los más estables.

**Núcleos pesados.** La curva baja despacio hasta 7,6 MeV por nucleón en el
$^{235}\text{U}$. La repulsión eléctrica actúa entre todos los pares de protones
y crece como $Z^2$, mientras que la atracción nuclear solo crece como $A$.

**Energía liberada.** Una reacción libera energía si los productos tienen mayor
$B/A$ que los núcleos iniciales:

- **Fusión.** Al unir núcleos ligeros se sube por la parte empinada de la curva.
  Formar $^4\text{He}$ a partir de deuterio, por ejemplo, libera unos 6 MeV por
  nucleón.
- **Fisión.** Al partir un núcleo pesado en dos fragmentos se sube por la
  derecha. Para el $^{235}\text{U}$, con fragmentos cercanos a $A = 119$ y 8,5
  MeV por nucleón, la ganancia es de unos 0,9 MeV por nucleón, es decir, unos
  200 MeV por fisión.

La fusión rinde más energía por unidad de masa, aunque cada fisión libere más
energía que cada fusión.

**Nota:** el gráfico presenta al $^{56}\text{Fe}$ como el más estable, pero el
mayor valor medido de $B/A$ es el del $^{62}\text{Ni}$, por una diferencia de
unos 0,005 MeV por nucleón.

{{< /details >}}

## Problema 2

Explique el equilibrio secular y el equilibrio transitorio del proceso
radiactivo.

{{< details "Solución" >}}

Consideremos una cadena en la que un padre 1 se desintegra en un hijo 2, también
radiactivo. Si al inicio solo hay padre,

$$
\frac{dN_2}{dt} = \lambda_1N_1 - \lambda_2N_2.
$$

La solución, escrita con las actividades $A = \lambda N$, es

$$
A_2(t) = A_1(t)\,\frac{\lambda_2}{\lambda_2-\lambda_1}\left[1 - e^{-(\lambda_2-\lambda_1)t}\right].
$$

Hay equilibrio cuando el cociente $A_2/A_1$ deja de cambiar. Solo ocurre si el
padre vive más que el hijo, $\lambda_1 \lt \lambda_2$.

**Equilibrio transitorio.** El padre vive más que el hijo, pero no muchísimo
más. Cuando ha pasado el tiempo suficiente, la exponencial se anula y queda

$$
\frac{A_2}{A_1} = \frac{\lambda_2}{\lambda_2-\lambda_1} \gt 1.
$$

La actividad del hijo supera un poco a la del padre y las dos decaen juntas, con
el periodo del padre. Un ejemplo es el $^{99}\text{Mo}$, de 66 h, que produce
$^{99m}\text{Tc}$, de 6 h.

**Equilibrio secular.** El padre vive muchísimo más que el hijo, $\lambda_1 \ll
\lambda_2$, y su actividad es casi constante. Entonces

$$
A_2(t) = A_1\left(1 - e^{-\lambda_2t}\right) \longrightarrow A_1.
$$

Después de unos siete periodos del hijo, las dos actividades son iguales en
menos de un 1 %:

$$
\lambda_1N_1 = \lambda_2N_2.
$$

En una serie natural, como la del $^{238}\text{U}$, todos los miembros llegan a
tener la misma actividad. Otro ejemplo es el $^{226}\text{Ra}$, de 1600 años,
que produce $^{222}\text{Rn}$, de 3,8 días.

Si el padre vive menos que el hijo, no hay equilibrio: el padre se agota y queda
el hijo, que decae con su propio periodo.

{{< /details >}}

## Problema 3

Sabiendo que el periodo de semidesintegración del $^{14}\text{C}$ es de 5570
años, averigüe la antigüedad de una momia egipcia que presenta tres cuartas
partes de la actividad correspondiente a un ser vivo.

{{< details "Solución" >}}

Un ser vivo renueva su carbono y mantiene constante la actividad $A_0$. Al
morir, la actividad decae:

$$
A = A_0e^{-\lambda t}, \qquad \lambda = \frac{\ln 2}{T_{1/2}}.
$$

Con $A = \frac{3}{4}A_0$,

$$
t = \frac{T_{1/2}}{\ln 2}\ln\frac{A_0}{A} = 5570\,\frac{\ln(4/3)}{\ln 2} = 2312\ \text{años}.
$$

La momia tiene unos 2300 años.

{{< /details >}}

## Problema 4

Explique la desintegración gamma, la beta y la alfa.

{{< details "Solución" >}}

En los tres casos la reacción es espontánea y se conservan la carga, el número
de nucleones, la energía y el momento.

**Desintegración alfa.** El núcleo emite un núcleo de $^4\text{He}$:

$$
^{A}_{Z}X \longrightarrow\ ^{A-4}_{Z-2}Y + {}^{4}_{2}\text{He}.
$$

Ocurre sobre todo en núcleos pesados, con $A \gt 200$, donde la repulsión entre
protones es grande. La partícula alfa atraviesa la barrera de Coulomb por efecto
túnel, y por eso el periodo depende muchísimo de la energía. Como hay solo dos
cuerpos al final, sale con una energía definida, de 4 a 9 MeV, que es casi toda
la energía disponible:

$$
T_\alpha \approx Q\,\frac{A-4}{A}.
$$

Un ejemplo es $^{226}\text{Ra} \to\ ^{222}\text{Rn} + \alpha$.

**Desintegración beta.** La interacción débil cambia un nucleón en otro, sin
variar $A$. Hay tres formas:

- $\beta^-$: $n \to p + e^- + \bar{\nu}_e$, en núcleos con exceso de neutrones,
  como $^{14}\text{C} \to\ ^{14}\text{N}$.
- $\beta^+$: $p \to n + e^+ + \nu_e$, en núcleos con exceso de protones, como
  $^{22}\text{Na} \to\ ^{22}\text{Ne}$. Exige que la masa atómica inicial supere
  a la final en al menos $2m_e$.
- Captura electrónica: $p + e^- \to n + \nu_e$, que compite con la $\beta^+$.

El electrón comparte la energía con el neutrino, así que su espectro es
continuo, desde cero hasta un máximo cercano a $Q$. Este hecho llevó a Pauli a
proponer el neutrino.

**Desintegración gamma.** Un núcleo excitado, casi siempre después de una
desintegración alfa o beta, pasa a un estado de menor energía y emite un fotón:

$$
^{A}_{Z}X^\ast \longrightarrow\ ^{A}_{Z}X + \gamma, \qquad E_\gamma \approx E_i - E_f.
$$

No cambian ni $Z$ ni $A$. El espectro es de líneas, con energías desde unos keV
hasta varios MeV, y sirve para identificar el núcleo. En lugar del fotón, el
núcleo puede ceder la energía a un electrón atómico (conversión interna).

{{< /details >}}

## Problema 5

Explique y dé las características del modelo nuclear de la gota líquida y del
modelo de capas.

{{< details "Solución" >}}

**Modelo de la gota líquida.** Trata el núcleo como una gota de un líquido
incompresible con carga. Se apoya en dos hechos: la densidad nuclear es casi la
misma en todos los núcleos, con $R = r_0A^{1/3}$ y $r_0 \approx
1{,}2\ \text{fm}$, y la energía de enlace por nucleón es casi constante, como el
calor de vaporización de un líquido. La energía de enlace se escribe

$$
B = a_vA - a_sA^{2/3} - a_c\frac{Z(Z-1)}{A^{1/3}} - a_a\frac{(A-2Z)^2}{A} + \delta.
$$

Cada término tiene un sentido físico:

- volumen: cada nucleón se liga solo a sus vecinos;
- superficie: los nucleones del borde tienen menos vecinos;
- Coulomb: los protones se repelen;
- asimetría: por el principio de Pauli, conviene que $N$ y $Z$ sean parecidos;
- apareamiento $\delta$: es positivo si $Z$ y $N$ son pares, negativo si son
  impares y cero si $A$ es impar.

El modelo reproduce las masas, el valle de estabilidad y la fisión, que se
entiende como una gota que se deforma hasta partirse. No explica los números
mágicos ni los espines.

**Modelo de capas.** Supone que cada nucleón se mueve de forma independiente en
un potencial medio creado por los demás. El principio de Pauli impide casi todos
los choques, lo que justifica esta idea. Al potencial central se le suma un
acoplamiento espín-órbita intenso:

$$
V(r) = V_{\text{central}}(r) + V_{so}(r)\,\vec{\ell}\cdot\vec{s}.
$$

Este término separa los niveles $j = \ell \pm 1/2$ y deja más abajo el de mayor
$j$. Así aparecen los saltos de energía en los números mágicos observados: 2, 8,
20, 28, 50, 82 y 126.

El modelo explica la estabilidad especial de los núcleos mágicos, como
$^{4}\text{He}$, $^{16}\text{O}$ y $^{208}\text{Pb}$, y el espín y la paridad
del estado fundamental. Si $A$ es impar, los fija el último nucleón sin pareja;
si $Z$ y $N$ son pares, resulta $0^+$. No describe bien los núcleos muy
deformados, lejos de las capas cerradas, donde los nucleones se mueven de forma
colectiva.

Los dos modelos se complementan: el primero describe el comportamiento de
conjunto y el segundo, el de cada nucleón.

{{< /details >}}
