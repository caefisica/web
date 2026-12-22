---
title: "Termodinámica: examen parcial 2021-II (Castillo)"
layout: "exam"
exam: "Examen parcial (Castillo)"
semester: "2021-II"
author: "carlos-gilmer-castillo-correa"
original: "https://drive.google.com/file/d/16v2VuwzXKi7eJjb8ceK1yPFbo5qq_RfY/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Considere que la energía libre de Gibbs está dada por la siguiente ecuación

$$
G=-kTN\ln\left(\frac{aT^{5/2}}{P}\right)
$$

donde $a$ es una constante (cuyas dimensiones hacen que el argumento del
logaritmo sea adimensional) y $k$ es la constante de Boltzmann. Calcule

- (a) la entropía,
- (b) la capacidad calorífica a presión constante $c_P$,
- (c) la conexión entre $V$, $P$, $N$ y $T$, la cual es llamada "ecuación de
  estado", y
- (d) la energía interna promedio ($U$).

{{< details "Solución" >}}

Se parte de $dG=-S\,dT+V\,dP+\mu\,dN$.

**(a) Entropía.** Es la derivada respecto de la temperatura:

$$
S=-\left(\frac{\partial G}{\partial T}\right)_{P,N}=Nk\left[\ln\left(\frac{aT^{5/2}}{P}\right)+\frac52\right]
$$

**(b) Capacidad calorífica.** Se deriva la entropía a presión constante:

$$
C_P=T\left(\frac{\partial S}{\partial T}\right)_{P,N}=\frac52Nk
$$

Por partícula, $c_P=\frac52k$.

**(c) Ecuación de estado.** El volumen es la derivada respecto de la presión:

$$
V=\left(\frac{\partial G}{\partial P}\right)_{T,N}=\frac{NkT}{P}\quad\Rightarrow\quad PV=NkT
$$

Es la ecuación del gas ideal.

**(d) Energía interna.** De $G=U-TS+PV$ se despeja

$$
U=G+TS-PV=\frac52NkT-NkT=\frac32NkT
$$

El sistema es un gas ideal monoatómico.

{{< /details >}}

## Problema 2

En su libro clásico sobre termodinámica, Herbert Callen usó la siguiente
derivada parcial como ejemplo.

$$
\left(\frac{\partial P}{\partial U}\right)_{G,N}
$$

Sin embargo, no completó la derivación. Su tarea es reducir esta derivada
parcial en función de $\beta$, $\kappa_T$, $c_P$ y $c_V$ y, por supuesto,
cualquiera de las primeras derivadas de $T$, $S$, $P$, $V$, $\mu$ o $N$.

{{< details "Solución" >}}

Se usa $c_P$ como capacidad por partícula, y los coeficientes

$$
\beta=\frac1V\left(\frac{\partial V}{\partial T}\right)_{P,N},\qquad\kappa_T=-\frac1V\left(\frac{\partial V}{\partial P}\right)_{T,N}
$$

Con $N$ fijo, la condición $dG=-S\,dT+V\,dP=0$ da el cambio de temperatura:

$$
dT=\frac VS\,dP
$$

Los cambios de entropía y de volumen, con la relación de Maxwell $(\partial
S/\partial P)_T=-V\beta$, son

$$
\begin{aligned}dS&=\frac{Nc_P}{T}\,dT-V\beta\,dP\\[1ex]dV&=V\beta\,dT-V\kappa_T\,dP\end{aligned}
$$

Se reemplazan en $dU=T\,dS-P\,dV$, junto con $dT$:

$$
dU=\left[\frac{Nc_PV}{S}-TV\beta-\frac{PV^2\beta}{S}+PV\kappa_T\right]dP
$$

La derivada pedida es la inversa del corchete:

$$
\left(\frac{\partial P}{\partial U}\right)_{G,N}=\frac{S}{V\left[Nc_P-\beta\,(TS+PV)+PS\kappa_T\right]}
$$

No hace falta $c_V$. Si se quiere usar, se reemplaza
$Nc_P=Nc_V+TV\beta^2/\kappa_T$.

**Comprobación.** En el gas ideal monoatómico $\beta=1/T$, $\kappa_T=1/P$ y
$c_P=\frac52k$. La fórmula da $2S/(3NkV)$. Es lo mismo que se obtiene de
$dU=\frac32Nk\,dT$ con $dT=(V/S)\,dP$.

{{< /details >}}

## Problema 3

Un material es calentado desde la temperatura $T_i$ hasta una temperatura $T_f$,
poniéndolo en contacto con una serie de $N$ depósitos a temperaturas $T_i+\Delta
T$, $T_i+2\Delta T$, $T_i+3\Delta T$, …, $T_i+N\Delta T=T_f$. Suponiendo que la
capacidad calorífica del material, $C$, es independiente de la temperatura,
calcule el cambio de entropía total del sistema, material más depósito. ¿Cuál es
el cambio de entropía en el límite $N\to\infty$ para $T_i-T_f$ fijo?

{{< details "Solución" >}}

**Material.** Su entropía depende solo de los estados inicial y final:

$$
\Delta S_{\text{mat}}=\int_{T_i}^{T_f}\frac{C\,dT}{T}=C\ln\frac{T_f}{T_i}
$$

**Depósitos.** El depósito número $j$ está a $T_i+j\Delta T$ y entrega el calor
$C\Delta T$. En total

$$
\Delta S_{\text{dep}}=-\sum_{j=1}^{N}\frac{C\,\Delta T}{T_i+j\,\Delta T}
$$

**Total.** Con $\Delta T=(T_f-T_i)/N$,

$$
\Delta S=C\left[\ln\frac{T_f}{T_i}-\sum_{j=1}^{N}\frac{\Delta T}{T_i+j\,\Delta T}\right]
$$

La suma es el área de $N$ rectángulos que quedan debajo de la curva $1/T$, así
que es menor que el logaritmo y $\Delta S\gt0$. El calentamiento es
irreversible.

**Límite.** Cuando $N\to\infty$ la suma se convierte en la integral de $dT/T$,
que vale $\ln(T_f/T_i)$. Entonces

$$
\lim_{N\to\infty}\Delta S=0
$$

El proceso se vuelve reversible. Para $N$ grande el cambio decrece como $1/N$:

$$
\Delta S\approx\frac{C\,(T_f-T_i)^2}{2N\,T_iT_f}
$$

{{< /details >}}

## Problema 4

A partir del proceso termodinámico $ABCDA$ mostrado en la figura 01, deduzca que
el cambio del calor latente en función de la temperatura puede ser calculado
mediante la ecuación (1)

$$
C_{P_2}-C_{P_1}=\frac{dL}{dT}-\frac LT\qquad(1)
$$

A partir de la ecuación (1), demuestre que

$$
\frac{dL}{dT}=C_{P_2}-C_{P_1}+L\left[\frac1T-\frac{V_2\beta_{P_2}-V_1\beta_{P_1}}{V_2-V_1}\right]
$$

donde $\beta_{P_1}$ y $\beta_{P_2}$ son coeficientes de dilatación térmica de la
fase 1 y 2 respectivamente.

{{< img src="calor-latente.png" alt="Figura 01. Diagrama P-V con dos isotermas próximas. La inferior tiene el tramo horizontal AD, de volumen V1 a V2, con calor latente L. La superior tiene el tramo BC, con calor latente L más dL. Los tramos AB y CD van por el borde de la zona de líquido y gas." >}}

- $L$: calor latente.
- $C_{P_1}$: capacidad calorífica del líquido en equilibrio con el vapor.
- $C_{P_2}$: capacidad calorífica del vapor en equilibrio con el líquido.

**Nota:** el enunciado usa los mismos símbolos para dos cantidades. En la
ecuación (1) son capacidades a lo largo de la curva de equilibrio, donde la
presión cambia con la temperatura. En la segunda ecuación son capacidades a
presión constante. En la solución, las primeras se escriben $C_1$ y $C_2$.

{{< details "Solución" >}}

**Ecuación (1).** La isoterma inferior está a $T$ y la superior a $T+dT$. El
calor absorbido en cada tramo del ciclo es

- $AB$, líquido en equilibrio con el vapor: $C_1\,dT$.
- $BC$, vaporización a $T+dT$: $L+dL$.
- $CD$, vapor en equilibrio con el líquido: $-C_2\,dT$.
- $DA$, condensación a $T$: $-L$.

En un ciclo la energía interna no cambia, y el calor neto es igual al trabajo,
que es el área encerrada:

$$
C_1\,dT+dL-C_2\,dT=(V_2-V_1)\,dP
$$

El ciclo es un ciclo de Carnot entre $T+dT$ y $T$. Su trabajo es también
$L\,dT/T$, lo que equivale a la ecuación de Clapeyron:

$$
\frac{dP}{dT}=\frac{L}{T\,(V_2-V_1)}
$$

Al reemplazar y dividir entre $dT$ se obtiene la ecuación (1):

$$
C_2-C_1=\frac{dL}{dT}-\frac LT
$$

**Segunda ecuación.** Para cada fase, la entropía es función de $T$ y $P$:

$$
dS=\frac{C_P}{T}\,dT-V\beta_P\,dP
$$

A lo largo de la curva de equilibrio, $C=T\,dS/dT$, y con la ecuación de
Clapeyron

$$
C=C_P-TV\beta_P\frac{dP}{dT}=C_P-\frac{V\beta_P\,L}{V_2-V_1}
$$

La diferencia entre las dos fases es

$$
C_2-C_1=C_{P_2}-C_{P_1}-L\,\frac{V_2\beta_{P_2}-V_1\beta_{P_1}}{V_2-V_1}
$$

Se reemplaza en la ecuación (1) y se despeja $dL/dT$:

$$
\frac{dL}{dT}=C_{P_2}-C_{P_1}+L\left[\frac1T-\frac{V_2\beta_{P_2}-V_1\beta_{P_1}}{V_2-V_1}\right]
$$

{{< /details >}}

## Problema 5

Una sal paramagnética se magnetiza de forma isotérmica y reversible mediante un
campo magnético aplicado cuyo valor se incrementa desde cero hasta un valor
final $B$. La susceptibilidad magnética del material obedece la ley de Curie
$\chi_m=C/T$.

(a) Demuestre que el calor liberado en la magnetización es

$$
Q=-\frac{CVB^2}{2T\mu_0}
$$

(b) La sal paramagnética del inciso anterior se desmagnetiza adiabáticamente y
de forma reversible desde un estado inicial $(T_0,B_0)$ a un estado final
$(T_f,0)$. La energía interna es $U=\alpha T^4$, donde $\alpha$ es una
constante. Demuestre que

$$
T_f^3=T_0^3-\frac{3CVB_0^2}{8\alpha\mu_0T_0^2}
$$

Sugerencia: una forma natural de abordar este problema es escribir $T=T(S,B)$.
Si bien el problema se puede resolver de esta manera, implica una integral muy
desagradable. En su lugar, escriba $T=T(S,M)$ y considere que $M$ tiende a cero
al final de la desmagnetización.

{{< details "Solución" >}}

Como $\chi_m\ll1$, la magnetización es

$$
M=\chi_m\frac{B}{\mu_0}=\frac{CB}{\mu_0T}
$$

El trabajo hecho sobre la sal al magnetizarla es $VB\,dM$, y la primera ley
queda

$$
dU=T\,dS+VB\,dM
$$

**(a) Magnetización isotérmica.** La energía $U=\alpha T^4$ depende solo de la
temperatura, así que $dU=0$ y

$$
Q=-V\int B\,dM=-\frac{CV}{\mu_0T}\int_0^BB'\,dB'=-\frac{CVB^2}{2\mu_0T}
$$

El signo negativo indica que la sal entrega calor. El resultado no depende de la
forma de $U$: la relación de Maxwell $(\partial S/\partial B)_T=V(\partial
M/\partial T)_B$ da la misma integral.

**(b) Desmagnetización adiabática.** Ahora $dS=0$. Se escribe el campo en
función de $M$, $B=\mu_0TM/C$:

$$
4\alpha T^3\,dT=VB\,dM=\frac{\mu_0V}{C}\,T\,M\,dM
$$

Se divide entre $T$ y se integra desde $(T_0,M_0)$ hasta $(T_f,0)$:

$$
\frac{4\alpha}{3}\left(T_f^3-T_0^3\right)=-\frac{\mu_0V}{2C}\,M_0^2
$$

La magnetización inicial es $M_0=CB_0/(\mu_0T_0)$. Por lo tanto

$$
T_f^3=T_0^3-\frac{3CVB_0^2}{8\alpha\mu_0T_0^2}
$$

La temperatura final es menor que la inicial. Es el enfriamiento por
desmagnetización adiabática.

{{< /details >}}
