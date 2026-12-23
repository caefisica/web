---
title: "Física Computacional II: examen parcial 2021-I"
layout: "exam"
exam: "Examen parcial"
semester: "2021-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1D1V_ZksqBsJK9RPFik-quiHMMpPVH2E0/view"
date: 2026-12-22
draft: false
math: true
---

La hoja lleva el título "Primer examen parcial: parte 1". Los puntos de cada
parte van entre paréntesis.

## Problema 1

Considere la caída sin velocidad inicial de un cuerpo de masa $m = 2{,}0$ kg
desde una altura de 100 m teniendo en cuenta la resistencia del aire. Asuma que
la fuerza de resistencia depende linealmente de la velocidad, $kv$.

a) (2p) Formule el modelo matemático del sistema para la solución numérica de
las ecuaciones diferenciales. Defina el algoritmo de Euler simple para hallar
las coordenadas y velocidades numéricamente.

b) (3p) Escriba un código en Fortran o Python que implemente el algoritmo de
Euler para hallar las coordenadas $z(t_i)$ y velocidades $v_z(t_i)$, así como
las energías cinética $E_c$ y total $E_t$ en cada instante discreto del tiempo.

c) (4p) Corra el programa desarrollado con paso de tiempo $dt = 0{,}05$ s.
Realice el experimento numérico variando el valor del coeficiente de resistencia
de tal manera que la velocidad terminal o establecida sea $v_f = 7$ m/s.
Presente los resultados en gráficas $z(t_i)$, $v_z(t_i)$, $E_c(t_i)$. Estime el
error de cálculo de la coordenada al final de la caída. ¿Cuánto tiempo demora el
cuerpo en caer a la superficie de la tierra? ¿En cuánto se diferencia este
tiempo de caída respecto al tiempo de caída libre? ¿Qué cantidad de energía
cinética se transforma en calor en los primeros 4,0 segundos de caída?

d) (6p) Modifique el programa anterior o implemente otro con el mismo algoritmo
de Euler simple de tal manera que se pueda aplicar al caso en que además aparece
una fuerza horizontal (viento) constante $F_w$ en dirección del eje positivo de
$x$, igual en valor al 10 % del peso del cuerpo. Luego de ejecutar el programa
modificado con el mismo paso de tiempo $dt = 0{,}05$ y el mismo valor del
coeficiente $k$, ¿el tiempo de caída y la velocidad terminal son diferentes o se
mantienen iguales? Fundamente la respuesta. Al caer a la superficie, ¿cuánto es
el desplazamiento del cuerpo en el eje $x$? Presente la gráfica de la
trayectoria $z_i(x_i)$.

{{< details "Solución" >}}

a) Con el eje $z$ hacia arriba:

$$
\frac{dz}{dt} = v_z, \qquad \frac{dv_z}{dt} = -g-\frac km v_z, \qquad z(0)=100\ \text{m},\quad v_z(0)=0
$$

El algoritmo de Euler simple es

$$
z_{i+1} = z_i+v_i\,dt, \qquad v_{i+1} = v_i-\left(g+\frac km v_i\right)dt
$$

b) y d) El programa guarda $t$, $x$, $z$, $v_x$, $v_z$, $E_c$ y $E_t$. Con
$F_w=0$ resuelve la caída vertical:

```python
import numpy as np

m, g, dt, vf = 2.0, 9.8, 0.05, 7.0
k = m * g / vf

def caida(Fw):
    t, x, z, vx, vz = 0.0, 0.0, 100.0, 0.0, 0.0
    datos = []
    while z > 0:
        Ec = m * (vx**2 + vz**2) / 2
        datos.append((t, x, z, vx, vz, Ec, Ec + m * g * z))
        ax, az = (Fw - k * vx) / m, -g - k * vz / m
        x, z = x + vx * dt, z + vz * dt
        vx, vz = vx + ax * dt, vz + az * dt
        t += dt
    return np.array(datos)

for Fw in (0.0, 0.1 * m * g):
    d = caida(Fw)
    print(Fw, "final:", d[-1])
    print("calor en 4 s:", d[0, 6] - d[80, 6], "Ec:", d[80, 5])
    np.savetxt(f"caida-{Fw:.2f}.txt", d)
```

c) La velocidad terminal cumple $kv_f=mg$. Para $v_f=7$ m/s hace falta $k =
2(9{,}8)/7 = 2{,}8$ kg/s.

{{< svg src="caida.typ" alt="Tres gráficas de la caída sin viento. La altura baja de 100 m a 0 en 15 s, la velocidad se estabiliza en −7 m/s y la energía cinética en 49 J" >}}

- **Tiempo de caída.** El último punto es $z=0{,}35$ m en $t=14{,}95$ s. A 7 m/s
  faltan 0,05 s, así que el cuerpo demora 15,00 s. La caída libre demora 4,52 s,
  y la diferencia es 10,48 s.
- **Error.** La solución exacta es $z = 100-v_ft+v_f\tau(1-e^{-t/\tau})$, con
  $\tau=m/k=0{,}714$ s. En $t=14{,}95$ s da también 0,35 m. El error de Euler
  llega a unos 0,07 m cerca de $t=\tau$ y luego desaparece, porque la velocidad
  terminal que calcula el método es la exacta. Al final solo queda la resolución
  de un paso, $v_f\,dt=0{,}35$ m.
- **Calor.** Es la energía total perdida en 4 s: $E_t(0)-E_t(4) = 402$ J. En ese
  instante la energía cinética es 48,7 J. Casi toda la energía potencial perdida
  ya se convirtió en calor.

d) El tiempo de caída y la velocidad terminal vertical se mantienen iguales. La
resistencia es lineal, así que su componente vertical, $-kv_z$, no depende de
$v_x$. Las ecuaciones de $x$ y de $z$ son independientes. Solo aparece una
velocidad horizontal que tiende a $F_w/k=0{,}70$ m/s. El módulo de la velocidad
terminal sube apenas de 7,00 a 7,03 m/s.

Al llegar al suelo el desplazamiento es $x=10{,}0$ m, el 10 % de la altura. La
trayectoria es una recta, porque la fuerza constante total tiene esa inclinación
y el cuerpo parte del reposo:

{{< svg src="trayectoria.typ" alt="Trayectoria con viento: una recta desde x = 0, z = 100 m hasta x = 10 m, z = 0" >}}

{{< /details >}}
