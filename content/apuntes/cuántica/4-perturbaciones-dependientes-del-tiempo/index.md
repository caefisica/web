---
title: "Perturbaciones dependientes del tiempo"
description:
  "La teoría de perturbaciones dependiente del tiempo: la imagen de interacción,
  la amplitud de transición a primer y segundo orden y la regla de oro de Fermi."
lead:
  "La teoría de perturbaciones dependiente del tiempo: la imagen de interacción,
  la amplitud de transición a primer y segundo orden y la regla de oro de Fermi."
date: 2026-12-31T14:30:00-05:00
draft: false
weight: 40
contributors: ["andrea-palacios"]
types: ["física"]
---

Un campo eléctrico que se enciende, un pulso de luz o una colisión son
perturbaciones que cambian con el tiempo. Entonces la pregunta ya no es cómo se
corrigen los niveles, sino a qué autoestado del sistema sin perturbar llega la
partícula. El hamiltoniano es

$$
\hat H(t)=\hat H_0+\hat H_1(t),
$$

donde $\hat H_0$ tiene autoestados $|E_n^{(0)}\rangle$ y autoenergías
$E_n^{(0)}$ conocidos. La teoría de perturbaciones dependiente del tiempo
calcula las amplitudes de transición entre ellos orden a orden.

## La imagen de interacción

Conviene expandir el estado en la base de $\hat H_0$ sacando afuera la fase de
cada nivel:

$$
|\alpha(t)\rangle=\sum_nc_n(t)\exp\left[-\frac{i}{\hbar}E_n^{(0)}t\right]|E_n^{(0)}\rangle. \tag{1}
$$

Si no hubiera perturbación, los coeficientes $c_n$ serían constantes: toda su
dependencia temporal viene de $\hat H_1$. Al sustituir en la ecuación de
Schrödinger, la parte de $\hat H_0$ cancela la derivada de la fase y queda

$$
i\hbar\sum_n\dot c_n e^{-iE_n^{(0)}t/\hbar}|E_n^{(0)}\rangle=\sum_nc_n e^{-iE_n^{(0)}t/\hbar}\hat H_1|E_n^{(0)}\rangle. \tag{2}
$$

Proyectando sobre $\langle E_f^{(0)}|$ y escribiendo las frecuencias de
transición $\omega_{fi}=(E_f^{(0)}-E_i^{(0)})/\hbar$:

$$
i\hbar\dot c_f=\sum_nc_n(t)\langle E_f^{(0)}|\hat H_1(t)|E_n^{(0)}\rangle e^{i\omega_{fn}t}. \tag{3}
$$

La ecuación es exacta. La aproximación perturbativa la resuelve por ordenes: en
el lado derecho se usa el coeficiente de un orden menos. Si el sistema empieza
en el estado $|E_i^{(0)}\rangle$, el orden cero es $c_i^{(0)}=1$ y cero para los
demás.

## Primer orden

Con $c_n=δ_{ni}$ en el lado derecho de (3), la ecuación se integra directo:

$$
\boxed{c_f^{(1)}(t)=-\frac{i}{\hbar}\int_0^t\mathrm dt'\,e^{i\omega_{fi}t'}\langle E_f^{(0)}|\hat H_1(t')|E_i^{(0)}\rangle.} \tag{4}
$$

La amplitud es la transformada de Fourier de la perturbación evaluada en la
frecuencia de la transición: un pulso solo excita las transiciones que su
espectro temporal alcanza.

### Pulso exponencial

Para una perturbación que se enciende de golpe y decae con constante $\tau$,
$\hat H_1(t)=\hat Ve^{-t/\tau}$ con $t>0$, la integral hasta un tiempo largo
frente a $\tau$ da

$$
c_f^{(1)}=-\frac{i}{\hbar}\langle E_f^{(0)}|\hat V|E_i^{(0)}\rangle\frac{\tau}{1-i\omega_{fi}\tau}, \tag{5}
$$

y la probabilidad de transición es

$$
|c_f^{(1)}|^2=\frac{|\langle E_f^{(0)}|\hat V|E_i^{(0)}\rangle|^2}{\hbar^2}\frac{\tau^2}{1+\omega_{fi}^2\tau^2}. \tag{6}
$$

### Un quantum dot en un pulso exponencial

Para un electrón en un oscilador armónico de frecuencia $\omega$ sometido al
pulso $\hat H_1(t)=-e\mathcal E_0\hat x e^{-t/\tau}$, la amplitud estática es
$\hat V=-e\mathcal E_0\hat x$. Si el sistema empieza en $n=3$, la transición a
$n=2$ tiene la frecuencia $\omega_{23}=-\omega$ y el elemento de matriz

$$
\langle2|\hat x|3\rangle=\sqrt{\frac{\hbar}{2m\omega}}\sqrt3. \tag{7}
$$

Al sustituirlo en (6), la probabilidad de hallar el electrón en $n=2$ después
del pulso es

$$
P_{3\to2}=\frac{3e^2\mathcal E_0^2}{2m\hbar\omega}\frac{\tau^2}{1+\omega^2\tau^2}. \tag{8}
$$

El resultado crece como $\tau^2$ para pulsos muy cortos y se acerca al límite
$3e^2\mathcal E_0^2/(2m\hbar\omega^3)$ cuando $\omega\tau\gg1$. No hay un máximo
en $\omega\tau=1$: la meseta viene del encendido brusco en $t=0$, cuya frontera
conserva componentes de alta frecuencia aunque el decaimiento sea lento. Es la
primera corrección perturbativa, válida cuando $P_{3\to2}\ll1$.

Las autofunciones del oscilador que entran en el elemento de matriz tienen la
forma de una gaussiana multiplicada por un polinomio de Hermite. El nivel $n$
tiene exactamente $n$ nodos y su densidad de probabilidad se extiende un poco
más allá de los retrocesos clásicos del potencial.

{{< quantum-explorer mode="oscillator" >}}

La dependencia en $\omega_{fi}$ muestra la selección espectral de la transición:
la amplitud es la componente de Fourier del pulso en la frecuencia del sistema.
Los exámenes de
[2018-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2018-I" >}})
y
[2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2018-II" >}})
aplican esta fórmula al oscilador cargado y al pozo infinito en un campo
eléctrico.

### Perturbación armónica

Para una perturbación que oscila con frecuencia $\omega$, $\hat H_1(t)=\hat V
e^{-i\omega t}+\hat V^\dagger e^{i\omega t}$, la integral de (4) produce dos
términos con denominadores $\omega_{fi}\mp\omega$. Cuando una de las dos
combinaciones se anula, la amplitud crece linealmente con el tiempo: es la
**resonancia**. El término con $\omega_{fi}\approx+\omega$ describe absorción de
un cuanto $\hbar\omega$ del campo; el de $\omega_{fi}\approx-\omega$, emisión
estimulada.

## La regla de oro

Si el estado final pertenece a un continuo con densidad de estados $\rho(E)$, no
interesa la probabilidad de llegar a un estado sino la tasa total. Para una
perturbación constante en el tiempo, la probabilidad de primer orden es

$$
|c_f^{(1)}(t)|^2=\frac{|\langle f|\hat H_1|i\rangle|^2}{\hbar^2}\frac{4\operatorname{sen}^2(\omega_{fi}t/2)}{\omega_{fi}^2}. \tag{9}
$$

A tiempos largos la función $\operatorname{sen}^2(\omega t/2)/\omega^2$ se
concentra en $\omega=0$ como un pico de área $\pi t/2$: las únicas transiciones
que sobreviven conservan la energía. La tasa de transición por unidad de tiempo
resulta

$$
\boxed{w_{i\rightarrow f}=\frac{2\pi}{\hbar}|\langle E_f^{(0)}|\hat H_1|E_i^{(0)}\rangle|^2\rho(E_f^{(0)}).} \tag{10}
$$

Es la **regla de oro de Fermi**. La conservación de la energía es exacta en la
tasa, pero no en los estados intermedios: el sistema puede pasar por estados
virtuales de cualquier energía mientras el proceso sea rápido.

## Segundo orden

Al realimentar la solución de primer orden en la ecuación exacta (3), la
amplitud de segundo orden es una integral doble ordenada en el tiempo:

$$
c_f^{(2)}(t)=\left(-\frac{i}{\hbar}\right)^2\sum_n\int_0^t\mathrm dt'\int_0^{t'}\mathrm dt''\,
e^{i\omega_{fn}t'}\langle f|\hat H_1(t')|n\rangle e^{i\omega_{ni}t''}\langle n|\hat H_1(t'')|i\rangle. \tag{11}
$$

Para una perturbación armónica de dos frecuencias $\omega_s$ y $\omega_u$, la
integral interna y luego la externa dan

$$
c_f^{(2)}(t)=\frac{1}{\hbar^2}\sum_{n,s,u}\frac{\mu_{ni}\mathcal E(\omega_s)\mu_{fn}\mathcal E(\omega_u)}
{(\omega_{ni}-\omega_s)(\omega_{fi}-\omega_s-\omega_u)}\,e^{i(\omega_{fi}-\omega_s-\omega_u)t}, \tag{12}
$$

donde $\mu$ es el momento dipolar y $\mathcal E(\omega)$ la amplitud del campo
en cada frecuencia. El denominador compuesto $\omega_{fi}-\omega_s-\omega_u$
muestra la estructura del proceso de segundo orden: el sistema absorbe un cuanto
de cada campo y la transición resuena cuando la energía total de los dos iguala
la de la transición. El estado intermedio $n$ no necesita conservar la energía,
porque es virtual. Esta amplitud es la fuente microscópica de la susceptibilidad
no lineal $\chi^{(2)}$ de la óptica: la polarización de segundo orden de un
material es el valor esperado del momento dipolar calculado con estas
amplitudes.

## Problemas de práctica

Los exámenes del curso aplican estas ideas:

- [Examen parcial
  2018-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2018-I" >}}),
  problema 3: el oscilador cargado en un pulso de campo.
- [Examen parcial
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2018-II" >}}),
  problema 3: el pozo infinito en un pulso de campo.
