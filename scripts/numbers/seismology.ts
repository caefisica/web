// The worked numbers of content/apuntes/sismología.
import type { Chapters, Entry } from "../numbers";
import { all, deg, n, rad, t } from "./common";

const { PI, acos, asin, atan, cos, exp, hypot, log, log10, sin, sqrt, tan } =
  Math;
const a = 6371; // km
const cmb = 3480; // km
const myr = 3.156e13; // s

// The zero of a function that changes sign once between two points.
function root(f: (x: number) => number, low: number, high: number) {
  let [lo, hi] = [low, high];
  for (let j = 0; j < 60; j++) {
    const mid = (lo + hi) / 2;
    if (f(lo) * f(mid) <= 0) hi = mid;
    else lo = mid;
  }
  return (lo + hi) / 2;
}

function string(): Entry[] {
  const guitar = sqrt(72 / 4e-4);
  const [heavy, light] = [3.5e-3, 5e-4];
  const speed = (density: number) => sqrt(50 / density);
  const [z1, z2] = [heavy * speed(heavy), light * speed(light)];
  const R = (z1 - z2) / (z1 + z2);
  const omega = (2 * PI * speed(heavy)) / 0.05;
  const power = 0.5 * z1 * (1e-3 * omega) ** 2;
  return [
    n(t`= [[424]]$ m/s.`, guitar),
    ...all(
      t`$\Lambda = 8\times2 = [[16]]$ km, y $k = 2\pi/16 = [[0.39]]$`,
      16,
      PI / 8,
    ),
    ...all(t`= [[-0.5]]$ y $T = [[0.5]]$.`, -0.5, 0.5),
    ...all(
      t`$0.5^2 = [[25]]$ % de la energía y pasa $1.5^2/3 = [[75]]$ %`,
      25,
      75,
    ),
    n(t`$f_1 = v/2L = 424/1.30 = [[326]]$ Hz`, guitar / 1.3),
    ...all(t`son [[653]] y [[979]] Hz`, (2 * guitar) / 1.3, (3 * guitar) / 1.3),
    ...all(t`salen [[119.5]] y [[316.2]] m/s`, speed(heavy), speed(light)),
    ...all(t`salen [[0.418]] y [[0.158]] kg/s`, z1, z2),
    ...all(t`$R = [[0.451]]$ y $T = [[1.451]]$`, R, 1 + R),
    n(t`5(316.2/119.5) = [[13.2]]$ cm`, (5 * speed(light)) / speed(heavy)),
    ...all(t`= [[15020]]$ rad/s. De (6) llegan [[47.2]] W`, omega, power),
    n(t`$47.2R^2 = [[9.6]]$ W`, power * R * R),
    n(t`pasan los [[37.6]] W`, power * (1 - R * R)),
  ];
}

function stress(): Entry[] {
  const [sxx, syy, sxy] = [-50, -20, 20];
  const radius = hypot((sxx - syy) / 2, sxy);
  const [high, low] = [(sxx + syy) / 2 + radius, (sxx + syy) / 2 - radius];
  const gradient = (2700 * 9.81 * 1e3) / 1e6; // MPa/km
  const [nx, ny] = [cos(rad(30)), sin(rad(30))];
  const [tx, ty] = [sxx * nx + sxy * ny, sxy * nx + syy * ny];
  const normal = tx * nx + ty * ny;
  return [
    ...all(t`Las raíces son $[[-10]]$ y $[[-60]]$ MPa`, high, low),
    n(t`Ese eje forma [[63.4]]° con`, deg(atan((high - sxx) / sxy))),
    n(t`ejemplo son [[25]] MPa`, radius),
    ...all(
      t`añade [[26.5]] MPa. A 10 km hay [[265]] MPa`,
      gradient,
      10 * gradient,
    ),
    n(t`$[[3.9\times10^{-8}]]$. La roca`, (2 * PI * 1e-4) / 16e3),
    ...all(t`$K = [[50]]$ GPa y $E = [[75]]$ GPa`, 50, 75),
    n(t`$26.5/50000$, un [[0.053]] %`, (gradient / 50e3) * 100),
    n(t`[[150]]$ J por metro`, 3e6 ** 2 / (2 * 30e9)),
    n(t`$[[1.5\times10^{11}]]$ J`, 150e9),
    n(t`20(0.5) = [[-33.3]], \qquad`, tx),
    n(t`20(0.5) = [[7.3]] \text{ MPa}`, ty),
    n(t`\hat n = [[-25.2]]$ MPa`, normal),
    n(t`- 25.2^2} = [[23.0]]$ MPa`, sqrt(tx ** 2 + ty ** 2 - normal ** 2)),
    n(t`$\sigma_{xx} = 6 + 18 = [[24]]$ MPa`, 60e3 * 3e-4 + 30e3 * 2e-4),
    n(t`$\sigma_{xy} = [[12]]$ MPa`, 60e3 * 2e-4),
  ];
}

function body(): Entry[] {
  const [lame, rho] = [30e9, 2700];
  const slow = [sqrt(3) / 6, 1 / 6];
  const factor = 1 / (sqrt(3) / 6 - 1 / 6);
  const peak = (T: number) => (1e-8 * 10e3 * T) / (2 * PI);
  const zeta = rad(60);
  return [
    ...all(
      t`= [[5.77]]$ km/s y $\beta = [[3.33]]$ km/s`,
      sqrt((3 * lame) / rho) / 1e3,
      sqrt(lame / rho) / 1e3,
    ),
    ...all(t`$[[0.289]] - [[0.167]] = [[0.122]]$ s/km`, ...slow, 1 / factor),
    n(t`[[8.2]]\,\Delta t$, con`, factor),
    n(t`pone el sismo a [[197]] km`, factor * 24),
    n(t`$u_R = [[3.60]]$`, 2 * cos(zeta) + 3 * sin(zeta)),
    n(t`$u_T = [[-0.23]]$ mm`, 3 * cos(zeta) - 2 * sin(zeta)),
    ...all(
      t`Son [[16]] µm, [[0.16]] mm y [[1.6]] mm`,
      peak(1) * 1e6,
      peak(10) * 1e3,
      peak(100) * 1e3,
    ),
    n(t`g/cm³, un [[18]] %`, (3.3 / 2.8 - 1) * 100),
  ];
}

function interfaces(): Entry[] {
  const [z1, z2] = [2.8 * 3.9, 3.3 * 4.6];
  const R = (z1 - z2) / (z1 + z2);
  const refracted = asin((0.5 * 4.6) / 3.9);
  const [o1, o2] = [z1 * cos(rad(30)), z2 * cos(refracted)];
  const oblique = (o1 - o2) / (o1 + o2);
  const p = sin(rad(60)) / 3;
  const depth = (f: number) => 1 / (2 * PI * f * sqrt(p ** 2 - 1 / 16));
  const q = sin(rad(40)) / 3;
  return [
    n(t`$c_x = [[12.5]]$ km/s`, 10 / 0.8),
    ...all(
      t`$\text{sen}\,i = 6/12.5 = [[0.48]]$ y la onda sube con $i = [[28.7]]°$`,
      0.48,
      deg(asin(0.48)),
    ),
    n(t`$p = 0.5/3 = [[0.1667]]$ s/km`, 0.5 / 3),
    n(t`$i = [[41.8]]°$. En`, deg(asin(2 / 3))),
    n(t`$i = [[56.4]]°$`, deg(asin(5 / 6))),
    n(t`$j = [[16.8]]°$`, deg(asin(0.5 / sqrt(3)))),
    ...all(t`las impedancias son [[10.92]] y [[15.18]]`, z1, z2),
    ...all(t`da $R = [[-0.163]]$ y $T = [[0.837]]$`, R, 1 + R),
    n(t`Se refleja el [[2.7]] %`, R * R * 100),
    n(t`$j_2 = [[36.1]]°$`, deg(refracted)),
    ...all(t`son [[9.46]] y [[12.26]].`, o1, o2),
    ...all(t`$R = [[-0.129]]$ y $T = [[0.871]]$`, oblique, 1 + oblique),
    ...all(
      t`Se refleja el [[1.7]] % y pasa el [[98.3]] %`,
      oblique ** 2 * 100,
      (1 - oblique ** 2) * 100,
    ),
    n(t`$R = [[-0.82]]$. Se`, -13.5 / 16.5),
    n(t`Se refleja el [[67]] %`, (13.5 / 16.5) ** 2 * 100),
    n(t`$j_c = [[58.0]]°$`, deg(asin(3.9 / 4.6))),
    n(t`El ángulo crítico es [[48.6]]°`, deg(asin(3 / 4))),
    n(t`60°/3 = [[0.2887]]$ s/km`, p),
    ...all(
      t`$\delta = [[1.10]]$ km para 1 Hz y [[11.0]] km`,
      depth(1),
      depth(0.1),
    ),
    ...all(t`40°/3 = [[0.2143]]$ s/km y $5p = [[1.07]]$`, q, 5 * q),
    n(t`$4p = [[0.857]]$`, 4 * q),
    n(t`entra en ella con [[59.0]]°`, deg(asin(4 * q))),
  ];
}

function surfaceWaves(): Entry[] {
  const x = root(
    (c) => (2 - c * c) ** 2 - 4 * sqrt(1 - (c * c) / 3) * sqrt(1 - c * c),
    0.5,
    0.999,
  );
  const [q, s] = [sqrt(1 - (x * x) / 3), sqrt(1 - x * x)];
  const shear = 1 - (x * x) / 2;
  const [b1, b2, h] = [3.9, 4.6, 40];
  const mu = (3.3 * b2 ** 2) / (2.8 * b1 ** 2);
  const love = (T: number) =>
    root(
      (c) =>
        ((2 * PI) / T) * h * sqrt(1 / b1 ** 2 - 1 / c ** 2) -
        atan((mu * sqrt(1 - (c / b2) ** 2)) / sqrt((c / b1) ** 2 - 1)),
      b1 + 1e-9,
      b2 - 1e-9,
    );
  const omega = (T: number) => (2 * PI) / T;
  // Group velocity from two nearby periods.
  const group = (c: (T: number) => number, T1: number, T2: number) =>
    (omega(T1) - omega(T2)) / (omega(T1) / c(T1) - omega(T2) / c(T2));
  const long = (d: number) => sqrt(9.81 * d);
  // Phase velocity of a gravity wave of period T over 4000 m of water.
  const gravity = (T: number) =>
    root(
      (c) => c - (9.81 / omega(T)) * Math.tanh((omega(T) / c) * 4000),
      50,
      198.2,
    );
  const delay = 1e7 / group(gravity, 599, 601) - 1e7 / long(4000);
  const cycles = (N: number) => 400 / (25 * (N + 0.21));
  const [w1, w2] = [omega(20), omega(22)];
  const kz = 0.2 * PI;
  return [
    ...all(
      t`Las raíces son 4, [[3.155]] y [[0.845]]`,
      2 + 2 / sqrt(3),
      2 - 2 / sqrt(3),
    ),
    n(t`$c = [[0.919]]\,\beta$`, x),
    ...all(
      t`\left[e^{-[[0.85]]kz} - [[0.58]]e^{-[[0.39]]kz}\right]`,
      q,
      shear,
      s,
    ),
    n(t`+ [[1.47]]e^{-0.39kz}`, q / shear),
    n(t`eje vertical es [[1.5]] veces`, (1.47 - 0.85) / (1 - 0.58)),
    n(t`menores que [[10.9]] s`, 2 * h * sqrt(1 / b1 ** 2 - 1 / b2 ** 2)),
    n(t`va a [[3.98]] km/s con $T = 10$ s`, love(10), 0.002),
    n(t`y a [[4.50]] km/s con $T = 60$ s`, love(60)),
    n(t`$U = [[3.7]]$ km/s`, 4200 / 1145),
    n(t`da casi [[4.2]] km/s para`, group(love, 44.9, 45.1), 0.02),
    ...all(
      t`$c$ sería [[4.98]], [[3.80]] o [[3.07]] km/s`,
      cycles(3),
      cycles(4),
      cycles(5),
    ),
    ...all(
      t`$c = [[198]]$ m/s, unos [[713]] km/h`,
      long(4000),
      long(4000) * 3.6,
    ),
    n(t`km en [[14.0]] h`, 1e7 / long(4000) / 3600),
    n(t`llegan unos [[19]] minutos`, delay / 60, 0.05),
    n(t`agua va a [[80]] km/h`, long(50) * 3.6),
    n(t`crece [[3.0]] veces`, 80 ** 0.25),
    n(t`$kz = [[1.18]]$`, -log(0.58) / 0.46),
    n(t`$z = [[0.19]]\Lambda$`, -log(0.58) / 0.46 / (2 * PI)),
    ...all(t`son [[0.31416]] y [[0.28560]] rad/s`, w1, w2),
    ...all(t`son [[0.08298]] y [[0.07455]] km⁻¹`, w1 / 3.786, w2 / 3.831),
    n(t`$U = [[3.39]]$ km/s`, (w1 - w2) / (w1 / 3.786 - w2 / 3.831)),
    n(
      t`horizontal baja al [[32]] %`,
      ((exp(-q * kz) - shear * exp(-s * kz)) / (1 - shear)) * 100,
    ),
    n(
      t`El vertical sube un [[5]] %`,
      ((1.47 * exp(-0.39 * kz) - 0.85 * exp(-0.85 * kz)) / 0.62 - 1) * 100,
    ),
  ];
}

function modes(): Entry[] {
  const days = (Q: number, minutes: number) => (Q * minutes) / 60 / 24;
  const length = (l: number) => (2 * PI * a) / (l + 0.5);
  const left = (star: number) => exp((-PI * 30) / star) * 100;
  const node = deg(acos(sqrt(1 / 5)));
  return [
    n(t`2\pi(6371)/30.5 = [[1312]]$ km`, length(30)),
    ...all(
      t`velocidades son [[5.06]] y [[8.67]] km/s`,
      length(30) / 259.5,
      length(30) / 151.3,
    ),
    n(t`unas [[59]] h`, 1 / 0.0047e-3 / 3600),
    n(t`la amplitud, el [[4.3]] %`, exp(-PI) * 100),
    n(t`tarda [[19]] días`, days(510, 53.9)),
    n(t`tarda [[75]] días`, days(5300, 20.5)),
    ...all(t`$\theta = [[63.4]]°$ y $[[116.6]]°$`, node, 180 - node),
    n(t`2\pi(6371)/2.5 = [[16012]]$ km`, length(2)),
    n(t`(44.0\times60) = [[6.1]]$ km/s`, length(2) / (44 * 60)),
    ...all(
      t`quedan el [[0.7]] % y el [[29]] %`,
      left(days(510, 53.9)),
      left(days(5300, 20.5)),
    ),
  ];
}

function exploration(): Entry[] {
  const s = (v: number) => 1 / (v * v);
  const ic = asin(6 / 8);
  const interval = (v: number) => sqrt((v ** 2 * 1.8 - 2 ** 2 * 1) / 0.8);
  const dix = interval(2.5);
  const h = 6 / (2 * sqrt(s(6) - s(8)));
  const [down, up] = [asin(2 / 3.6), asin(2 / 4.8)];
  const soil = 0.029 / (2 * sqrt(s(400) - s(1600)));
  const cross = (thick: number, v1: number, v2: number) =>
    2 * thick * sqrt((v2 + v1) / (v2 - v1));
  // The middle layer arrives first only when the head wave from the third
  // medium crosses the direct one farther than its own does.
  const top = 20 * sqrt(s(0.5) - s(3));
  const middle = 2 * sqrt(s(1.5) - s(3));
  const least = (cross(10, 0.5, 1.5) * (1 / 0.5 - 1 / 3) - top) / middle;
  const wrong = (top + 3 * middle) / (2 * sqrt(s(0.5) - s(3)));
  return [
    n(t`$i_c = [[48.6]]°$`, deg(ic)),
    n(t`$x_c = [[79.4]]$ km`, 70 * tan(ic)),
    n(t`$x_d = [[185.2]]$ km`, 70 * sqrt(7)),
    n(t`$\tau = [[7.72]]$ s`, 70 * sqrt(s(6) - s(8))),
    n(t`1/1600^2}\right) = [[6.0]]$ m`, soil),
    n(t`llega primero desde [[15.5]] m`, cross(soil, 400, 1600)),
    n(t`mide más de [[6.7]] m`, least),
    n(t`la roca de 3 km/s a [[10.9]] m`, wrong),
    n(t`la velocidad es [[3.01]] km/s`, dix),
    n(t`$3.01(0.8)/2 = [[1.20]]$ km`, (dix * 0.8) / 2),
    n(t`= [[27.2]]$ km`, h),
    n(t`$x_d = [[144]]$ km`, 2 * h * sqrt(7)),
    n(t`(2/3.6) = [[33.7]]°$`, deg(down)),
    n(t`(2/4.8) = [[24.6]]°$`, deg(up)),
    n(t`$\theta = [[4.6]]°$`, deg((down - up) / 2)),
    n(t`$i_c = [[29.2]]°$`, deg((down + up) / 2)),
    n(t`\text{sen}\,i_c = [[4.10]]$ km/s`, 2 / sin((down + up) / 2)),
    n(t`da [[4.20]] km/s`, (3.6 + 4.8) / 2),
    ...all(
      t`$x_d$ es [[165]] km en la costa y [[357]] km`,
      cross(30, 6.2, 8.1),
      cross(65, 6.2, 8.1),
    ),
    ...all(
      t`da [[3.10]] km/s: un [[3]] % más`,
      interval(2.55),
      (interval(2.55) / dix - 1) * 100,
    ),
  ];
}

function interior(): Entry[] {
  const p = 4371 / 12.82;
  const [mantle, core] = [5.57 * 13.72, 9.9 * 8.06];
  const bend = deg(asin(8.1 / 13.7));
  const sine = (394 * 8.62) / 6070;
  const cosine = sqrt(1 - sine ** 2);
  return [
    ...all(t`$p = 4371/12.82 = [[341]]$ s por radián, o [[5.95]] s`, p, rad(p)),
    n(t`$p = [[391]]$ s por radián`, deg(6.82)),
    n(t`el rayo sale a [[20.8]]°`, deg(asin((deg(6.82) * 5.8) / a))),
    ...all(t`= [[36]]°$ con el radio. Se dobla [[54]]°`, bend, 90 - bend),
    ...all(t`son [[76.4]] y [[79.8]], casi`, mantle, core),
    n(t`$R = [[-0.022]]$`, (mantle - core) / (mantle + core)),
    n(t`$p = 8.0(180/\pi) = [[458]]$ s`, deg(8)),
    n(t`$i = [[24.7]]°$`, deg(asin((deg(8) * 5.8) / a))),
    ...all(t`30° = [[6371]]$ km, y tarda [[10.6]] min`, a, a / 10 / 60),
    n(t`$5782/930 = [[6.2]]$ km/s`, 5782 / 930),
    ...all(t`= [[0.56]]$ y $\cos i = [[0.83]]$`, sine, cosine),
    n(t`(2\times0.83) = [[598]]$ km`, (115 * 8.62) / (2 * cosine)),
    n(t`= 8/6250 = [[0.00128]]$ s⁻¹`, 8 / 6250),
    n(t`es decir, [[0.128]] km/s`, 800 / 6250),
  ];
}

function composition(): Entry[] {
  const G = 6.6743e-11;
  const mass = (9.81 * (a * 1e3) ** 2) / G;
  const mean = mass / ((4 / 3) * PI * (a * 1e3) ** 3) / 1e3;
  const x = cmb / a;
  const [x3, x5] = [x ** 3, x ** 5];
  // Mass and moment of inertia: two linear equations for the two densities.
  const contrast = ((1 - 2.5 * 0.331) * mean) / (x3 - x5);
  const mantle = mean - contrast * x3;
  const trial = 12 * x3 + 5 * (1 - x3);
  const phi = 12.67 ** 2 - (4 / 3) * 6.87 ** 2;
  const roll = (k: number) => sqrt((3 * (1 + k)) / (9.81 * sin(rad(10))));
  return [
    n(t`= [[5.97\times10^{24}]]$ kg`, mass),
    n(t`la densidad media es [[5.51]] g/cm³`, mean),
    ...all(
      t`| Cáscara delgada | [[0.667]] | | Esfera uniforme | [[0.400]] |`,
      2 / 3,
      2 / 5,
    ),
    n(t`$x = r_c/a = [[0.546]]$`, x),
    n(t`= [[8.31]]$ g/cm³`, contrast),
    ...all(
      t`$\rho_m = [[4.15]]$ y $\rho_c = [[12.5]]$ g/cm³`,
      mantle,
      mantle + contrast,
    ),
    n(t`$\Phi = [[97.6]]$ km²/s²`, phi),
    n(t`debe crecer [[0.52]] kg/m³`, ((5055 * 9.97) / (phi * 1e6)) * 1e3),
    n(t`(60\,000) = [[1.68]]$ GPa`, (2850 * 9.8 * 60e3) / 1e9),
    n(t`410 km sube [[43]] km`, (3 * 500) / 35),
    n(t`660 km baja [[25]] km`, (2 * 500) / 40),
    n(t`= [[6.14]]$ g/cm³`, trial),
    n(t`= [[0.348]].`, (0.4 * (12 * x5 + 5 * (1 - x5))) / trial),
    n(t`= [[10.7]]$ m/s²`, (G * 0.325 * mass) / (cmb * 1e3) ** 2),
    ...all(
      t`tarda [[1.57]] s. La pelota es una cáscara, con $k = [[0.667]]$, y tarda [[1.71]]`,
      roll(2 / 5),
      2 / 3,
      roll(2 / 3),
    ),
  ];
}

function attenuation(): Entry[] {
  const left = (f: number, star: number) => exp(-PI * f * star);
  const [N, L] = [(5.4 + 16.25) / 2, 2 / (1 / 5.4 + 1 / 16.25)];
  const star = 765 / 3.5 / 400;
  return [
    n(t`es el [[24.6]] % del promedio`, ((9.89 - 7.72) / 8.805) * 100),
    ...all(t`$N = [[10.8]]$ y $L = [[8.1]]$ GPa`, N, L),
    n(t`La SH va a [[2.08]] km/s`, sqrt(N / 2.5)),
    n(t`la SV, a [[1.80]] km/s`, sqrt(L / 2.5)),
    n(t`$\delta t = [[0.89]]$ s`, (100 / 4.5) * 0.04),
    n(t`$Q = \pi/\ln(1/0.97) = [[103]]$`, PI / log(1 / 0.97)),
    n(t`queda el [[45.6]] %`, left(1, 125 / 500) * 100),
    n(t`a 5 Hz, el [[2.0]] %`, left(5, 125 / 500) * 100),
    n(t`$Q_\alpha = [[450]]$`, (200 * 9) / 4),
    n(t`va [[0.73]] % más lento`, (log(100) / (PI * 200)) * 100),
    n(t`$e^{-4\pi} = [[3.5\times10^{-6}]]$`, left(1, 4)),
    n(t`$e^{-0.2\pi} = [[0.53]]$`, left(0.05, 4)),
    n(t`$Q = 12\pi/\ln2 = [[54]]$`, (12 * PI) / log(2)),
    ...all(
      t`Tarda [[219]] s, así que $t^\ast = 219/400 = [[0.55]]$ s`,
      765 / 3.5,
      star,
    ),
    ...all(
      t`queda el [[84]] % a 0.1 Hz y el [[18]] % a 1 Hz`,
      left(0.1, star) * 100,
      left(1, star) * 100,
    ),
  ];
}

// Axes north, west and up, as in the chapter.
function mechanisms(): Entry[] {
  type Vector = [number, number, number];
  const dot = (p: Vector, q: Vector) => p[0] * q[0] + p[1] * q[1] + p[2] * q[2];
  const normal = (strike: number, dip: number): Vector => [
    -sin(rad(dip)) * sin(rad(strike)),
    -sin(rad(dip)) * cos(rad(strike)),
    cos(rad(dip)),
  ];
  // Slip vector of a pure thrust, with a rake of 90°.
  const thrust = (strike: number, dip: number): Vector => [
    cos(rad(dip)) * sin(rad(strike)),
    cos(rad(dip)) * cos(rad(strike)),
    sin(rad(dip)),
  ];
  const [peru, slip] = [normal(320, 20), thrust(320, 20)];
  const pattern = (azimuth: number, takeoff: number) => {
    const ray: Vector = [
      sin(rad(takeoff)) * cos(rad(azimuth)),
      -sin(rad(takeoff)) * sin(rad(azimuth)),
      -cos(rad(takeoff)),
    ];
    return 2 * dot(ray, peru) * dot(ray, slip);
  };
  const dip = rad(30);
  // The block on the elastic: weight in N, stiffness in N/m, pull in m/s.
  const [weight, stiffness, pull] = [2 * 9.81, 50, 0.01];
  const jump = (2 * (0.6 - 0.45) * weight) / stiffness;
  const wide = 12 / sin(rad(40));
  return [
    ...all(
      t`Con $N = [[19.6]]$ N, salta [[11.8]] cm en [[0.63]] s, y espera otros [[11.8]] s`,
      weight,
      jump * 100,
      PI * sqrt(2 / stiffness),
      jump / pull,
    ),
    ...all(
      t`parte: de [[11.8]] a [[5.9]] N`,
      0.6 * weight,
      (2 * 0.45 - 0.6) * weight,
    ),
    ...all(t`$\hat n = ([[0.220]], [[-0.262]], [[0.940]])$`, ...peru),
    ...all(t`$\hat d = ([[-0.604]], [[0.720]], [[0.342]])$`, ...slip),
    n(t`$R = [[1.00]]$`, pattern(50, 25)),
    n(t`$R = [[-0.98]]$`, pattern(230, 60)),
    n(t`$R = [[-0.17]]$`, pattern(230, 25)),
    n(t`$M_0 = [[1.2\times10^{20}]]$ N·m`, 30e9 * 2 * 100e3 * 20e3),
    ...all(t`De (3), $\hat n = (0, [[-0.5]], [[0.866]])$`, -sin(dip), cos(dip)),
    n(t`con $2n_2d_2 = [[-0.866]]$`, -2 * sin(dip) * cos(dip)),
    n(t`$n_2d_3 + n_3d_2 = [[0.5]]$`, cos(dip) ** 2 - sin(dip) ** 2),
    ...all(
      t`= (0, [[0.259]], [[0.966]])$`,
      (cos(dip) - sin(dip)) / sqrt(2),
      (cos(dip) + sin(dip)) / sqrt(2),
    ),
    n(t`$\delta_2 = [[60]]°$`, deg(acos(sin(dip)))),
    n(t`40° = [[18.7]]$ km`, wide),
    n(t`(18\,700)(1) = [[1.7\times10^{19}]]$ N·m`, 30e9 * 30e3 * wide * 1e3),
  ];
}

function geodesy(): Entry[] {
  const rate = (y: number) => (35 / PI) * atan(y / 15);
  const left = (y: number, W: number) => PI / 2 - atan(y / W);
  const ratio = (W: number) => left(5, W) / left(20, W);
  const width = root((W) => ratio(W) - 2, 1, 100);
  const seen = 10 * cos(rad(39));
  return [
    n(t`cada franja son [[28]] mm`, 56 / 2),
    n(t`produce [[18]] franjas`, 500 / 28),
    ...all(t`= [[7.8]]$ cm, y hay [[2.8]] franjas`, seen, seen / 2.8),
    n(t`$800(0.056)/10 = [[4.5]]$ km`, (800 * 0.056) / 10),
    n(t`se mueve [[8.75]] mm/año`, rate(15)),
    n(t`a 50 km, [[14.3]] mm/año`, rate(50)),
    n(t`lejos serían [[17.5]]`, 35 / 2),
    n(t`crece $[[3.7\times10^{-7}]]$ por año`, 35e-6 / (2 * PI * 15)),
    n(t`repone [[114]] años`, 4000 / 35),
    n(t`$0.060(280)(0.6) = [[10]]$ m`, 0.06 * 280 * 0.6),
    n(t`Son [[7.1]] mm/año`, sqrt(2) * 5),
    n(t`y [[1.4]] mm/año con cinco`, sqrt(2)),
    ...all(
      t`Con $W = 10$ sale [[2.4]] y con $W = 20$, [[1.7]]. Al afinar, $W = [[14]]$ km`,
      ratio(10),
      ratio(20),
      width,
    ),
    n(t`$D = [[2.3]]$ m`, (0.9 * PI) / left(5, width)),
  ];
}

function sources(): Entry[] {
  const size = [log10(150 / 20), 1.66 * log10(60)];
  const front = (cosine: number) => 100 * (1 / 2.8 - cosine / 4);
  const duration = 100 / (0.7 * 3.5);
  const circle = (16 / 7) * 3e6 * 1e4 ** 3;
  const great = 10 ** (1.5 * 8 + 9.1);
  const yearly = 10 ** (5.2 - 7);
  const chance = (years: number) => (1 - exp(-years * yearly)) * 100;
  const omori = (day: number) => 100 / (0.1 + day);
  const total = (days: number) => 100 * log(1 + days / 0.1);
  const slope = 1 / (log(10) * 0.45);
  return [
    ...all(
      t`$M_s = [[0.88]] + [[2.95]] + 3.3 = [[7.1]]$`,
      size[0],
      size[1],
      size[0] + size[1] + 3.3,
    ),
    n(t`$10^{1.5} = [[31.6]]$`, 10 ** 1.5),
    n(t`tuvo [[5600]] veces`, 10 ** (1.5 * 2.5), 0.01),
    ...all(
      t`dura [[10.7]] s vista desde adelante, [[35.7]] s desde un lado y [[60.7]] s`,
      front(1),
      front(0),
      front(-1),
    ),
    n(t`dura [[40.8]] s`, duration),
    n(t`$1/\pi T_R = [[0.0078]]$ Hz`, 1 / (PI * duration)),
    n(t`$M_0 = [[6.9\times10^{18}]]$ N·m`, circle),
    n(t`$M_w = [[6.5]]$. Con`, (2 / 3) * (log10(circle) - 9.1)),
    n(t`deslizamiento medio es [[0.73]] m`, circle / (30e9 * PI * 1e8)),
    n(t`dividido entre [[20]] mil`, (2 * 50e9) / 5e6 / 1e3),
    ...all(t`hay [[0.0158]] por año, uno cada [[63]] años`, yearly, 1 / yearly),
    ...all(
      t`la probabilidad es [[38]] %. En 63 años es [[63]] %`,
      chance(30),
      chance(63),
    ),
    n(t`hay [[91]] réplicas`, omori(1)),
    n(t`día, [[9.9]] a los diez`, omori(10)),
    n(t`y [[1.0]] a los cien`, omori(100)),
    n(t`= [[1.26\times10^{21}]]$ N·m`, great),
    n(t`$\bar D = M_0/\mu S = [[2.0]]$ m`, great / (40e9 * 200e3 * 80e3)),
    n(t`liberan [[3.16]] veces`, 10 ** 0.5),
    ...all(t`Son [[462]] en 10 días y [[691]] en 100`, total(10), total(100)),
    n(t`\frac{0.434}{0.45} = [[0.97]]`, slope),
    n(t`$b/\sqrt{250} = [[0.06]]$`, slope / sqrt(250)),
  ];
}

function plates(): Entry[] {
  const speed = a * rad(0.588); // km/Myr = mm/yr
  const [pole, site, dl] = [rad(56.19), rad(-12), rad(-77.5 + 90.93)];
  const north = speed * cos(pole) * sin(dl);
  const east =
    speed * (sin(pole) * cos(site) - cos(pole) * sin(site) * cos(dl));
  // erf(0.9369) = 1100 / 1350.
  const isotherm = (age: number) => (2 * 0.9369 * sqrt(1e-6 * age * myr)) / 1e3;
  const cooled = sqrt((1e-6 * 25 * myr) / PI);
  const drop = (((2 * 3e-5 * 3300 * 1350) / 2270) * cooled) / 1e3;
  const old = 1.87 * sqrt(45 / 25);
  const time = 600 / sin(rad(30)) / 61;
  // A plate that starts with a straight geotherm between two hot sides. The
  // first term of the series gives how much colder its middle still is.
  const middle =
    ((2 * 1350) / PI) * exp((-(PI ** 2) * 1e-6 * time * myr) / 71e3 ** 2);
  return [
    ...all(t`salen [[8.4]] mm/año al norte y [[60.5]] mm/año`, north, east),
    n(t`Nazca avanza [[61]] mm/año`, hypot(north, east)),
    n(t`La isoterma de 1100 °C está a [[53]] km`, isotherm(25)),
    n(t`y a [[71]] km cuando tiene 45`, isotherm(45)),
    n(t`el fondo baja [[1.9]] km`, drop),
    n(
      t`el flujo de calor es de [[89]] mW/m²`,
      (3.3 * 1350 * 1e3) / (PI * cooled),
    ),
    n(t`tarda [[20]] millones de años en llegar`, time),
    n(t`sigue unos [[250]] °C`, middle, 0.03),
    n(t`harían falta [[13]] GPa`, 0.6 * 22),
    n(t`$100/\tan30° = [[173]]$ km`, 100 / tan(rad(30))),
    n(t`$0.061(280) = [[17]]$ m`, 0.061 * 280),
    ...all(t`$[[1.87]]\sqrt{45/25} = [[2.5]]$ km`, drop, old),
    n(t`$\gamma = [[30]]°$`, deg(asin(1 / 2))),
  ];
}

export const seismology: Chapters = {
  "1-ondas-en-una-cuerda": string(),
  "2-esfuerzo-y-deformación": stress(),
  "3-ondas-p-y-s": body(),
  "4-ondas-en-una-interfaz": interfaces(),
  "5-ondas-superficiales": surfaceWaves(),
  "6-modos-normales": modes(),
  "7-refracción-y-reflexión": exploration(),
  "8-el-interior-de-la-tierra": interior(),
  "9-composición-del-interior": composition(),
  "10-anisotropía-y-atenuación": attenuation(),
  "11-mecanismos-focales": mechanisms(),
  "12-geodesia-de-terremotos": geodesy(),
  "13-magnitud-y-estadística": sources(),
  "14-sismos-y-placas": plates(),
};
