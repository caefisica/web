---
title: "Física Estadística: examen final 2023-I"
layout: "exam"
exam: "Examen final"
semester: "2023-I"
author: "robert-mikhail-guzman-arellano"
original: "https://drive.google.com/file/d/166gHRSxl4-XVaOTEB2D3hN8Oyi7twiN6/view"
date: 2026-12-22
draft: false
math: true
---

El examen evalúa el conocimiento de los conceptos básicos y la relación entre
ellos. Se revisa el desarrollo de todas las preguntas: muestre la lógica que
siguió y resalte la respuesta. Use unidades MKS y no olvide las unidades ni el
signo. En los desarrollos algebraicos, detalle los símbolos que usa.

## Problema 1

Verdadero o falso:

1. La expansión de Sommerfeld es una técnica que se usa en sistemas bosónicos a
   bajas temperaturas.
2. El potencial químico de un gas de fotones es cero.
3. La estadística de Bose-Einstein se usa para fotones.
4. Si la longitud de onda térmica $\left(\lambda_T=\sqrt{h^2/2\pi mk_BT}\right)$
   y la concentración de partículas ($\rho=N/V$) presentan la relación
   $\lambda_T^3\rho<1$, entonces nos encontramos cerca del límite clásico para
   los gases fermiónicos o bosónicos.
5. Si la energía del sistema se puede escribir como
   $E_j=\sum_i\varepsilon_i\,n_{ij}$, donde $j$ está asociado al microestado del
   sistema e $i$ a los niveles, entonces el microestado $j$ está caracterizado
   por la ocupación de todos sus niveles, $\{n\}_j$.

{{< details "Solución" >}}

**1.** Falso. Se usa con fermiones. Aprovecha que, a baja temperatura, la
derivada de la distribución de Fermi-Dirac es un pico angosto alrededor de
$\mu$. La distribución de Bose-Einstein no tiene ese escalón.

**2.** Verdadero. El número de fotones no se conserva. En el equilibrio $F$ es
mínima respecto de $N$, y $\mu=(\partial F/\partial N)_{T,V}=0$.

**3.** Verdadero. Los fotones tienen espín 1 y son bosones.

**4.** Verdadero, si se lee como criterio aproximado. La primera corrección al
gas clásico es proporcional a $\lambda_T^3\rho$, así que el límite clásico
estricto pide $\lambda_T^3\rho\ll1$.

**5.** Verdadero. Con partículas idénticas que no interactúan, dar el número de
partículas en cada nivel (contando por separado cada estado de una partícula)
define por completo el microestado.

{{< /details >}}

## Problema 2

**Límite clásico.** Los gases A y B están en recipientes diferentes. Sus
partículas tienen espín $\sigma$ y masa $m$, con $\sigma_A=2\sigma_B=\sigma$ y
$3m_A=m_B=m$. Ambos tienen la misma concentración, $\rho=N_A/V_A=N_B/V_B$, y la
misma temperatura, $T_A=T_B$. Si $\sigma=2$, ¿cuál tiene mayor calor específico
$c_v=\dfrac1N\left(\dfrac{\partial E}{\partial T}\right)_V$?

Sugerencia: en el límite clásico

$$E=\frac32Nk_BT\left(1\pm\frac{\rho\lambda_T^3}{4(2\sigma+1)\sqrt2}\right),$$

con el signo $+$ para fermiones y el signo $-$ para bosones.

{{< details "Solución" >}}

Los espines son $\sigma_A=2$ y $\sigma_B=1$. Son enteros, así que ambos gases
son de bosones y se usa el signo $-$.

Como $\lambda_T^3\propto T^{-3/2}$, el término de corrección de la energía
depende de $T$ como $T\cdot T^{-3/2}=T^{-1/2}$. Al derivar aparece un factor
$-\frac12$ que cambia su signo:

$$c_v=\frac32k_B\left[1+\frac{\rho\lambda_T^3}{8\sqrt2\,(2\sigma+1)}\right].$$

El calor específico es mayor que el clásico, y es mayor para el gas con el
cociente $\lambda_T^3/(2\sigma+1)$ más grande. Como $\lambda_T\propto m^{-1/2}$
y $m_B=3m_A$,

$$\lambda_A^3=3^{3/2}\,\lambda_B^3=3\sqrt3\,\lambda_B^3.$$

Entonces

$$
\frac{\lambda_A^3/(2\sigma_A+1)}{\lambda_B^3/(2\sigma_B+1)}
=\frac{3\sqrt3/5}{1/3}=\frac{9\sqrt3}5\approx3{,}12.
$$

**El gas A tiene mayor calor específico.** Su masa menor pesa más que su
degeneración de espín mayor.

{{< /details >}}

## Problema 3

**Fermiones a baja temperatura.** Se obtiene un gas de electrones en dos
dimensiones al juntar las superficies de dos semiconductores diferentes. El gas
está en la unión, de área $A$. Considere que las partículas son libres
($\varepsilon=\hbar^2k^2/2m$) y que la densidad de estados es

$$g_k=\frac{dN_\varepsilon}{dk}=\frac{(2\sigma+1)Ak}{2\pi},$$

donde $k$ es la magnitud de $\vec k=(k_x,k_y)$. Obtenga:

1. $g_\varepsilon=dN_\varepsilon/d\varepsilon$;
2. el potencial químico $\mu$ en $T=0$;
3. el potencial químico $\mu$ a una temperatura ligeramente mayor que cero;
4. la energía del gas a una temperatura ligeramente mayor que cero.

Sugerencia: use la expansión de Sommerfeld.

{{< svg src="gas-bidimensional.typ" alt="Dos semiconductores unidos por una superficie de área A, donde se encuentra el gas de electrones" >}}

{{< details "Solución" >}}

**1.** De $\varepsilon=\hbar^2k^2/2m$ se tiene $d\varepsilon=\hbar^2k\,dk/m$, y

$$
g_\varepsilon=g_k\,\frac{dk}{d\varepsilon}
=\frac{(2\sigma+1)Ak}{2\pi}\,\frac m{\hbar^2k}
=\frac{(2\sigma+1)Am}{2\pi\hbar^2}\equiv g.
$$

No depende de la energía. Para electrones, $\sigma=\frac12$ y $g=Am/\pi\hbar^2$.

**2.** En $T=0$ se llenan todos los estados hasta $\mu_0=\varepsilon_F$:

$$
N=\int_0^{\varepsilon_F}g\,d\varepsilon=g\,\varepsilon_F
\quad\Rightarrow\quad
\mu_0=\varepsilon_F=\frac Ng=\frac{\pi\hbar^2N}{Am}.
$$

**3.** La expansión de Sommerfeld es

$$
\int_0^\infty\frac{h(\varepsilon)\,d\varepsilon}{e^{\beta(\varepsilon-\mu)}+1}
=\int_0^\mu h(\varepsilon)\,d\varepsilon+\frac{\pi^2}6(k_BT)^2\,h'(\mu)+\cdots
$$

Para el número de partículas $h=g$ es constante y $h'=0$. Las derivadas
superiores también son cero, por lo que $N=g\mu$ y

$$\mu\approx\varepsilon_F$$

a todo orden en potencias de $T$. La integral se puede hacer exacta:

$$
N=g\,k_BT\ln\left(1+e^{\mu/k_BT}\right)
\quad\Rightarrow\quad
\mu=k_BT\ln\left(e^{\varepsilon_F/k_BT}-1\right)
\approx\varepsilon_F-k_BT\,e^{-\varepsilon_F/k_BT}.
$$

La corrección es exponencialmente pequeña. Por eso no aparece en la expansión.

**4.** Para la energía $h=g\,\varepsilon$ y $h'=g$:

$$E=\frac{g\mu^2}2+\frac{\pi^2}6\,g\,(k_BT)^2.$$

Con $\mu=\varepsilon_F$ y $g=N/\varepsilon_F$,

$$E=\frac{N\varepsilon_F}2\left[1+\frac{\pi^2}3\left(\frac{k_BT}{\varepsilon_F}\right)^2\right].$$

La capacidad calorífica es lineal en $T$:
$C=\dfrac{\pi^2}3\,\dfrac{Nk_B^2T}{\varepsilon_F}$.

{{< /details >}}

## Problema 4

**Ensemble gran canónico.** El gran potencial para bosones que no interactúan es

$$\Psi=\frac1\beta\sum_j\ln\left(1-e^{\beta(\mu-\varepsilon_j)}\right),$$

donde $\mu$ es el potencial químico y $\varepsilon_j$ es la energía del nivel
$j$. Para un gas de fotones, obtenga la relación entre la entropía, la energía y
la temperatura.

Sugerencia: escriba la energía con la distribución de Bose y luego busque la
energía en medio del cálculo de la entropía.

{{< details "Solución" >}}

Para fotones $\mu=0$. La energía es

$$E=\sum_j\frac{\varepsilon_j}{e^{\beta\varepsilon_j}-1}.$$

La entropía es $S=-(\partial\Psi/\partial T)_V$. Con
$\Psi=k_BT\sum_j\ln(1-e^{-\varepsilon_j/k_BT})$,

$$
S=-k_B\sum_j\ln\left(1-e^{-\beta\varepsilon_j}\right) +
\frac1T\sum_j\frac{\varepsilon_j}{e^{\beta\varepsilon_j}-1}
=\frac{E-\Psi}T.
$$

Falta escribir $\Psi$ en función de $E$. En un volumen $V$, los fotones tienen
$\varepsilon=\hbar ck$ y dos polarizaciones, de modo que la densidad de estados
es $g(\varepsilon)=a\,\varepsilon^2$, con $a=V/\pi^2\hbar^3c^3$. Se integra por
partes:

$$
\Psi=k_BTa\int_0^\infty\varepsilon^2\ln\left(1-e^{-\beta\varepsilon}\right)d\varepsilon
=-\frac a3\int_0^\infty\frac{\varepsilon^3\,d\varepsilon}{e^{\beta\varepsilon}-1}
=-\frac E3.
$$

El término de borde es cero en ambos límites. Por lo tanto,

$$S=\frac{E+E/3}T=\frac43\,\frac ET.$$

Como $\Psi=-pV$, el mismo paso da la presión de radiación, $p=E/3V$.

Comprobación: con $E=bVT^4$, la relación $dE=T\,dS$ a volumen constante da
$S=\int4bVT^2\,dT=\frac43bVT^3=\frac43E/T$.

{{< /details >}}
