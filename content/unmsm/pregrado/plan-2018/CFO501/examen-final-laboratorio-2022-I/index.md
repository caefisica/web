---
title: "Óptica: examen final de laboratorio 2022-I"
layout: "exam"
exam: "Examen final de laboratorio"
semester: "2022-I"
original: "https://drive.google.com/file/d/1tugXv2hdQl29yqrFH4PngjRQGBpDTqXO/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Graduación de una regla.** En cierta experiencia de interferencia de la luz
por reflexión se utilizó una regla metálica especialmente graduada y un puntero
láser de longitud de onda 640 nm, obteniéndose los siguientes resultados. La
distancia de la regla a la pantalla fue de 3 metros. ($n$ es el orden de los
máximos secundarios.)

| $n$      | 1   | 2   | 3   | 4   | 5   | 6   |
| -------- | --- | --- | --- | --- | --- | --- |
| $x$ (cm) | 2   | 4   | 6   | 8   | 10  | 12  |

Encontrar la graduación de la regla. Exprese el error probable con estas
mediciones.

{{< details "Solución" >}}

El enunciado no da el ángulo de incidencia. Se supone que el láser llega casi
perpendicular a la regla y que $x$ se mide desde el máximo central. La regla
actúa como una red de difracción por reflexión:

$$
d\operatorname{sen}\theta_n = n\lambda, \qquad \operatorname{sen}\theta_n \approx \frac{x_n}{L} \quad\Rightarrow\quad x_n = \frac{\lambda L}{d}\,n
$$

Los datos están sobre una recta de pendiente $x_n/n = 2{,}0$ cm:

$$
d = \frac{\lambda L}{x_n/n} = \frac{(640\times10^{-9})(3)}{0{,}020} = 9{,}6\times10^{-5}\ \text{m} \approx 0{,}1\ \text{mm}
$$

**Error.** Los seis puntos cumplen la recta sin desviación, así que la
dispersión de los datos no da un error. Queda el error de lectura, que el
enunciado tampoco da. Si se suponen $\pm0{,}5$ mm en $x$ y $\pm1$ cm en $L$, con
el máximo de orden 6 resulta

$$
\frac{\Delta d}{d} = \sqrt{\left(\frac{0{,}05}{12}\right)^2+\left(\frac{1}{300}\right)^2} \approx 0{,}5\,\%
$$

Con esos supuestos, $d = (96{,}0 \pm 0{,}5)$ µm.

{{< /details >}}
