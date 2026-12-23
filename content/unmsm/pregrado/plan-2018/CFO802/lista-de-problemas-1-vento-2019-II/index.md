---
title: "Física del Estado Sólido I: lista de problemas 1, 2019-II (Vento)"
layout: "exam"
exam: "Lista de problemas 1 (Vento)"
semester: "2019-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Suponga que un metal se ubica en un campo magnético uniforme $\vec H$ a lo largo
del eje $z$. Sea un campo eléctrico alterno $\vec E e^{-i\omega t}$ aplicado
perpendicularmente a $\vec H$.

- (a) Si el campo eléctrico está circularmente polarizado ($E_y = \pm iE_x$),
  demuestre que $\vec j(\omega) = \sigma(\omega)\vec E(\omega)$ debe ser
  generalizado a

  $$
  j_x = \left(\frac{\sigma_0}{1-i(\omega\mp\omega_c)\tau}\right)E_x, \qquad j_y = \pm ij_x, \qquad j_z = 0.
  $$

- (b) Demuestre que, en conjunción con la ecuación anterior, las ecuaciones de
  Maxwell tienen una solución

  $$
  E_x = E_0\,e^{i(kz-\omega t)}, \qquad E_y = \pm iE_x, \qquad E_z = 0,
  $$

  con $k^2c^2 = \epsilon\omega^2$, donde

  $$
  \epsilon(\omega) = 1-\frac{\omega_p^2}{\omega}\left(\frac{1}{\omega\mp\omega_c+i/\tau}\right).
  $$

- (c) Grafique $\epsilon(\omega)$ para $\omega\gt 0$, con la polarización $E_y =
  iE_x$, y demuestre que la solución de $k^2c^2 = \epsilon\omega^2$ existe para
  $k$ arbitrario a frecuencias $\omega\gt\omega_p$ y $\omega\lt\omega_c$. Asuma
  la condición de campo alto, $\omega_c\tau\gg1$, y demuestre que aun para
  cientos de kilogauss $\omega_p/\omega_c\gg1$.
- (d) Demuestre que, cuando $\omega\ll\omega_c$, la relación entre $k$ y
  $\omega$ para la solución de frecuencias bajas es

  $$
  \omega = \omega_c\left(\frac{k^2c^2}{\omega_p^2}\right).
  $$

  Esta onda de frecuencia baja, conocida como helicón, fue observada en muchos
  metales. Estime la frecuencia del helicón si la longitud de onda es 1 cm y el
  campo es 10 kilogauss, a densidades metálicas típicas.

{{< details "Solución" >}}

El documento original tiene dos erratas, corregidas arriba. Escribe $\omega_p^2/
\omega^2$ en $\epsilon(\omega)$, que no tendría las unidades correctas, y ubica
el campo a lo largo de $-z$. Los signos del enunciado corresponden a $+z$.

**(a)** La ecuación de movimiento de Drude, en unidades gaussianas, es

$$
m\frac{d\vec v}{dt} = -e\left(\vec E+\frac{\vec v}{c}\times\vec H\right)-\frac{m\vec v}{\tau}.
$$

Buscamos una solución $\vec v\propto e^{-i\omega t}$ con la misma polarización
del campo, $v_y = \pm iv_x$. Con $\vec H = H\hat z$, la componente $x$ de $\vec
v\times\vec H$ es $v_yH = \pm iHv_x$. Entonces

$$
-i\omega mv_x = -eE_x\mp i\omega_cmv_x-\frac{mv_x}{\tau}, \qquad \omega_c = \frac{eH}{mc},
$$

$$
v_x = -\frac{e\tau}{m}\,\frac{E_x}{1-i(\omega\mp\omega_c)\tau}.
$$

La componente $y$ da la misma ecuación multiplicada por $\pm i$, así que la
solución es consistente. En $z$ no hay campo ni velocidad. Con $\vec j = -ne\vec
v$ y $\sigma_0 = ne^2\tau/m$ resulta lo pedido.

**(b)** El campo es transversal, $\nabla\cdot\vec E = 0$, y las ecuaciones de
Maxwell dan

$$
-\nabla^2\vec E = \frac{\omega^2}{c^2}\left(1+\frac{4\pi i\sigma}{\omega}\right)\vec E.
$$

Con la onda propuesta, el lado izquierdo es $k^2\vec E$. Queda $k^2c^2 =
\epsilon\omega^2$, con

$$
\epsilon = 1+\frac{4\pi i}{\omega}\,\frac{\sigma_0}{1-i(\omega\mp\omega_c)\tau} = 1-\frac{4\pi\sigma_0/\tau}{\omega}\,\frac{1}{\omega\mp\omega_c+i/\tau},
$$

y $4\pi\sigma_0/\tau = 4\pi ne^2/m = \omega_p^2$.

**(c)** Con $E_y = iE_x$ y $\omega_c\tau\gg1$, lejos de la resonancia se puede
despreciar $i/\tau$:

$$
\epsilon(\omega) = 1-\frac{\omega_p^2}{\omega(\omega-\omega_c)}.
$$

{{< svg src="epsilon.typ" alt="Función dieléctrica contra la frecuencia. Entre cero y la frecuencia de ciclotrón es positiva y diverge en los dos extremos. Después de la frecuencia de ciclotrón empieza en menos infinito, sube, cruza cero después de la frecuencia de plasma y tiende a uno." caption="$\epsilon(\omega)$ con $\omega_p = 1.5\,\omega_c$. En un metal real, $\omega_p$ es miles de veces mayor que $\omega_c$. La onda se propaga en las zonas sombreadas." >}}

La onda se propaga si $\epsilon\gt0$. Hay dos intervalos:

- $0\lt\omega\lt\omega_c$. Aquí $k^2c^2 = \omega^2 +
  \omega\omega_p^2/(\omega_c-\omega)$, que crece sin saltos desde 0 hasta
  infinito.
- $\omega\gt\omega_+$, donde $\omega_+ = \frac{\omega_c}{2} +
  \sqrt{\frac{\omega_c^2}{4}+\omega_p^2} \simeq \omega_p$ es el cero de
  $\epsilon$. Aquí $k^2c^2$ también crece desde 0 hasta infinito.

Para cada $k$ hay entonces una frecuencia en cada intervalo. Entre $\omega_c$ y
$\omega_+$ se tiene $\epsilon\lt0$, y la onda se amortigua.

Con $H = 10\ \text{kG}$, $\omega_c = 1{,}76\times10^{11}\ \text{rad/s}$. En el
cobre, $n = 8{,}47\times10^{22}\ \text{cm}^{-3}$ y $\omega_p =
1{,}64\times10^{16}\ \text{rad/s}$. Con 500 kG, $\omega_c$ llega a
$8{,}8\times10^{12}\ \text{rad/s}$, y el cociente $\omega_p/\omega_c$ todavía
es 1900.

**(d)** Si $\omega\ll\omega_c$,

$$
\epsilon\simeq1+\frac{\omega_p^2}{\omega\omega_c}\simeq\frac{\omega_p^2}{\omega\omega_c},
$$

porque el segundo término es enorme. De $k^2c^2 = \epsilon\omega^2 =
\omega\omega_p^2/\omega_c$ sale $\omega = \omega_c\,k^2c^2/\omega_p^2$.

Con $\lambda = 1\ \text{cm}$, $k = 6{,}28\ \text{cm}^{-1}$. Con los datos del
cobre,

$$
\omega = 1{,}76\times10^{11}\,\frac{(6{,}28\times3{,}00\times10^{10})^2}{(1{,}64\times10^{16})^2} = 23\ \text{rad/s},
$$

es decir, unos 4 Hz. Una onda de luz con esa frecuencia mediría unos 80 000 km
en el vacío.

{{< /details >}}

## Problema 2

Considere un semimetal donde hay igual concentración de electrones, con masa
$m_e$, y de huecos, con masa $m_h$. Es decir, $n = p$, donde $n$ es la
concentración de electrones y $p$ la de huecos. Cuando se asume el modelo de
Drude, la ecuación de movimiento para los electrones es

$$
m_e\frac{d\vec v_e}{dt} = -e\left(\vec E+\frac{\vec v_e}{c}\times\vec B\right)-m_e\frac{\vec v_e}{\tau}. \qquad (1)
$$

El semimetal se ubica en un campo magnético constante a lo largo del eje $z$. Un
campo eléctrico que depende del tiempo, circularmente polarizado, se aplica
perpendicularmente al campo magnético:

$$
\vec B = B\hat z, \qquad \vec E = Ee^{-i\omega t}(\hat x+i\hat y), \qquad (2)
$$

donde $B$ y $E$ son constantes.

- (a) Demuestre que $\vec v_e = v_ee^{-i\omega t}(\hat x+i\hat y)$ es una
  solución de (1) en presencia de los campos dados por (2), y derive la
  expresión para la constante $v_e$.
- (b) Demuestre que la conductividad dependiente de la frecuencia de este
  sistema, con $p = n$, es

  $$
  \sigma(\omega) = i\,\frac{e^2n(m_e+m_h)\left(\omega+\frac i\tau\right)}{m_em_h\left(\omega-\omega_e+\frac i\tau\right)\left(\omega+\omega_h+\frac i\tau\right)}, \qquad (3)
  $$

  donde $\omega_e = eB/(m_ec)$ y $\omega_h = eB/(m_hc)$.

- (c) Use el resultado (3) para determinar la conductividad a frecuencia cero,
  $\sigma(0)$, cuando $B = 0$.
- (d) Determine $\sigma(\omega)$ en el límite
  $(\omega_e,\omega_h)\gg\omega\gg1/\tau$.
- (e) Derive la relación de dispersión, $\omega = \omega(q)$, para la onda de
  luz transversal en este medio, donde $\omega^2\epsilon(\omega) = c^2q^2$.
  Asuma que $(\omega_e,\omega_h)\gg\omega\gg1/\tau$ y $\epsilon(\omega)\gg1$.
- (f) Calcule la velocidad de estas ondas «de Alfvén» cuando $B = 10\
  \text{kG}$, $n = 10^{19}\ \text{cm}^{-3}$ y $m_e = m_h = 9\times10^{-28}\
  \text{g}$.

{{< details "Solución" >}}

**(a)** El producto vectorial conserva la polarización:

$$
(\hat x+i\hat y)\times\hat z = -\hat y+i\hat x = i(\hat x+i\hat y).
$$

Todos los términos de (1) son proporcionales a $e^{-i\omega t}(\hat x+i\hat y)$,
y queda una ecuación para las constantes:

$$
-i\omega m_ev_e = -eE-i\omega_em_ev_e-\frac{m_ev_e}{\tau}
\quad\Rightarrow\quad
v_e = -\frac{ieE}{m_e}\,\frac{1}{\omega-\omega_e+i/\tau}.
$$

**(b)** Un hueco tiene carga $+e$. Basta cambiar $e\to-e$ y $m_e\to m_h$, lo que
también cambia el signo de la frecuencia de ciclotrón:

$$
v_h = \frac{ieE}{m_h}\,\frac{1}{\omega+\omega_h+i/\tau}.
$$

La corriente es $j = -nev_e+nev_h = \sigma E$, así que

$$
\sigma = ie^2n\left[\frac{1}{m_e(\omega-\omega_e+i/\tau)}+\frac{1}{m_h(\omega+\omega_h+i/\tau)}\right].
$$

Al sumar las fracciones, el numerador es

$$
m_h\left(\omega+\omega_h+\frac i\tau\right)+m_e\left(\omega-\omega_e+\frac i\tau\right) = (m_e+m_h)\left(\omega+\frac i\tau\right),
$$

porque $m_h\omega_h = m_e\omega_e = eB/c$. Es la ecuación (3).

**(c)** Con $\omega = 0$ y $\omega_e = \omega_h = 0$,

$$
\sigma(0) = i\,\frac{e^2n(m_e+m_h)}{m_em_h}\,\frac{1}{i/\tau} = ne^2\tau\left(\frac{1}{m_e}+\frac{1}{m_h}\right).
$$

Es la suma de las conductividades de Drude de los electrones y de los huecos.

**(d)** Se desprecia $1/\tau$ frente a $\omega$, y $\omega$ frente a $\omega_e$
y $\omega_h$:

$$
\sigma(\omega)\simeq-i\,\frac{e^2n(m_e+m_h)\,\omega}{m_em_h\,\omega_e\omega_h} = -i\,\frac{n(m_e+m_h)c^2}{B^2}\,\omega.
$$

Es imaginaria: la corriente está desfasada $90^\circ$ del campo y no disipa
energía. Tampoco depende de la carga.

**(e)** La función dieléctrica es

$$
\epsilon = 1+\frac{4\pi i\sigma}{\omega} = 1+\frac{4\pi n(m_e+m_h)c^2}{B^2}.
$$

Si $\epsilon\gg1$, se desprecia el 1. De $\omega^2\epsilon = c^2q^2$ resulta

$$
\omega = v_Aq, \qquad v_A = \frac{B}{\sqrt{4\pi n(m_e+m_h)}}.
$$

La relación es lineal, como la del sonido. Aquí $B^2/4\pi$ hace de tensión y
$n(m_e+m_h)$ es la densidad de masa, igual que en una cuerda.

**(f)** Con los datos,

$$
v_A = \frac{10^4}{\sqrt{4\pi(10^{19})(1{,}8\times10^{-27})}} = 2{,}1\times10^7\ \text{cm/s} = 210\ \text{km/s}.
$$

Entonces $\epsilon = (c/v_A)^2 = 2\times10^6$, y la aproximación $\epsilon\gg1$
es buena. La otra condición exige $\omega\ll\omega_e = 1{,}8\times10^{11}\
\text{rad/s}$.

{{< /details >}}
