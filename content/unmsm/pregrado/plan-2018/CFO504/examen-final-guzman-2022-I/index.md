---
title: "Física Matemática III: examen final 2022-I (Guzmán)"
layout: "exam"
exam: "Examen final (Guzmán)"
semester: "2022-I"
original: "https://drive.google.com/file/d/1xUN6SRYrGlm0tm8dbEizAzU8QBhwCOkO/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Una partícula de masa $m$ se coloca en un pozo de potencial unidimensional
infinito (figura A). La partícula se somete a un potencial perturbativo $V(x)$
que está representado en la figura B. Si $R$ del segmento entre $a$ y $b$,
determine:

- A. (3 puntos) Los autovalores de energía y las autofunciones del operador
  hamiltoniano no perturbado.
- B. (4 puntos) La corrección, a primer orden, que $V(x)$ induce a los niveles
  de energía.
- C. (4 puntos) La corrección, a segundo orden, que $V(x)$ induce a los niveles
  de energía.
- D. (4 puntos) La corrección, a primer orden, que $V(x)$ induce a las
  autofunciones.
- E. (5 puntos) La corrección, a segundo orden, que $V(x)$ induce a las
  autofunciones.

Pregunta opcional:

- F. (5 puntos) Resuelva el problema exactamente y compare con los resultados de
  los incisos (C) y (E).

{{< svg src="potenciales.typ" alt="Figura A: pozo infinito entre a y b. Figura B, tres casos: (1) V baja en línea recta de V₀ en a hasta 0 en R y sube en línea recta hasta V₀ en b; (2) parábola con V₀ en a y en b y 0 en R; (3) V baja en línea recta de V₀ en a hasta 0 en R y vale 0 entre R y b." >}}

**Nota:** a la frase «Si $R$ del segmento entre $a$ y $b$» le faltan palabras.
En los dibujos $R$ está en el centro, y la solución lo toma como el punto medio.

{{< details "Solución" >}}

Se usan $L=b-a$ y $t=(x-a)/L$, de modo que $0\le t\le1$ y $R$ corresponde a
$t=1/2$.

**A.** Las funciones de onda se anulan en $a$ y en $b$:

$$
E_n^{(0)}=\frac{n^2\pi^2\hbar^2}{2mL^2},\qquad \psi_n^{(0)}(x)=\sqrt{\frac{2}{L}}\,\operatorname{sen}\frac{n\pi(x-a)}{L},\qquad n=1,2,3,\dots
$$

**Elementos de matriz.** Sea $V=V_0\,v(t)$. Con
$2\operatorname{sen}\alpha\,\operatorname{sen}\beta=\cos(\alpha-\beta)-\cos(\alpha+\beta)$:

$$
V_{kn}=V_0\left(C_{k-n}-C_{k+n}\right),\qquad C_q=\int_0^1v(t)\cos(q\pi t)\,dt
$$

Caso 1, $v=|1-2t|$:

$$
C_0=\frac12,\qquad C_q=\frac{4\left[1-(-1)^{q/2}\right]}{q^2\pi^2}\ (q\text{ par}),\qquad C_q=0\ (q\text{ impar})
$$

Caso 2, $v=(1-2t)^2$:

$$
C_0=\frac13,\qquad C_q=\frac{8}{q^2\pi^2}\ (q\text{ par}),\qquad C_q=0\ (q\text{ impar})
$$

Caso 3, $v=1-2t$ para $t\lt1/2$ y $v=0$ para $t\gt1/2$:

$$
C_0=\frac14,\qquad C_q=\frac{2\left[1-\cos(q\pi/2)\right]}{q^2\pi^2}
$$

**B.** La corrección a primer orden es $E_n^{(1)}=V_{nn}=V_0(C_0-C_{2n})$:

$$
\text{Caso 1:}\quad E_n^{(1)}=V_0\left[\frac12-\frac{1-(-1)^n}{n^2\pi^2}\right]
$$

$$
\text{Caso 2:}\quad E_n^{(1)}=V_0\left[\frac13-\frac{2}{n^2\pi^2}\right]
$$

$$
\text{Caso 3:}\quad E_n^{(1)}=V_0\left[\frac14-\frac{1-(-1)^n}{2n^2\pi^2}\right]
$$

**C.** La corrección a segundo orden es

$$
E_n^{(2)}=\sum_{k\ne n}\frac{|V_{kn}|^2}{E_n^{(0)}-E_k^{(0)}}=\frac{2mL^2V_0^2}{\pi^2\hbar^2}\sum_{k\ne n}\frac{\left(C_{k-n}-C_{k+n}\right)^2}{n^2-k^2}
$$

En los casos 1 y 2 el potencial es simétrico respecto de $R$, y solo aportan los
$k$ de la misma paridad que $n$.

**D.** A primer orden, las autofunciones cambian en

$$
\psi_n^{(1)}=\sum_{k\ne n}\frac{V_{kn}}{E_n^{(0)}-E_k^{(0)}}\,\psi_k^{(0)}=\frac{2mL^2V_0}{\pi^2\hbar^2}\sum_{k\ne n}\frac{C_{k-n}-C_{k+n}}{n^2-k^2}\,\psi_k^{(0)}
$$

**E.** Con $\Delta_{nk}=E_n^{(0)}-E_k^{(0)}$ y la función normalizada a segundo
orden:

$$
\psi_n^{(2)}=\sum_{k\ne n}\left[\sum_{j\ne n}\frac{V_{kj}V_{jn}}{\Delta_{nk}\Delta_{nj}}-\frac{V_{nn}V_{kn}}{\Delta_{nk}^2}\right]\psi_k^{(0)}-\frac12\sum_{k\ne n}\frac{|V_{kn}|^2}{\Delta_{nk}^2}\,\psi_n^{(0)}
$$

**F.** En el caso 1 se usa $y=x-R$. Para $y\gt0$ el potencial es $2V_0y/L$, y la
ecuación de Schrödinger se convierte en la de Airy:

$$
\psi=\alpha\,\mathrm{Ai}(\zeta)+\beta\,\mathrm{Bi}(\zeta),\qquad \zeta=\frac1\ell\left(y-\frac{EL}{2V_0}\right),\qquad \ell^3=\frac{\hbar^2L}{4mV_0}
$$

Las energías salen de $\psi(L/2)=0$ junto con la paridad: $\psi'(0)=0$ para $n$
impar y $\psi(0)=0$ para $n$ par. Con $\zeta_0=\zeta(0)$ y $\zeta_1=\zeta(L/2)$:

$$
\mathrm{Ai}'(\zeta_0)\,\mathrm{Bi}(\zeta_1)=\mathrm{Ai}(\zeta_1)\,\mathrm{Bi}'(\zeta_0)\qquad(n\text{ impar})
$$

$$
\mathrm{Ai}(\zeta_0)\,\mathrm{Bi}(\zeta_1)=\mathrm{Ai}(\zeta_1)\,\mathrm{Bi}(\zeta_0)\qquad(n\text{ par})
$$

En el caso 2 el potencial es el de un oscilador centrado en $R$, y las
soluciones son funciones del cilindro parabólico que se anulan en $a$ y en $b$.
En el caso 3 se une una combinación de funciones de Airy, entre $a$ y $R$, con
$\operatorname{sen}[k(b-x)]$, entre $R$ y $b$. La función y su derivada son
continuas en $R$.

Para comparar se toma $V_0=E_1^{(0)}$ y se calculan las energías exactas con un
método numérico. Todos los valores están en unidades de $E_1^{(0)}$:

| Caso | $n$ | $E^{(1)}$ | $E^{(2)}$ | Suma hasta segundo orden | Exacta  |
| ---- | --- | --------- | --------- | ------------------------ | ------- |
| 1    | 1   | 0,29736   | −0,00517  | 1,29219                  | 1,29230 |
| 1    | 2   | 0,50000   | −0,00271  | 4,49729                  | 4,49729 |
| 2    | 1   | 0,13069   | −0,00292  | 1,12777                  | 1,12784 |
| 2    | 2   | 0,28267   | −0,00275  | 4,27992                  | 4,27994 |
| 3    | 1   | 0,14868   | −0,01212  | 1,13656                  | 1,13724 |
| 3    | 2   | 0,25000   | 0,00255   | 4,25255                  | 4,25182 |

La suma hasta segundo orden difiere de la energía exacta en menos de 0,001 en
los seis niveles. La serie es útil mientras $V_0$ no sea mucho mayor que la
separación entre niveles.

{{< /details >}}
