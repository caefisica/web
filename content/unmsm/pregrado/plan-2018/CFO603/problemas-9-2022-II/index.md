---
title: "Mecánica Cuántica I: problemas 9, 2022-II"
layout: "exam"
exam: "Problemas 9"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1A0luYr1HaGtEo6nZsBsQZUJ1WUljDOLo/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 18 de noviembre de 2022.

## Problema 1

Los electrones en un metal están ligados por un potencial que puede aproximarse
por un pozo de potencial cuadrado y finito. Los electrones llenan los niveles de
energía de este pozo hasta un nivel llamado energía de Fermi, $E_F$, cuando la
temperatura del sistema es $T=0$ K. La diferencia entre la energía de Fermi y el
borde superior del pozo se denomina la función de trabajo $W$ del metal. Fotones
con energías que exceden $W$ pueden eyectar electrones desde el metal: el efecto
fotoeléctrico. Otra forma de extraer electrones es aplicar un campo eléctrico
externo y uniforme $\vec E$, que altera el potencial.

a) Muestre que el coeficiente de transmisión para los electrones con la energía
de Fermi está dado por

$$
T \approx \exp\left[-\frac{4\sqrt{2m}W^{3/2}}{2e|\vec E|\hbar}\right].
$$

b) ¿Cómo esperaría usted que la corriente de emisión por campo varíe con el
voltaje aplicado?

{{< details "Solución" >}}

**a)** La fórmula impresa tiene una errata numérica. El exponente correcto de
una barrera triangular lleva un factor 3 en el denominador.

Tomemos $x=0$ en la superficie del metal y $x>0$ afuera. Para un electrón en el
nivel de Fermi, la barrera relativa es aproximadamente

$$
U(x) = W - e|\vec E|x.
$$

El punto de retorno exterior cumple $U(x_0)=0$, así que

$$
x_0 = \frac{W}{e|\vec E|}.
$$

En la aproximación WKB, la transmisión a través de una barrera ancha es

$$
T \approx \exp\left[-2\int_0^{x_0}\kappa(x)\,dx\right],
\qquad
\kappa(x) = \frac{\sqrt{2mU(x)}}{\hbar}.
$$

Aquí $U(x)$ ya es la altura de la barrera medida desde la energía de Fermi.
Entonces

$$
\begin{aligned}
\int_0^{x_0}\kappa(x)\,dx
&= \frac{\sqrt{2m}}{\hbar}
\int_0^{W/(e|\vec E|)}\sqrt{W-e|\vec E|x}\,dx \\
&= \frac{\sqrt{2m}}{\hbar}\,\frac{2W^{3/2}}{3e|\vec E|}.
\end{aligned}
$$

Por tanto,

$$
T \approx \exp\left[-\frac{4\sqrt{2m}\,W^{3/2}}
{3e|\vec E|\hbar}\right].
$$

La hoja pide llegar a la misma expresión con un 2 en lugar del 3. Ese resultado
no sale de la integral de la barrera triangular; el denominador correcto es
$3e|\vec E|\hbar$.

**b)** Si las placas están separadas una distancia $d$, el campo es proporcional
al voltaje, $|\vec E|=V/d$. Como el exponente depende de $1/|\vec E|$, la
corriente crece muy rápida y no linealmente con $V$. La forma de Fowler-Nordheim
es aproximadamente

$$
J \propto |\vec E|^2
\exp\left(-\frac{C}{|\vec E|}\right),
$$

donde $C=4\sqrt{2m}W^{3/2}/(3e\hbar)$, salvo correcciones de la geometría y de
la densidad de estados. Por eso una gráfica de

$$
\ln\frac{J}{|\vec E|^2}
\quad\text{frente a}\quad
\frac{1}{|\vec E|}
$$

es casi una recta. A voltaje mayor, la barrera se vuelve más angosta y la
emisión aumenta exponencialmente.

{{< /details >}}

## Problema 2

Cuando en un pozo cuadrado finito simétrico de ancho $a$ la altura de las
barreras $V_0$ aumenta hasta el infinito y el ancho del pozo se reduce a cero de
modo que la cantidad $V_0a$ permanece constante, tal pozo puede representarse
por un potencial que satisface

$$
\frac{2m}{\hbar^2}V(x) = -\frac{\lambda}{b}\delta(x),
$$

donde $\delta(x)$ es la función delta de Dirac. Notar que $\lambda/b$ tiene
unidades de inversa de longitud.

a) Muestre que, integrando la ecuación de autovalor de Schrödinger, las
autofunciones de energía no son continuas en el origen, pero satisfacen

$$
\left(\frac{d\phi}{dx}\right)_{0^+} -
\left(\frac{d\phi}{dx}\right)_{0^-} =
\frac{\lambda}{b}\phi(0).
$$

b) Determine el o los autovalores de energía. Haga un diseño de la o las
autofunciones de energía.

{{< details "Solución" >}}

El enunciado tiene dos errores de redacción y signo. La **función** sí es
continua en el origen; lo discontinuo es su **derivada**. Además, para el
potencial atractivo escrito en la hoja, el salto tiene signo negativo.

**a)** De la definición dada,

$$
V(x) = -\frac{\hbar^2\lambda}{2mb}\delta(x).
$$

La ecuación de Schrödinger es

$$
-\frac{\hbar^2}{2m}\frac{d^2\phi}{dx^2} +
V(x)\phi = E\phi.
$$

La integramos desde $-\epsilon$ hasta $+\epsilon$ y luego tomamos
$\epsilon\to0$. El término de energía desaparece porque su intervalo se va a
cero, mientras que la delta contribuye con su integral completa:

$$
-\frac{\hbar^2}{2m}\left[
\left(\frac{d\phi}{dx}\right)_{0^+} -
\left(\frac{d\phi}{dx}\right)_{0^-}
\right]
-\frac{\hbar^2\lambda}{2mb}\phi(0)=0.
$$

Por tanto,

$$
\left(\frac{d\phi}{dx}\right)_{0^+} -
\left(\frac{d\phi}{dx}\right)_{0^-}
= -\frac{\lambda}{b}\phi(0).
$$

Si el salto se escribiera con el signo positivo de la hoja, correspondería a una
delta repulsiva, no al pozo atractivo del enunciado.

**b)** Para un estado ligado, $E<0$, definimos

$$
\kappa = \frac{\sqrt{-2mE}}{\hbar}.
$$

Lejos del origen el potencial es cero y la solución normalizable debe decaer en
ambos lados:

$$
\phi(x) = \sqrt{\kappa}\,e^{-\kappa|x|}.
$$

La función es continua en $x=0$. Su derivada salta de $+\kappa\sqrt{\kappa}$ en
la izquierda a $-\kappa\sqrt{\kappa}$ en la derecha:

$$
\left(\frac{d\phi}{dx}\right)_{0^+} -
\left(\frac{d\phi}{dx}\right)_{0^-}
= -2\kappa\phi(0).
$$

Comparando con la condición de salto,

$$
2\kappa = \frac{\lambda}{b}
\quad\Rightarrow\quad
\kappa = \frac{\lambda}{2b}.
$$

Hay un único estado ligado, con energía

$$
E_0 = -\frac{\hbar^2\kappa^2}{2m}
= -\frac{\hbar^2\lambda^2}{8mb^2}.
$$

Su autofunción normalizada es

$$
\phi_0(x) = \sqrt{\frac{\lambda}{2b}}\,
\exp\left(-\frac{\lambda|x|}{2b}\right).
$$

El dibujo es una cúspide par, máxima en el origen y con colas exponenciales. La
línea es continua en $x=0$, pero su pendiente cambia bruscamente de signo. Para
$E>0$ existe además el continuo de estados de scattering, sin energías discretas
adicionales.

{{< /details >}}
