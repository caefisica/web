---
title: "Física Nuclear I: examen parcial 2022-II (Flores)"
layout: "exam"
exam: "Examen parcial (Flores)"
semester: "2022-II"
author: "walter-flores-vega"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Explique el modelo estándar de las partículas elementales.

{{< details "Solución" >}}

El modelo estándar describe las partículas sin estructura interna conocida y
tres de las cuatro interacciones: la electromagnética, la débil y la fuerte. No
incluye la gravedad.

**Fermiones, de espín 1/2.** Forman la materia y se ordenan en tres
generaciones, cada vez más pesadas:

|          | Carga  | Primera | Segunda   | Tercera    |
| -------- | ------ | ------- | --------- | ---------- |
| Quarks   | $+2/3$ | $u$     | $c$       | $t$        |
| Quarks   | $-1/3$ | $d$     | $s$       | $b$        |
| Leptones | $-1$   | $e$     | $\mu$     | $\tau$     |
| Leptones | $0$    | $\nu_e$ | $\nu_\mu$ | $\nu_\tau$ |

Cada fermión tiene su antipartícula. Los quarks llevan carga de color y no se
observan aislados: forman bariones de tres quarks, como el protón ($uud$) y el
neutrón ($udd$), y mesones de un quark y un antiquark, como el $\pi^+$
($u\bar{d}$).

**Bosones de norma, de espín 1.** Transmiten las interacciones:

- el fotón, sin masa, transmite la interacción electromagnética entre partículas
  con carga eléctrica;
- los bosones $W^\pm$ y $Z^0$, con masas de unos 80 y 91 GeV, transmiten la
  interacción débil, de muy corto alcance y responsable de la desintegración
  beta;
- los ocho gluones, sin masa, transmiten la interacción fuerte entre partículas
  con color.

**Bosón de Higgs, de espín 0.** Su campo da masa a los bosones $W$ y $Z$ y a los
fermiones cargados. Se detectó en 2012, con una masa de unos 125 GeV.

La fuerza entre los nucleones es un efecto residual de la interacción fuerte
entre sus quarks. El modelo no explica la gravedad, la materia oscura ni el
origen de la masa de los neutrinos.

{{< /details >}}

## Problema 2

Indique cuáles fueron las razones de realizar la dispersión de partículas alfa y
explique el experimento.

{{< details "Solución" >}}

**Razones.** A inicios del siglo XX se sabía que el átomo es neutro y contiene
electrones muy ligeros, pero no cómo se reparten la carga positiva y casi toda
la masa. En el modelo de Thomson, la carga positiva llenaba todo el átomo.
Rutherford, Geiger y Marsden usaron partículas alfa como sondas: son pesadas,
tienen carga $+2e$ y su desviación informa sobre el campo eléctrico dentro del
átomo. Con la carga repartida de Thomson, solo se esperaban desviaciones muy
pequeñas.

**Experimento.** Entre 1909 y 1913, un haz fino de partículas alfa de una fuente
radiactiva incidió en el vacío sobre una lámina de oro muy delgada. Una pantalla
de sulfuro de zinc, que brilla con cada impacto, permitía contar con un
microscopio las partículas dispersadas a cada ángulo $\theta$.

**Resultados.** Casi todas las partículas atravesaban la lámina sin desviarse o
se desviaban muy poco. Unas pocas, cerca de 1 de cada 8000 en las primeras
medidas con platino, salían a más de $90^\circ$.

**Interpretación.** Una desviación tan grande exige que la carga positiva y la
masa estén concentradas en un núcleo muy pequeño. Con la repulsión de Coulomb de
una carga puntual $Ze$, Rutherford obtuvo

$$
\frac{d\sigma}{d\Omega} = \left(\frac{zZke^2}{4E}\right)^2\frac{1}{\operatorname{sen}^4(\theta/2)}.
$$

Geiger y Marsden comprobaron la dependencia con el ángulo, la energía y el
espesor. La distancia mínima en un choque frontal, $d = zZke^2/E$, dio una cota
superior para el radio nuclear, del orden de $10^{-14}\ \text{m}$, frente a los
$10^{-10}\ \text{m}$ del átomo.

{{< /details >}}

## Problema 3

¿De qué manera la radiación puede ser detenida en el medio material? ¿Qué
propiedad del material es esta? Comente acerca de esta propiedad.

{{< details "Solución" >}}

La radiación se detiene cuando cede su energía al medio, y cómo lo hace depende
de su tipo. La propiedad del material que mide esta capacidad es el **poder de
frenado** para las partículas cargadas y el **coeficiente de atenuación** para
los fotones.

**Partículas cargadas.** Pierden energía poco a poco en muchos choques con los
electrones del medio, a los que excitan o arrancan. El poder de frenado es la
energía perdida por unidad de longitud:

$$
S = -\frac{dE}{dx} \propto \frac{z^2}{v^2}\,\rho\,\frac{Z}{A}.
$$

Aumenta con la densidad del material y con la carga de la partícula, y crece
cuando esta se vuelve lenta, por lo que la mayor pérdida ocurre cerca del final
del recorrido (pico de Bragg). La partícula tiene un alcance definido:

$$
R = \int_0^{E_0}\frac{dE}{S(E)}.
$$

Los electrones rápidos también pierden energía por radiación de frenado, sobre
todo en materiales de $Z$ alto.

**Fotones.** No tienen un alcance definido. Cada fotón se absorbe o se dispersa
en un solo suceso y la intensidad baja de forma exponencial:

$$
I = I_0e^{-\mu x}, \qquad x_{1/2} = \frac{\ln 2}{\mu}.
$$

El coeficiente $\mu$ crece con la densidad y, a energías bajas, con el número
atómico. Por eso el plomo es un buen blindaje.

**Neutrones.** No tienen carga y solo interactúan con los núcleos. Se frenan
mejor por choques con núcleos ligeros, como el hidrógeno del agua, y luego se
absorben en materiales como el boro o el cadmio.

Como orden de magnitud, una hoja de papel detiene las partículas alfa; unos
milímetros de aluminio, las beta; y para atenuar la radiación gamma se necesitan
varios centímetros de plomo.

{{< /details >}}

## Problema 4

¿Por qué se dice que la radiación electromagnética es indirectamente ionizante?
Comente la pérdida de energía de este tipo de radiación.

{{< details "Solución" >}}

Un fotón no tiene carga, así que no ioniza de forma continua a lo largo de su
camino. En una interacción cede toda o parte de su energía a un electrón, y es
ese electrón secundario el que produce casi toda la ionización del medio. Por
eso se llama radiación **indirectamente** ionizante. Las partículas alfa y beta,
con carga, ionizan directamente.

La energía pasa al medio por tres procesos principales:

- **Efecto fotoeléctrico.** El fotón desaparece y expulsa un electrón ligado con
  energía $T = h\nu - B$, donde $B$ es la energía de ligadura. Domina a energías
  bajas y en materiales de $Z$ alto.
- **Efecto Compton.** El fotón se dispersa en un electrón casi libre y le cede
  parte de su energía. Domina a energías intermedias, alrededor de 1 MeV.
- **Producción de pares.** Cerca de un núcleo, el fotón se convierte en un
  electrón y un positrón. Solo es posible si $h\nu \gt 2m_ec^2 =
  1{,}022\ \text{MeV}$ y domina a energías altas. El positrón se aniquila
  después y emite dos fotones de 0,511 MeV.

En el efecto Compton, la energía del fotón dispersado es

$$
h\nu' = \frac{h\nu}{1 + \dfrac{h\nu}{m_ec^2}(1-\cos\theta)}.
$$

Cada fotón interactúa al azar, por lo que un haz no se detiene a una profundidad
fija. El número de fotones que no han interactuado decrece como

$$
I = I_0e^{-\mu x}, \qquad \mu = \mu_{\text{foto}} + \mu_{\text{Compton}} + \mu_{\text{pares}}.
$$

{{< /details >}}

## Problema 5

Un neutrón incide sobre un moderador de carbono. ¿Cuántas colisiones deberá dar
en plomo para perder aproximadamente la misma cantidad de energía que al
colisionar con carbono?

{{< details "Solución" >}}

En un choque elástico con un núcleo de número másico $A$, el logaritmo de la
energía del neutrón baja en promedio

$$
\xi = 1 + \frac{\alpha\ln\alpha}{1-\alpha}, \qquad \alpha = \left(\frac{A-1}{A+1}\right)^2.
$$

Para el carbono ($A = 12$) y el plomo ($A = 207$),

$$
\xi_{\text{C}} = 0{,}158, \qquad \xi_{\text{Pb}} = 0{,}00963.
$$

Para llegar a la misma energía final, $N_{\text{C}}\,\xi_{\text{C}} =
N_{\text{Pb}}\,\xi_{\text{Pb}}$, de modo que

$$
\frac{N_{\text{Pb}}}{N_{\text{C}}} = \frac{0{,}158}{0{,}00963} \approx 16.
$$

Hacen falta unas 16 colisiones con plomo por cada colisión con carbono. Un
núcleo pesado apenas retrocede y se lleva muy poca energía, por eso los
moderadores se hacen con núcleos ligeros.

{{< /details >}}
