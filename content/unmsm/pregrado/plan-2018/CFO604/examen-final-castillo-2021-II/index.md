---
title: "Termodinámica: examen final 2021-II (Castillo)"
layout: "exam"
exam: "Examen final (Castillo)"
semester: "2021-II"
author: "carlos-gilmer-castillo-correa"
original: "https://drive.google.com/file/d/1IdSqFuj47mnMSq5CD2TzP_40TNPMr4xD/view"
date: 2026-12-22
draft: false
math: true
---

La copia del examen está incompleta. Contiene tres preguntas.

## Problema 1

Un gas de $N$ partículas de Bose sin espín de masa $m$ está encerrado en un
volumen $V$ a una temperatura $T$.

- (a) Deduzca una expresión para la densidad de estados de una partícula
  $D(\varepsilon)$ en función de la energía de la partícula $\varepsilon$.
  Grafique su resultado.
- (b) Escriba una expresión para el número medio de ocupación de un estado de
  una partícula, $\langle n_\varepsilon\rangle$, en función de $\varepsilon$,
  $T$ y el potencial químico $\mu(T)$. Dibuje la expresión obtenida en el inciso
  (a) para una temperatura moderadamente alta, es decir, a una temperatura por
  encima de la temperatura de transición Bose-Einstein. Indique el lugar en el
  eje $\varepsilon$ cuando $\varepsilon=\mu$.
- (c) Escriba una expresión integral que implícitamente determine $\mu(T)$.
  Refiriéndose a su dibujo en (a), determine en qué dirección se mueve $\mu(T)$
  para bajas temperaturas.
- (d) Deduzca una expresión para la temperatura de transición de Bose-Einstein,
  $T_0$.
- (e) ¿Cuál es $\mu(T)$ para $T\lt T_0$? Describa $\langle
  n(\varepsilon,T)\rangle$ para $T\lt T_0$.
- (f) Encuentre una expresión exacta para la energía total, $U(T,V)$, del gas
  para $T\lt T_0$.

**Nota:** en los incisos (b) y (c) el dibujo que sirve es el de $\langle
n_\varepsilon\rangle$, donde aparece $\mu$. Así se hace en la solución.

{{< details "Solución" >}}

**(a) Densidad de estados.** En el volumen $V$ hay $V\,d^3p/(2\pi\hbar)^3$
estados con momento en $d^3p$. Con $\varepsilon=p^2/2m$, el número de estados
hasta la energía $\varepsilon$ es

$$
\Sigma(\varepsilon)=\frac{V}{(2\pi\hbar)^3}\,\frac{4\pi}{3}\,(2m\varepsilon)^{3/2}
$$

La densidad es su derivada:

$$
D(\varepsilon)=\frac{V}{4\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\varepsilon^{1/2}
$$

{{< img src="densidad.png" alt="Gráfica de la densidad de estados D en función de la energía. Parte de cero y crece como la raíz cuadrada de la energía." >}}

**(b) Ocupación media.** Es la distribución de Bose-Einstein:

$$
\langle n_\varepsilon\rangle=\frac{1}{e^{(\varepsilon-\mu)/kT}-1}
$$

La ocupación no puede ser negativa, ni siquiera en $\varepsilon=0$. Por eso
$\mu\lt0$ cuando $T\gt T_0$. La curva tiene una asíntota vertical en
$\varepsilon=\mu$, a la izquierda del origen.

{{< img src="ocupacion.png" alt="Gráfica de la ocupación media en función de la energía, a temperatura mayor que la de transición. La curva decrece con la energía y tiene una asíntota vertical en el valor negativo del potencial químico. El tramo de energías negativas está punteado." >}}

**(c) Ecuación para el potencial químico.** El número total de partículas es
fijo:

$$
N=\int_0^\infty\frac{D(\varepsilon)\,d\varepsilon}{e^{(\varepsilon-\mu)/kT}-1}
$$

Al bajar $T$ con $\mu$ fijo la integral disminuye. Para mantener $N$, el
potencial químico tiene que aumentar: se mueve hacia la derecha, desde valores
negativos hacia $\varepsilon=0$.

**(d) Temperatura de transición.** Es la temperatura a la que $\mu$ llega a
cero. Con $x=\varepsilon/kT_0$,

$$
N=\frac{V}{4\pi^2}\left(\frac{2mkT_0}{\hbar^2}\right)^{3/2}\int_0^\infty\frac{x^{1/2}\,dx}{e^x-1}
$$

La integral vale $\Gamma(3/2)\,\zeta(3/2)=\frac{\sqrt\pi}{2}\,\zeta(3/2)$, con
$\zeta(3/2)\approx2{,}612$. Se despeja

$$
T_0=\frac{2\pi\hbar^2}{mk}\left[\frac{N}{\zeta(3/2)\,V}\right]^{2/3}
$$

**(e) Por debajo de la transición.** El potencial químico es $\mu=0$, salvo una
cantidad del orden de $kT/N$ que desaparece en un sistema grande. Para los
estados excitados, $\varepsilon\gt0$,

$$
\langle n(\varepsilon,T)\rangle=\frac{1}{e^{\varepsilon/kT}-1}
$$

Estos estados contienen $N(T/T_0)^{3/2}$ partículas. Las demás están en el
estado de energía cero, que tiene una ocupación macroscópica:

$$
N_0=N\left[1-\left(\frac{T}{T_0}\right)^{3/2}\right]
$$

**(f) Energía total.** El condensado no aporta energía. Con $\mu=0$,

$$
U=\int_0^\infty\frac{\varepsilon\,D(\varepsilon)\,d\varepsilon}{e^{\varepsilon/kT}-1}=\frac{V}{4\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}(kT)^{5/2}\,\Gamma(5/2)\,\zeta(5/2)
$$

Como $\Gamma(5/2)=\frac34\sqrt\pi$,

$$
U(T,V)=\frac32\,\zeta(5/2)\,V\left(\frac{m}{2\pi\hbar^2}\right)^{3/2}(kT)^{5/2}
$$

con $\zeta(5/2)\approx1{,}341$. La energía no depende de $N$. En términos de
$T_0$ es

$$
U\approx0{,}770\,NkT\left(\frac{T}{T_0}\right)^{3/2}
$$

{{< /details >}}

## Problema 2

En la descripción microcanónica del sólido de Einstein, podemos introducir una
coordenada de volumen si hacemos la suposición fenomenológica de que la
frecuencia fundamental $\omega$ en función de $v=V/N$ está dada por

$$
\omega=\omega(v)=\omega_0-A\ln\left(\frac{v}{v_0}\right)
$$

donde $\omega_0$, $A$ y $v_0$ son constantes positivas. Obtenga expresiones para
el coeficiente de expansión y la compresibilidad isotérmica de este sistema
modelo.

{{< details "Solución" >}}

Se toma $N$ como el número de osciladores, y $u=U/N$. Si cada átomo aporta tres
osciladores, la presión se multiplica por 3.

**Entropía microcanónica.** Con $M$ cuantos repartidos entre $N$ osciladores,
$u=\hbar\omega\left(\frac MN+\frac12\right)$ y el número de estados es
$\binom{M+N-1}{M}$. Con la fórmula de Stirling y $q=u/\hbar\omega$,

$$
\frac sk=\left(q+\frac12\right)\ln\left(q+\frac12\right)-\left(q-\frac12\right)\ln\left(q-\frac12\right)
$$

La entropía depende de $u$ y de $v$ solo a través de $q$.

**Temperatura.** De $1/T=(\partial s/\partial u)_v$ resulta

$$
\frac1T=\frac{k}{\hbar\omega}\ln\frac{q+\frac12}{q-\frac12}\quad\Rightarrow\quad u=\frac{\hbar\omega}{2}\coth\frac{\hbar\omega}{2kT}
$$

**Presión.** Como $s$ depende de $q=u/\hbar\omega(v)$,

$$
\frac pT=\left(\frac{\partial s}{\partial v}\right)_u=-\frac{u}{\omega T}\,\frac{d\omega}{dv}
$$

Con $d\omega/dv=-A/v$ se obtiene la ecuación de estado:

$$
p=\frac{Au}{v\,\omega}=\frac{A\hbar}{2v}\coth\frac{\hbar\omega(v)}{2kT}
$$

**Derivadas de la presión.** Se escribe $x=\hbar\omega(v)/kT$. Al derivar,

$$
\begin{aligned}\left(\frac{\partial p}{\partial T}\right)_v&=\frac{A\hbar^2\omega}{4kT^2\,v\,\operatorname{senh}^2(x/2)}\\[1ex]-v\left(\frac{\partial p}{\partial v}\right)_T&=\frac{A\hbar}{2v}\coth\frac x2-\frac{A^2\hbar^2}{4kT\,v\,\operatorname{senh}^2(x/2)}\end{aligned}
$$

**Compresibilidad isotérmica.** Es la inversa de la segunda expresión. Con
$2\operatorname{senh}\frac x2\cosh\frac x2=\operatorname{senh}x$,

$$
\kappa_T=-\frac1v\left(\frac{\partial v}{\partial p}\right)_T=\frac{4kT\,v\,\operatorname{senh}^2(x/2)}{A\hbar\left[kT\operatorname{senh}x-A\hbar\right]}
$$

**Coeficiente de expansión.** Se usa $\alpha=\kappa_T\,(\partial p/\partial
T)_v$:

$$
\alpha=\frac1v\left(\frac{\partial v}{\partial T}\right)_p=\frac{\hbar\omega}{T\left[kT\operatorname{senh}x-A\hbar\right]}
$$

**Temperaturas altas.** Cuando $kT\gg\hbar\omega$, $\operatorname{senh}x\approx
x$ y

$$
\alpha\approx\frac{\omega}{T\,(\omega-A)},\qquad\kappa_T\approx\frac{v\,\omega^2}{A\,kT\,(\omega-A)}
$$

Las dos cantidades son positivas si $\omega(v)\gt A$, que es la condición para
que el modelo sea estable a toda temperatura.

{{< /details >}}

## Problema 3

Un sistema de $N$ osciladores cuánticos independientes y localizados está en
contacto con un depósito térmico a temperatura $T$. Los niveles de energía de
cada oscilador están dados por

$$
\varepsilon_n=\hbar\omega_0\left(n+\frac12\right),\qquad n=1,3,5,\ldots
$$

Usando la formulación canónica:

- (a) Obtenga una expresión para la energía interna $u$ por oscilador en función
  de la temperatura $T$. ¿Cuál es la forma de $u$ en el límite clásico
  ($\hbar\omega_0\ll k_BT$)?
- (b) Obtenga una expresión para la entropía por oscilador en función de la
  temperatura. Represente gráficamente la entropía versus temperatura. ¿Cuál es
  la expresión de la entropía en el límite clásico?
- (c) ¿Cuál es la expresión del calor específico en el límite clásico?

{{< details "Solución" >}}

**Función de partición.** Se escribe $n=2j+1$ con $j=0,1,2,\ldots$ y
$x=\hbar\omega_0/k_BT$. Los niveles son $\hbar\omega_0\left(2j+\frac32\right)$ y
la suma es una serie geométrica:

$$
Z_1=\sum_{j=0}^\infty e^{-x(2j+3/2)}=\frac{e^{-3x/2}}{1-e^{-2x}}
$$

Los osciladores están localizados, así que $Z=Z_1^N$.

**(a) Energía interna.** Se deriva $\ln Z_1$ respecto de $\beta=1/k_BT$:

$$
u=-\frac{\partial\ln Z_1}{\partial\beta}=\hbar\omega_0\left[\frac32+\frac{2}{e^{2\hbar\omega_0/k_BT}-1}\right]
$$

Si $x\ll1$, $2/(e^{2x}-1)\approx1/x-1$, y

$$
u\approx k_BT+\frac{\hbar\omega_0}{2}\approx k_BT
$$

Es el valor de la equipartición de la energía.

**(b) Entropía.** De $s=u/T+k_B\ln Z_1$ se obtiene

$$
s=k_B\left[\frac{2x}{e^{2x}-1}-\ln\left(1-e^{-2x}\right)\right],\qquad x=\frac{\hbar\omega_0}{k_BT}
$$

La entropía tiende a cero cuando $T\to0$, como pide la tercera ley, y crece
siempre con la temperatura.

{{< img src="entropia.png" alt="Gráfica de la entropía por oscilador, dividida entre la constante de Boltzmann, en función de la temperatura. Vale casi cero a temperaturas bajas y luego crece como un logaritmo. Una línea punteada muestra el límite clásico, que se junta con la curva a temperaturas altas." >}}

En el límite clásico $2x/(e^{2x}-1)\to1$ y $1-e^{-2x}\approx2x$:

$$
s\approx k_B\left[1+\ln\frac{k_BT}{2\hbar\omega_0}\right]
$$

**(c) Calor específico.** Al derivar la energía,

$$
c=\frac{du}{dT}=k_B\,\frac{(2x)^2\,e^{2x}}{(e^{2x}-1)^2}
$$

En el límite clásico, $c\to k_B$ por oscilador, y el sistema completo tiene
$C=Nk_B$.

{{< /details >}}
