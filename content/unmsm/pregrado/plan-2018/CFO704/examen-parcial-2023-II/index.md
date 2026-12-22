---
title: "Física Estadística: examen parcial 2023-II"
layout: "exam"
exam: "Examen parcial"
semester: "2023-II"
author: "jesus-felix-sanchez-ortiz"
original: "https://drive.google.com/file/d/15jhyP_6yzNbAUUNTLn83MISBqZqo4y4n/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 2 horas. El examen es de teoría. Cada solución da la idea central y la
deducción corta; en el examen conviene desarrollarla más.

## Problema 1

Explique los orígenes de la teoría unificada de la termodinámica (teoría clásica
del calor) y la mecánica estadística (teoría atomista).

{{< details "Solución" >}}

La termodinámica nació del estudio de las máquinas térmicas. Carnot (1824)
encontró el límite de su eficiencia, Joule midió el equivalente mecánico del
calor, y Clausius y Kelvin formularon la primera y la segunda ley. Clausius
introdujo la entropía en 1865. Esta teoría relaciona cantidades macroscópicas y
no dice nada sobre la constitución de la materia.

La teoría atomista partió del otro extremo. Bernoulli explicó en 1738 la presión
de un gas por los choques de sus partículas. Maxwell (1860) encontró la
distribución de velocidades y Boltzmann la generalizó y estudió cómo un gas
llega al equilibrio.

La unión de ambas está en la relación de Boltzmann,

$$S=k_B\ln\Omega,$$

que escribe una cantidad termodinámica, $S$, como el conteo de los estados
microscópicos, $\Omega$. Gibbs (1902) le dio su forma general con las
colectividades. Las leyes de la termodinámica quedan así como resultados
estadísticos, válidos cuando el número de partículas es muy grande. El
movimiento browniano, explicado por Einstein en 1905 y medido por Perrin, dio la
prueba experimental de los átomos.

{{< /details >}}

## Problema 2

Explique los fundamentos de la teoría de las probabilidades y su aplicación como
herramienta matemática de la mecánica estadística.

{{< details "Solución" >}}

Un experimento tiene un espacio muestral de resultados excluyentes $i$, cada uno
con una probabilidad $p_i$ que cumple

$$p_i\ge0,\qquad \sum_i p_i=1.$$

De aquí salen las reglas de uso diario:

- para sucesos excluyentes, $P(A\cup B)=P(A)+P(B)$;
- para sucesos independientes, $P(A\cap B)=P(A)\,P(B)$;
- el valor medio es $\langle x\rangle=\sum_i p_i x_i$;
- la varianza es $\sigma^2=\langle x^2\rangle-\langle x\rangle^2$.

Con una variable continua, las sumas pasan a integrales con una densidad $p(x)$.

En mecánica estadística, los resultados son los microestados. No se puede seguir
a $10^{23}$ partículas, pero sí asignar una probabilidad a cada microestado y
calcular promedios, que son las cantidades que se miden.

La predicción es precisa por el tamaño del sistema. Si $X$ es la suma de $N$
variables independientes, $\langle X\rangle\propto N$ y $\sigma_X\propto\sqrt
N$, de modo que

$$\frac{\sigma_X}{\langle X\rangle}\propto\frac1{\sqrt N}.$$

Para $N\sim10^{23}$ las fluctuaciones relativas son del orden de $10^{-11}$ o
$10^{-12}$.

{{< /details >}}

## Problema 3

Deduzca la distribución de Maxwell-Boltzmann. Señale su importancia y sus
aplicaciones.

{{< details "Solución" >}}

Se reparten $N$ partículas entre niveles de energía $\varepsilon_i$ con
degeneración $g_i$. El número de maneras de tener $n_i$ partículas en cada
nivel, con partículas distinguibles, es

$$W=N!\prod_i\frac{g_i^{n_i}}{n_i!}.$$

El equilibrio es la distribución que hace máximo $\ln W$ con dos condiciones:

$$\sum_i n_i=N,\qquad \sum_i n_i\varepsilon_i=E.$$

Con la aproximación de Stirling y los multiplicadores $\alpha$ y $\beta$,

$$
\frac{\partial}{\partial n_i}\left[\ln W-\alpha\sum_j n_j-\beta\sum_j n_j\varepsilon_j\right]
=\ln\frac{g_i}{n_i}-\alpha-\beta\varepsilon_i=0.
$$

Por lo tanto,

$$
n_i=N\,\frac{g_i\,e^{-\beta\varepsilon_i}}{\sum_j g_j\,e^{-\beta\varepsilon_j}},
\qquad \beta=\frac1{k_BT}.
$$

El valor de $\beta$ se obtiene al comparar con el gas ideal, donde
$E=\frac32Nk_BT$.

Para un gas, $\varepsilon=\frac12mv^2$ y el número de estados con rapidez entre
$v$ y $v+dv$ es proporcional a $4\pi v^2\,dv$. Al normalizar queda

$$f(v)=4\pi\left(\frac{m}{2\pi k_BT}\right)^{3/2}v^2\,e^{-mv^2/2k_BT}.$$

Su importancia está en que une la temperatura con el movimiento de las
moléculas. De ella salen las rapideces características,

$$
v_p=\sqrt{\frac{2k_BT}{m}},\qquad
\langle v\rangle=\sqrt{\frac{8k_BT}{\pi m}},\qquad
v_{\text{rms}}=\sqrt{\frac{3k_BT}{m}}.
$$

Se aplica a la presión y la efusión de gases, a la velocidad de las reacciones
químicas, al ensanchamiento Doppler de las líneas espectrales, a los
semiconductores no degenerados y al escape de gases de una atmósfera. Deja de
valer cuando la longitud de onda térmica se acerca a la distancia entre
partículas; ahí hacen falta las estadísticas cuánticas.

{{< /details >}}

## Problema 4

¿Qué se entiende por teoría de colectividades en la Física Estadística Clásica?
Explique qué son los macroestados y los microestados.

{{< details "Solución" >}}

Una colectividad es un conjunto imaginario de muchas copias del sistema, todas
con las mismas condiciones macroscópicas y cada una en un microestado posible.
En lugar de seguir un sistema en el tiempo, se promedia sobre las copias en un
mismo instante. La hipótesis ergódica afirma que ambos promedios coinciden en el
equilibrio.

En la mecánica clásica, las copias son una nube de puntos en el espacio de fases
con densidad $\rho(q,p)$, y

$$
\langle A\rangle=\frac{\int A(q,p)\,\rho(q,p)\,d^{3N}q\,d^{3N}p}
{\int \rho(q,p)\,d^{3N}q\,d^{3N}p}.
$$

El teorema de Liouville dice que $\rho$ es constante a lo largo del movimiento.
Si $\rho$ depende solo de la energía, la colectividad es estacionaria y describe
el equilibrio.

- **Microestado:** la descripción completa. En mecánica clásica son las $3N$
  coordenadas y los $3N$ momentos; en mecánica cuántica, el estado cuántico del
  sistema.
- **Macroestado:** la descripción con pocas variables, como $(E,V,N)$ o
  $(T,V,N)$.

A un macroestado le corresponden muchos microestados. Por ejemplo, con cuatro
monedas, el macroestado "dos caras" tiene $\binom42=6$ microestados y "cuatro
caras" tiene uno.

{{< /details >}}

## Problema 5

Enuncie y explique los postulados fundamentales del colectivo microcanónico.

{{< details "Solución" >}}

El colectivo microcanónico describe un sistema aislado, con $E$, $V$ y $N$
fijos.

1. **Igual probabilidad a priori.** En el equilibrio, todos los microestados
   compatibles con $(E,V,N)$ tienen la misma probabilidad:

   $$P_r=\begin{cases}\dfrac1{\Omega(E,V,N)}, & E\le E_r\le E+\delta E,\\[2mm] 0, & \text{en otro caso.}\end{cases}$$

2. **Entropía.** La conexión con la termodinámica es
   $S(E,V,N)=k_B\ln\Omega(E,V,N)$.

3. **Equilibrio.** Si se quita una restricción interna, el sistema pasa al
   macroestado con mayor $\Omega$, es decir, con mayor entropía.

El primer postulado no se deduce de la mecánica. Se acepta porque no hay razón
para preferir un microestado sobre otro y porque sus resultados coinciden con
los experimentos. El intervalo $\delta E$ es pequeño frente a $E$; su valor
exacto no cambia la entropía por partícula cuando $N$ es grande.

{{< /details >}}

## Problema 6

Haga el análisis matemático del equilibrio termodinámico mutuo entre dos
sistemas en la colectividad microcanónica. Desarrolle solo dos de los tres
casos. La pared que los separa es diatérmica y:

1. rígida e impermeable;
2. móvil e impermeable;
3. móvil y permeable al paso de partículas.

{{< details "Solución" >}}

Aquí se resuelven los tres. Los sistemas 1 y 2 forman juntos un sistema aislado:

$$E_1+E_2=E,\qquad V_1+V_2=V,\qquad N_1+N_2=N.$$

El número de microestados del conjunto es $\Omega=\Omega_1\,\Omega_2$, por lo
que $S=S_1+S_2$. El equilibrio es el máximo de $S$. Se usa

$$dS=\frac1T\,dE+\frac pT\,dV-\frac\mu T\,dN.$$

**1.** Solo se intercambia energía, con $dE_2=-dE_1$:

$$
dS=\left(\frac{\partial S_1}{\partial E_1}-\frac{\partial S_2}{\partial E_2}\right)dE_1
=\left(\frac1{T_1}-\frac1{T_2}\right)dE_1=0.
$$

La condición es $T_1=T_2$. En términos del conteo,
$\beta=\partial\ln\Omega/\partial E=1/k_BT$ es igual en ambos sistemas. Fuera
del equilibrio $dS>0$: si $T_1<T_2$, entonces $dE_1>0$ y la energía pasa del
sistema caliente al frío.

**2.** También cambia el volumen, con $dV_2=-dV_1$:

$$dS=\left(\frac1{T_1}-\frac1{T_2}\right)dE_1+\left(\frac{p_1}{T_1}-\frac{p_2}{T_2}\right)dV_1=0.$$

Las variaciones $dE_1$ y $dV_1$ son independientes, así que cada paréntesis se
anula: $T_1=T_2$ y $p_1=p_2$. Hay equilibrio térmico y mecánico.

**3.** Además pasan partículas, con $dN_2=-dN_1$. Se agrega el término

$$-\left(\frac{\mu_1}{T_1}-\frac{\mu_2}{T_2}\right)dN_1,$$

y las condiciones son $T_1=T_2$, $p_1=p_2$ y $\mu_1=\mu_2$. Si las temperaturas
ya son iguales y $\mu_1>\mu_2$, la condición $dS>0$ exige $dN_1<0$: las
partículas van del potencial químico mayor al menor.

{{< /details >}}

## Problema 7

Defina la entropía $S$ según Boltzmann. Explique su importancia e
interpretación.

{{< details "Solución" >}}

$$S=k_B\ln\Omega(E,V,N),\qquad k_B=1{,}38\times10^{-23}\ \text{J/K},$$

donde $\Omega$ es el número de microestados del macroestado $(E,V,N)$.

**Por qué un logaritmo.** Para dos sistemas independientes los microestados se
multiplican, $\Omega=\Omega_1\Omega_2$, y la entropía debe sumarse. El logaritmo
es la función continua que cumple $f(xy)=f(x)+f(y)$.

**Importancia.** Lleva del conteo microscópico a toda la termodinámica:

$$
\frac1T=\left(\frac{\partial S}{\partial E}\right)_{V,N},\qquad
\frac pT=\left(\frac{\partial S}{\partial V}\right)_{E,N},\qquad
\frac\mu T=-\left(\frac{\partial S}{\partial N}\right)_{E,V}.
$$

**Interpretación.** La entropía mide cuántos microestados son compatibles con lo
que se sabe del sistema; es la información que falta para conocer su
microestado. La segunda ley pasa a ser un enunciado de probabilidad: un sistema
aislado evoluciona hacia el macroestado con más microestados. Si el estado
fundamental no es degenerado, $\Omega=1$ y $S=0$ en $T=0$, que es la tercera
ley.

{{< /details >}}

## Problema 8

Colectividad canónica: equilibrio de un sistema con un baño térmico. Desarrolle
solo dos de las siguientes partes:

1. la probabilidad $P(E_r)$ del subsistema en contacto con un baño térmico;
2. la función de partición $Z(T,V,N)$;
3. la energía media $\langle E\rangle$;
4. la varianza de la energía.

{{< details "Solución" >}}

Aquí se resuelven las cuatro.

**1.** El sistema y el baño forman un conjunto aislado de energía $E_0$. Si el
sistema está en el microestado $r$, el baño tiene energía $E_0-E_r$ y

$$P_r\propto\Omega_B(E_0-E_r).$$

Como $E_r\ll E_0$, se desarrolla el logaritmo hasta el primer orden:

$$
\ln\Omega_B(E_0-E_r)\approx\ln\Omega_B(E_0)-\beta E_r,\qquad
\beta=\frac{\partial\ln\Omega_B}{\partial E}=\frac1{k_BT}.
$$

Por lo tanto, $P_r=C\,e^{-\beta E_r}$. Si el nivel $E_r$ tiene degeneración
$g(E_r)$, entonces $P(E_r)=C\,g(E_r)\,e^{-\beta E_r}$.

**2.** La condición $\sum_rP_r=1$ da $C=1/Z$, con

$$Z(T,V,N)=\sum_r e^{-\beta E_r}=\sum_{E_r}g(E_r)\,e^{-\beta E_r}.$$

La dependencia en $V$ y $N$ entra por los niveles $E_r(V,N)$.

**3.** La energía media es

$$
\langle E\rangle=\frac1Z\sum_rE_r\,e^{-\beta E_r}
=-\frac1Z\frac{\partial Z}{\partial\beta}=-\frac{\partial\ln Z}{\partial\beta}.
$$

**4.** De $\langle E^2\rangle=\dfrac1Z\dfrac{\partial^2Z}{\partial\beta^2}$ se
obtiene

$$
\sigma_E^2=\langle E^2\rangle-\langle E\rangle^2
=\frac{\partial^2\ln Z}{\partial\beta^2}
=-\frac{\partial\langle E\rangle}{\partial\beta}=k_BT^2C_V.
$$

Como $C_V\propto N$ y $\langle E\rangle\propto N$, la fluctuación relativa
$\sigma_E/\langle E\rangle$ disminuye como $1/\sqrt N$.

{{< /details >}}

## Problema 9

1. Deduzca la energía libre de Helmholtz $F(T,V,N)$ y algunas propiedades
   termodinámicas.
2. Explique la equivalencia entre las colectividades microcanónica y canónica.

{{< details "Solución" >}}

**1.** La entropía de Gibbs con $P_r=e^{-\beta E_r}/Z$ es

$$
S=-k_B\sum_rP_r\ln P_r=k_B\beta\langle E\rangle+k_B\ln Z
=\frac{\langle E\rangle}T+k_B\ln Z.
$$

Como $F=\langle E\rangle-TS$,

$$F(T,V,N)=-k_BT\ln Z(T,V,N).$$

De $dF=-S\,dT-p\,dV+\mu\,dN$ salen

$$
S=-\left(\frac{\partial F}{\partial T}\right)_{V,N},\qquad
p=-\left(\frac{\partial F}{\partial V}\right)_{T,N},\qquad
\mu=\left(\frac{\partial F}{\partial N}\right)_{T,V},
$$

y también $C_V=-T\,(\partial^2F/\partial T^2)_{V,N}$.

**2.** La probabilidad de que el sistema tenga energía $E$ es

$$P(E)\propto\Omega(E)\,e^{-\beta E}=e^{-\beta\,(E-TS(E))}.$$

El factor $\Omega(E)$ crece muy rápido y $e^{-\beta E}$ decrece muy rápido, así
que el producto tiene un máximo agudo en $E^\ast$, donde $\partial S/\partial
E=1/T$. Ese es el mismo valor de la energía que da la colectividad
microcanónica. El ancho del máximo es $\sqrt{k_BT^2C_V}$ y su ancho relativo es
del orden de $1/\sqrt N$. Al sumar alrededor del máximo,

$$Z\approx e^{-\beta\,(E^\ast-TS(E^\ast))}\sqrt{2\pi k_BT^2C_V}\,\frac1{\delta E}.$$

En $\ln Z$, el término que viene de la exponencial es de orden $N$ y el que
viene de los demás factores es de orden $\ln N$. En el límite de $N$ grande
queda $F=E^\ast-TS(E^\ast)$, y ambas colectividades dan las mismas propiedades
termodinámicas. La diferencia es qué se fija: $E$ en la microcanónica y $T$ en
la canónica. El
[problema 2 del examen final 2022-I](../examen-final-2022-i/#problema-2) también
usa la colectividad canónica.

{{< /details >}}
