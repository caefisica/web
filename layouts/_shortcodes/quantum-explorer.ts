import {
  hydrogenRadial,
  oscillatorWavefunction,
  sphericalHarmonic,
} from "./quantum-explorer-math";

interface Frame {
  ctx: CanvasRenderingContext2D;
  width: number;
  height: number;
  fg: string;
  bg: string;
  muted: string;
  accent: string;
}

function input(root: HTMLElement, name: string): HTMLInputElement {
  const found = root.querySelector<HTMLInputElement>(
    `input[data-control="${name}"]`,
  );
  if (!found) throw new Error(`quantum explorer lacks input ${name}`);
  return found;
}

function select(root: HTMLElement, name: string): HTMLSelectElement {
  const found = root.querySelector<HTMLSelectElement>(
    `select[data-control="${name}"]`,
  );
  if (!found) throw new Error(`quantum explorer lacks select ${name}`);
  return found;
}

function output(root: HTMLElement, name: string): HTMLOutputElement {
  const found = root.querySelector<HTMLOutputElement>(
    `output[data-output="${name}"]`,
  );
  if (!found) throw new Error(`quantum explorer lacks output ${name}`);
  return found;
}

function reading(root: HTMLElement): HTMLElement {
  const found = root.querySelector<HTMLElement>("[data-reading]");
  if (!found) throw new Error("quantum explorer lacks its reading");
  return found;
}

function frame(canvas: HTMLCanvasElement): Frame {
  const box = canvas.getBoundingClientRect();
  const width = Math.max(1, box.width);
  const height = Math.max(1, box.height);
  const ratio = window.devicePixelRatio || 1;
  const pixelWidth = Math.round(width * ratio);
  const pixelHeight = Math.round(height * ratio);
  if (canvas.width !== pixelWidth) canvas.width = pixelWidth;
  if (canvas.height !== pixelHeight) canvas.height = pixelHeight;

  const ctx = canvas.getContext("2d")!;
  ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
  ctx.clearRect(0, 0, width, height);

  const styles = getComputedStyle(canvas);
  return {
    ctx,
    width,
    height,
    fg: styles.color,
    bg: styles.backgroundColor,
    muted: styles.getPropertyValue("--muted").trim() || styles.color,
    accent: styles.getPropertyValue("--accent").trim() || styles.color,
  };
}

function watch(canvas: HTMLCanvasElement, draw: () => void): void {
  new ResizeObserver(draw).observe(canvas);
  new MutationObserver(draw).observe(document.documentElement, {
    attributes: true,
    attributeFilter: ["data-dark-mode"],
  });
  draw();
}

function write(
  frameNow: Frame,
  text: string,
  x: number,
  y: number,
  color = frameNow.muted,
  align: CanvasTextAlign = "left",
): void {
  frameNow.ctx.fillStyle = color;
  frameNow.ctx.font = "12px system-ui, sans-serif";
  frameNow.ctx.textAlign = align;
  frameNow.ctx.textBaseline = "middle";
  frameNow.ctx.fillText(text, x, y);
}

interface PlotBox {
  left: number;
  right: number;
  top: number;
  bottom: number;
}

function plotBox(width: number, height: number): PlotBox {
  return {
    left: 52,
    right: width - 18,
    top: 18,
    bottom: height - 38,
  };
}

function xOf(box: PlotBox, x: number, xMax: number): number {
  return box.left + (x / xMax) * (box.right - box.left);
}

function yOf(box: PlotBox, y: number, yMin: number, yMax: number): number {
  return box.bottom - ((y - yMin) / (yMax - yMin)) * (box.bottom - box.top);
}

function drawAxes(
  frameNow: Frame,
  box: PlotBox,
  xMin: number,
  xMax: number,
  xLabel: string,
  yLabel: string,
): void {
  const { ctx } = frameNow;
  ctx.strokeStyle = frameNow.muted;
  ctx.globalAlpha = 0.55;
  ctx.lineWidth = 1;
  ctx.beginPath();
  ctx.moveTo(box.left, box.top);
  ctx.lineTo(box.left, box.bottom);
  ctx.lineTo(box.right, box.bottom);
  ctx.stroke();
  ctx.globalAlpha = 1;

  for (const fraction of [0, 0.5, 1]) {
    const x = box.left + fraction * (box.right - box.left);
    ctx.strokeStyle = frameNow.muted;
    ctx.globalAlpha = 0.35;
    ctx.beginPath();
    ctx.moveTo(x, box.bottom);
    ctx.lineTo(x, box.bottom + 4);
    ctx.stroke();
    ctx.globalAlpha = 1;
    write(
      frameNow,
      `${Math.round(xMin + fraction * (xMax - xMin))}`,
      x,
      box.bottom + 15,
      frameNow.muted,
      "center",
    );
  }

  write(frameNow, xLabel, box.right, box.bottom + 28, frameNow.muted, "right");
  write(frameNow, yLabel, 8, box.top + 4, frameNow.muted);
}

function clampIntegerInput(
  inputElement: HTMLInputElement,
  min: number,
  max: number,
): number {
  inputElement.min = String(min);
  inputElement.max = String(max);
  const raw = inputElement.valueAsNumber;
  const value = Math.round(Number.isNaN(raw) ? min : raw);
  const clamped = Math.min(max, Math.max(min, value));
  if (value !== clamped) inputElement.value = String(clamped);
  return clamped;
}

interface SpherePoint {
  x: number;
  y: number;
  z: number;
  phase: number;
}

interface ProjectedPoint {
  x: number;
  y: number;
  depth: number;
  phase: number;
}

function startSpherical(root: HTMLElement): void {
  const canvas = root.querySelector<HTMLCanvasElement>("canvas")!;
  const lInput = input(root, "l");
  const mInput = input(root, "m");
  const lOutput = output(root, "l");
  const mOutput = output(root, "m");
  const note = reading(root);
  let angle = 0.65;
  let rotating = false;
  let animation = 0;
  let lastTime = 0;
  let dragX: number | undefined;

  function quantumNumbers(): [number, number] {
    const l = clampIntegerInput(lInput, 0, 4);
    const m = clampIntegerInput(mInput, -l, l);
    lOutput.value = String(l);
    mOutput.value = String(m);
    note.textContent =
      `l = ${l}, m = ${m}. El radio es proporcional a la magnitud del armónico elegido; ` +
      "el color recorre la fase compleja. Arrastra la figura o usa las flechas para girarla.";
    return [l, m];
  }

  function surface(l: number, m: number): SpherePoint[][] {
    const thetaSteps = 34;
    const phiSteps = 68;
    const values: { abs: number; phase: number }[][] = [];
    let largest = 0;

    for (let i = 0; i <= thetaSteps; i += 1) {
      const theta = (Math.PI * i) / thetaSteps;
      const row: { abs: number; phase: number }[] = [];
      for (let j = 0; j <= phiSteps; j += 1) {
        const phi = (2 * Math.PI * j) / phiSteps;
        const harmonic = sphericalHarmonic(l, m, Math.cos(theta), phi);
        row.push({ abs: harmonic.abs, phase: harmonic.phase });
        largest = Math.max(largest, harmonic.abs);
      }
      values.push(row);
    }

    return values.map((row, i) => {
      const theta = (Math.PI * i) / thetaSteps;
      const sinTheta = Math.sin(theta);
      const cosTheta = Math.cos(theta);
      return row.map((value, j) => {
        const phi = (2 * Math.PI * j) / phiSteps;
        const radius = largest === 0 ? 0 : value.abs / largest;
        return {
          x: radius * sinTheta * Math.cos(phi),
          y: radius * sinTheta * Math.sin(phi),
          z: radius * cosTheta,
          phase: value.phase,
        };
      });
    });
  }

  function project(
    point: SpherePoint,
    width: number,
    height: number,
  ): ProjectedPoint {
    const tilt = 0.48;
    const cosAngle = Math.cos(angle);
    const sinAngle = Math.sin(angle);
    const rotatedX = point.x * cosAngle - point.y * sinAngle;
    const rotatedY = point.x * sinAngle + point.y * cosAngle;
    const vertical = point.z * Math.cos(tilt) - rotatedY * Math.sin(tilt);
    const depth = rotatedY * Math.cos(tilt) + point.z * Math.sin(tilt);
    const scale = Math.min(width, height) * 0.39;
    return {
      x: width / 2 + rotatedX * scale,
      y: height / 2 - vertical * scale,
      depth,
      phase: point.phase,
    };
  }

  function draw(): void {
    const frameNow = frame(canvas);
    const { ctx, width, height } = frameNow;
    ctx.fillStyle = frameNow.bg;
    ctx.fillRect(0, 0, width, height);

    const [l, m] = quantumNumbers();
    const rows = surface(l, m);
    const projected = rows.map((row) =>
      row.map((point) => project(point, width, height)),
    );
    const triangles: {
      a: ProjectedPoint;
      b: ProjectedPoint;
      c: ProjectedPoint;
      depth: number;
      hue: number;
    }[] = [];

    for (let i = 0; i < projected.length - 1; i += 1) {
      for (let j = 0; j < projected[i].length - 1; j += 1) {
        const a = projected[i][j];
        const b = projected[i + 1][j];
        const c = projected[i + 1][j + 1];
        const d = projected[i][j + 1];
        for (const triangle of [
          [a, b, c],
          [a, c, d],
        ]) {
          triangles.push({
            a: triangle[0],
            b: triangle[1],
            c: triangle[2],
            depth:
              (triangle[0].depth + triangle[1].depth + triangle[2].depth) / 3,
            hue: ((triangle[0].phase * 180) / Math.PI + 360) % 360,
          });
        }
      }
    }

    triangles.sort((first, second) => first.depth - second.depth);
    for (const triangle of triangles) {
      const light = 38 + 24 * ((triangle.depth + 1) / 2);
      ctx.beginPath();
      ctx.moveTo(triangle.a.x, triangle.a.y);
      ctx.lineTo(triangle.b.x, triangle.b.y);
      ctx.lineTo(triangle.c.x, triangle.c.y);
      ctx.closePath();
      ctx.fillStyle = `hsl(${triangle.hue}, 74%, ${light}%)`;
      ctx.fill();
      ctx.strokeStyle = "rgba(127, 127, 127, 0.12)";
      ctx.lineWidth = 0.5;
      ctx.stroke();
    }

    write(frameNow, "fase 0 → 2π", width - 14, 18, frameNow.muted, "right");
  }

  function redraw(): void {
    draw();
  }

  function rotate(time: number): void {
    if (!rotating) return;
    if (lastTime) angle += (time - lastTime) * 0.00032;
    lastTime = time;
    draw();
    animation = requestAnimationFrame(rotate);
  }

  function startRotation(): void {
    if (rotating || matchMedia("(prefers-reduced-motion: reduce)").matches)
      return;
    rotating = true;
    lastTime = 0;
    animation = requestAnimationFrame(rotate);
  }

  function stopRotation(): void {
    rotating = false;
    cancelAnimationFrame(animation);
  }

  lInput.addEventListener("input", redraw);
  mInput.addEventListener("input", redraw);

  canvas.addEventListener("pointerdown", (event) => {
    dragX = event.clientX;
    canvas.setPointerCapture(event.pointerId);
  });

  canvas.addEventListener("pointermove", (event) => {
    if (dragX === undefined) return;
    angle += (event.clientX - dragX) * 0.012;
    dragX = event.clientX;
    draw();
  });

  canvas.addEventListener("pointerup", () => {
    dragX = undefined;
  });

  canvas.addEventListener("pointercancel", () => {
    dragX = undefined;
  });

  canvas.addEventListener("keydown", (event) => {
    if (event.key !== "ArrowLeft" && event.key !== "ArrowRight") return;
    angle += event.key === "ArrowLeft" ? -0.14 : 0.14;
    event.preventDefault();
    draw();
  });

  new IntersectionObserver(([entry]) => {
    if (entry.isIntersecting) startRotation();
    else stopRotation();
  }).observe(canvas);

  watch(canvas, draw);
}

function startHydrogen(root: HTMLElement): void {
  const canvas = root.querySelector<HTMLCanvasElement>("canvas")!;
  const nInput = input(root, "n");
  const lInput = input(root, "l");
  const kind = select(root, "kind");
  const nOutput = output(root, "n");
  const lOutput = output(root, "l");
  const note = reading(root);

  function quantumNumbers(): [number, number] {
    const n = clampIntegerInput(nInput, 1, 6);
    const l = clampIntegerInput(lInput, 0, n - 1);
    nOutput.value = String(n);
    lOutput.value = String(l);
    return [n, l];
  }

  function draw(): void {
    const frameNow = frame(canvas);
    const { ctx, width, height } = frameNow;
    ctx.fillStyle = frameNow.bg;
    ctx.fillRect(0, 0, width, height);

    const [n, l] = quantumNumbers();
    const showsProbability = kind.value === "probability";
    const xMax = Math.max(12, Math.ceil(3.2 * n * n));
    const samples = 520;
    const values: number[] = [];
    let largest = 0;
    let peakRadius = 0;
    for (let i = 0; i <= samples; i += 1) {
      const r = (xMax * i) / samples;
      const radial = hydrogenRadial(n, l, r);
      const value = showsProbability ? r * r * radial * radial : radial;
      values.push(value);
      if (Math.abs(value) > largest) {
        largest = Math.abs(value);
        peakRadius = r;
      }
    }

    const box = plotBox(width, height);
    const yMin = showsProbability ? 0 : -1.08;
    const yMax = 1.08;
    drawAxes(
      frameNow,
      box,
      0,
      xMax,
      "r / a₀",
      showsProbability ? "r²|R|² (norm.)" : "R (norm.)",
    );

    for (const tick of showsProbability ? [0, 0.5, 1] : [-1, 0, 1]) {
      const y = yOf(box, tick, yMin, yMax);
      ctx.strokeStyle = frameNow.muted;
      ctx.globalAlpha = tick === 0 ? 0.45 : 0.16;
      ctx.beginPath();
      ctx.moveTo(box.left, y);
      ctx.lineTo(box.right, y);
      ctx.stroke();
      ctx.globalAlpha = 1;
      write(frameNow, `${tick}`, box.left - 8, y, frameNow.muted, "right");
    }

    ctx.beginPath();
    values.forEach((value, i) => {
      const r = (xMax * i) / samples;
      const x = xOf(box, r, xMax);
      const y = yOf(box, largest === 0 ? 0 : value / largest, yMin, yMax);
      if (i === 0) ctx.moveTo(x, y);
      else ctx.lineTo(x, y);
    });
    ctx.strokeStyle = frameNow.accent;
    ctx.lineWidth = 2;
    ctx.stroke();

    if (showsProbability) {
      ctx.lineTo(xOf(box, xMax, xMax), yOf(box, 0, yMin, yMax));
      ctx.lineTo(xOf(box, 0, xMax), yOf(box, 0, yMin, yMax));
      ctx.closePath();
      ctx.fillStyle = frameNow.accent;
      ctx.globalAlpha = 0.14;
      ctx.fill();
      ctx.globalAlpha = 1;
    }

    const mean = (3 * n * n - l * (l + 1)) / 2;
    note.textContent =
      `n = ${n}, l = ${l}. El radio medio es ⟨r⟩ = ${mean.toLocaleString("es-PE")} a₀ ` +
      `y el máximo está cerca de ${peakRadius.toFixed(1)} a₀.`;
  }

  nInput.addEventListener("input", draw);
  lInput.addEventListener("input", draw);
  kind.addEventListener("change", draw);
  watch(canvas, draw);
}

function startOscillator(root: HTMLElement): void {
  const canvas = root.querySelector<HTMLCanvasElement>("canvas")!;
  const nInput = input(root, "n");
  const kind = select(root, "kind");
  const nOutput = output(root, "n");
  const note = reading(root);

  function draw(): void {
    const frameNow = frame(canvas);
    const { ctx, width, height } = frameNow;
    ctx.fillStyle = frameNow.bg;
    ctx.fillRect(0, 0, width, height);

    const n = clampIntegerInput(nInput, 0, 10);
    nOutput.value = String(n);
    const energy = n + 0.5;
    const turning = Math.sqrt(2 * energy);
    const xMax = Math.ceil(Math.max(4, turning + 1));
    const energyMax = Math.max((xMax * xMax) / 2, energy + 0.8);
    const box = plotBox(width, height);
    const showsProbability = kind.value === "probability";

    drawAxes(frameNow, box, -xMax, xMax, "x √(mω/ħ)", "E / ħω");

    const xMap = (x: number) =>
      box.left + ((x + xMax) / (2 * xMax)) * (box.right - box.left);
    const yMap = (energyValue: number) =>
      box.bottom - (energyValue / energyMax) * (box.bottom - box.top);

    ctx.beginPath();
    for (let i = 0; i <= 300; i += 1) {
      const x = -xMax + (2 * xMax * i) / 300;
      const y = yMap((x * x) / 2);
      if (i === 0) ctx.moveTo(xMap(x), y);
      else ctx.lineTo(xMap(x), y);
    }
    ctx.strokeStyle = frameNow.muted;
    ctx.lineWidth = 1.5;
    ctx.stroke();

    ctx.fillStyle = frameNow.accent;
    ctx.globalAlpha = 0.07;
    ctx.fillRect(
      xMap(-xMax),
      box.top,
      xMap(-turning) - xMap(-xMax),
      box.bottom - box.top,
    );
    ctx.fillRect(
      xMap(turning),
      box.top,
      xMap(xMax) - xMap(turning),
      box.bottom - box.top,
    );
    ctx.globalAlpha = 1;

    ctx.strokeStyle = frameNow.accent;
    ctx.globalAlpha = 0.38;
    ctx.setLineDash([5, 5]);
    for (const x of [-turning, turning]) {
      ctx.beginPath();
      ctx.moveTo(xMap(x), box.top);
      ctx.lineTo(xMap(x), box.bottom);
      ctx.stroke();
    }
    ctx.setLineDash([]);
    ctx.globalAlpha = 1;

    ctx.strokeStyle = frameNow.accent;
    ctx.globalAlpha = 0.45;
    ctx.beginPath();
    ctx.moveTo(xMap(-turning), yMap(energy));
    ctx.lineTo(xMap(turning), yMap(energy));
    ctx.stroke();
    ctx.globalAlpha = 1;

    const samples = 520;
    const values: number[] = [];
    let largest = 0;
    for (let i = 0; i <= samples; i += 1) {
      const x = -xMax + (2 * xMax * i) / samples;
      const wave = oscillatorWavefunction(n, x);
      const value = showsProbability ? wave * wave : wave;
      values.push(value);
      largest = Math.max(largest, Math.abs(value));
    }

    const amplitude = energyMax * 0.11;
    ctx.beginPath();
    values.forEach((value, i) => {
      const x = -xMax + (2 * xMax * i) / samples;
      const lifted = energy + (amplitude * value) / largest;
      if (i === 0) ctx.moveTo(xMap(x), yMap(lifted));
      else ctx.lineTo(xMap(x), yMap(lifted));
    });
    ctx.strokeStyle = frameNow.fg;
    ctx.lineWidth = 2;
    ctx.stroke();

    if (showsProbability) {
      ctx.lineTo(xMap(xMax), yMap(energy));
      ctx.lineTo(xMap(-xMax), yMap(energy));
      ctx.closePath();
      ctx.fillStyle = frameNow.fg;
      ctx.globalAlpha = 0.12;
      ctx.fill();
      ctx.globalAlpha = 1;
    }

    write(
      frameNow,
      `E = ${n === 0 ? "1/2" : `${2 * n + 1}/2`} ħω`,
      box.right,
      box.top + 4,
      frameNow.muted,
      "right",
    );
    note.textContent =
      `n = ${n}, E = ${2 * n + 1}ħω/2. La función tiene ${n} ` +
      `${n === 1 ? "nodo" : "nodos"}; las líneas de puntos marcan los retrocesos clásicos ±√(2E).`;
  }

  nInput.addEventListener("input", draw);
  kind.addEventListener("change", draw);
  watch(canvas, draw);
}

for (const root of document.querySelectorAll<HTMLElement>(
  ".quantum-explorer",
)) {
  if (root.dataset.mode === "spherical") startSpherical(root);
  else if (root.dataset.mode === "hydrogen") startHydrogen(root);
  else if (root.dataset.mode === "oscillator") startOscillator(root);
}
