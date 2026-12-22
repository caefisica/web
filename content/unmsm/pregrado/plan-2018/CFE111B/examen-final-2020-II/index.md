---
title:
  "Procesamiento de Datos y Señales Digitales: examen final 2020-II (Jiménez)"
layout: "exam"
exam: "Examen final (Jiménez)"
semester: "2020-II"
author: "cesar-omar-jimenez-tintaya"
date: 2026-12-22
draft: false
math: true
---

**Nota:** los problemas 3 y 4 usan archivos que se dieron en clase y que no
están aquí. Los artículos que cita el examen ya no se abren en su dirección
original. En esos problemas se da el método y solo se calcula lo que sale del
enunciado.

## Problema 1

Dada la señal en el dominio del tiempo:

$$
y(t) = \operatorname{sen}(t) + 0{,}25\operatorname{sen}(10t)
$$

- a) En la gráfica del espectro de potencias, halle la amplitud, la frecuencia y
  el periodo correspondiente a cada pico.
- b) Diseñe un filtro pasabajo en Matlab y grafique la señal filtrada. ¿Cuál es
  la frecuencia de corte?
- c) Diseñe un filtro pasaalto en Matlab y grafique la señal filtrada. ¿Cuál es
  la frecuencia de corte?

{{< details "Solución" >}}

**a) Espectro.** Cada término $A\operatorname{sen}(\omega t)$ da un pico en $f =
\omega/2\pi$, con periodo $T = 1/f$. Su potencia media es $A^2/2$.

| Pico | Amplitud | Frecuencia (Hz) | Periodo (s) | Potencia media |
| ---- | -------- | --------------- | ----------- | -------------- |
| 1    | 1        | 0,159           | 6,28        | 0,5            |
| 2    | 0,25     | 1,59            | 0,628       | 0,031          |

El segundo pico tiene una amplitud 4 veces menor y una potencia 16 veces menor.
Para que los picos salgan limpios, la señal debe durar un número entero de
periodos. Aquí se usan 10 periodos del primer término, $20\pi$ segundos:

```matlab
N  = 2000;
dt = 20*pi/N;
fs = 1/dt;
t  = (0:N-1)*dt;
y  = sin(t) + 0.25*sin(10*t);

Y = fft(y)/N;
f = (0:N/2-1)*fs/N;
A = 2*abs(Y(1:N/2));   % amplitud de cada pico
P = A.^2/2;            % potencia media
plot(f, P), xlim([0 3])
```

**b) Pasabajo.** La frecuencia de corte debe quedar entre los dos picos, 0,159
Hz y 1,59 Hz. Cualquier valor intermedio sirve. Un buen valor es la media
geométrica, que está a la misma distancia de ambos en escala logarítmica:

$$
f_c = \sqrt{0{,}159 \times 1{,}59} \approx 0{,}5\ \text{Hz}
$$

```matlab
fc = 0.5;
[b, a] = butter(4, fc/(fs/2), 'low');
yb = filtfilt(b, a, y);
```

`filtfilt` pasa el filtro en los dos sentidos y así no desfasa la señal. Queda
$y_b(t) \approx \operatorname{sen}(t)$.

**c) Pasaalto.** Sirve la misma frecuencia de corte, $f_c = 0{,}5\ \text{Hz}$:

```matlab
[b, a] = butter(4, fc/(fs/2), 'high');
ya = filtfilt(b, a, y);
```

Queda $y_a(t) \approx 0{,}25\operatorname{sen}(10t)$.

{{< img src="filtros.png" alt="Tres gráficas: la señal original con su espectro de dos picos, la señal pasabajo, que es un seno de amplitud 1, y la señal pasaalto, que es un seno rápido de amplitud 0,25." >}}

{{< /details >}}

## Problema 2

Reconocimiento de locutor. Con el programa de adquisición de datos `adqsound.m`,
realice la grabación durante 5 s de las voces de 2 personas diferentes.

- a) Aplique un filtro pasaalto con frecuencia de corte de 100 Hz y grabe el
  archivo obtenido.
- b) Calcule la transformada de Fourier discreta de las dos señales. Grafique.
- c) Calcule el coeficiente de correlación entre las TRF de ambas señales. ¿Qué
  puede concluir?

{{< details "Método" >}}

El resultado depende de las voces grabadas. Con las señales `x1` y `x2`, del
mismo largo y muestreadas a `fs`:

```matlab
[b, a] = butter(4, 100/(fs/2), 'high');
z1 = filtfilt(b, a, x1);
z2 = filtfilt(b, a, x2);
audiowrite('voz1.wav', z1/max(abs(z1)), fs);
audiowrite('voz2.wav', z2/max(abs(z2)), fs);

N  = length(z1);
f  = (0:floor(N/2)-1)*fs/N;
Z1 = abs(fft(z1));  Z1 = Z1(1:floor(N/2));
Z2 = abs(fft(z2));  Z2 = Z2(1:floor(N/2));
plot(f, Z1, f, Z2), xlim([0 4000])

R = corrcoef(Z1, Z2);
r = R(1,2)
```

El filtro quita el zumbido de la red eléctrica (60 Hz) y otros ruidos graves. Se
comparan los módulos porque la fase cambia con el instante en que empieza cada
grabación.

Un coeficiente cercano a 1 indica espectros parecidos y uno cercano a 0,
espectros distintos. Para concluir algo sobre el locutor hace falta una
referencia: grabe dos veces a la misma persona con la misma frase y compruebe
que ese coeficiente es mayor que el de dos personas distintas.

{{< /details >}}

## Problema 3

Baje el archivo `pardat.txt` (de la dirección de Google Drive), que contiene una
señal mareográfica real medida en la bahía de Paracas con un sensor de nivel
ultrasónico:

- a) Aplique un filtro mediano (`medfilt1.m`) para eliminar los picos
  impulsivos. Grafique la señal antes y después de aplicar dicho filtro.
- b) Represente la señal en el dominio de la frecuencia. Identifique los picos
  principales y los periodos de retorno.
- c) Aplique un filtro adecuado para estudiar las mareas: ¿cuál es el periodo y
  la amplitud de la marea?
- d) Aplique un filtro adecuado para estudiar las olas: ¿cuál es el periodo y la
  amplitud de las olas?

{{< details "Método" >}}

**a)** El filtro mediano cambia cada dato por la mediana de sus vecinos. Un pico
aislado nunca es la mediana, así que desaparece sin deformar el resto. La
ventana debe tener más del doble de los puntos que dura un pico:
`medfilt1(x, 5)` quita picos de hasta 2 puntos.

**b)** Reste el promedio antes de la transformada; si no, el pico en $f = 0$
tapa a los demás. El periodo de cada pico es $T = 1/f$.

**c)** Las mareas son lentas. La componente semidiurna principal tiene un
periodo de 12,42 h y las diurnas, de cerca de 24 h. Un pasabajo con un corte de
unas 3 h las conserva y quita las olas. La amplitud es la mitad de la diferencia
entre pleamar y bajamar. Para ver la marea en el espectro, el registro debe
durar más de un día.

**d)** Las olas de viento y de fondo tienen periodos de unos pocos segundos
hasta cerca de 25 s. Se separan con un pasaalto con corte de alrededor de 30 s.
Esto solo se puede hacer si el sensor tomó al menos dos datos por periodo de
ola. Las oscilaciones de varios minutos que queden entre ambos filtros son de la
propia bahía, no olas.

{{< /details >}}

## Problema 4

Se tiene una señal sísmica de 3 componentes para la estación de Ñaña (lat =
−11,988°, lon = −76,842°, z = 575 m), en el enlace a Google Drive dado en clase.
La ubicación del epicentro fue: lat = −15,36°, lon = −70,90°, prof = 180 km.

- a) Grafique la señal para las 3 componentes: vertical (V), norte (N) y este
  (E) en función del tiempo $t$, en una sola ventana (utilice `subplot`).
- b) Halle la distancia epicentral y la diferencia de tiempo de arribo entre la
  fase P y la S.
- c) Halle el contenido energético promedio de la señal.
- d) Halle la magnitud del sismo.

{{< details "Solución de b y método de a y c" >}}

**a)** Con las componentes en `v`, `n` y `e`:

```matlab
subplot(3,1,1), plot(t, v), ylabel('V')
subplot(3,1,2), plot(t, n), ylabel('N')
subplot(3,1,3), plot(t, e), ylabel('E'), xlabel('t (s)')
```

**b) Distancia epicentral.** Con las latitudes $\phi_1$, $\phi_2$ y la
diferencia de longitudes $\Delta\lambda = 5{,}942^\circ$, el ángulo entre la
estación y el epicentro cumple

$$
\cos\Delta = \operatorname{sen}\phi_1\operatorname{sen}\phi_2 + \cos\phi_1\cos\phi_2\cos\Delta\lambda
$$

De ahí $\Delta = 6{,}685^\circ$. Con el radio de la Tierra, 6371 km, la
distancia epicentral es

$$
d = 6371\ \text{km} \times \frac{6{,}685\,\pi}{180} \approx 743\ \text{km}
$$

**Diferencia S − P.** La distancia al foco es, sin contar la curvatura,

$$
R = \sqrt{743^2 + 180^2} \approx 765\ \text{km}
$$

En el manto superior $v_P \approx 8{,}0\ \text{km/s}$ y $v_S \approx
4{,}5\ \text{km/s}$, entonces

$$
t_S - t_P = R\left(\frac{1}{v_S} - \frac{1}{v_P}\right) \approx 170 - 96 = 74\ \text{s}
$$

El modelo de Tierra IASP91 da 95,9 s para la P y 172,1 s para la S: una
diferencia de 76 s. En el registro, la P se lee mejor en la componente vertical
y la S en las horizontales.

**c)** El contenido energético promedio de $N$ datos, sin su valor medio, es

$$
E = \frac{1}{N}\sum_{i=1}^{N} x_i^2
$$

Calcúlelo en cada componente y sume los tres valores.

{{< /details >}}

## Problema 5

Busque los datos del precio del dólar desde el 1 de enero de 2020 hasta el 31 de
diciembre de 2020 (vea la página web de la [SBS](https://www.sbs.gob.pe)).

- a) Complete la serie de tiempo para los sábados, domingos y feriados mediante
  interpolación. Grafique.
- b) Represente la serie en el dominio de la frecuencia. Identifique los picos
  principales y los periodos de retorno.
- c) Filtre las fluctuaciones de alta frecuencia y grafique. ¿Cuál es la
  tendencia del precio del dólar?
- d) Pronostique el precio del dólar para el 1 de enero de 2021, en base a
  interpolación polinomial cúbica.

{{< details "Método" >}}

Con los días hábiles numerados en `d` (1 a 366, porque 2020 fue bisiesto) y sus
precios en `p`:

```matlab
D = (1:366)';
q = interp1(d, p, D, 'linear', 'extrap');   % a) serie completa

c = polyfit(D, q, 1);                       % recta de tendencia
x = q - polyval(c, D);
X = 2*abs(fft(x))/366;
f = (0:182)/366;                            % b) ciclos por día
plot(f, X(1:183))

[b, a] = butter(4, (1/30)/0.5, 'low');      % c) corte de 30 días
s = filtfilt(b, a, q);
plot(D, q, D, s)

k = (337:366)';                             % d) últimos 30 días
c = polyfit(k - 366, q(k), 3);
p367 = polyval(c, 1)
```

**b)** Se resta la recta de tendencia porque, si no, aparece como un pico enorme
en las frecuencias más bajas. Un pico con periodo cercano a los 366 días no
prueba que haya un ciclo: con un solo año no se puede ver repetido.

**c)** La tendencia es la pendiente de la curva suavizada.

**d)** El 1 de enero de 2021 es el día 367, así que el cálculo es una
extrapolación. Un polinomio cúbico crece rápido fuera de los datos: sirve para
un día, no para un mes. Compare el resultado con el precio del 31 de diciembre;
si se aleja más que la variación diaria usual, el ajuste no es confiable.

{{< /details >}}
