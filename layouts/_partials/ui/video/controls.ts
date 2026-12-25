// The elements of the player's controls. video.ts makes them work.

export const RATES = [0.75, 1, 1.25, 1.5, 1.75, 2];

const ICONS = {
  play: '<path d="M4 2.5v11l9-5.5z"/>',
  pause: '<path d="M4 2h3v12H4zm5 0h3v12H9z"/>',
  sound:
    '<path d="M2 6h3l4-3.5v11L5 10H2z"/><path d="M11 5a4 4 0 0 1 0 6" fill="none" stroke="currentColor" stroke-width="1.5"/>',
  muted:
    '<path d="M2 6h3l4-3.5v11L5 10H2z"/><path d="m11 6 4 4m0-4-4 4" fill="none" stroke="currentColor" stroke-width="1.5"/>',
  pip: '<path d="M1.5 3h13v10h-13z" fill="none" stroke="currentColor" stroke-width="1.5"/><path d="M8 8h5v4H8z"/>',
  full: '<path d="M2 6V2h4M10 2h4v4M14 10v4h-4M6 14H2v-4" fill="none" stroke="currentColor" stroke-width="1.5"/>',
};

export function icon(name: keyof typeof ICONS): string {
  return `<svg width="16" height="16" viewBox="0 0 16 16" aria-hidden="true" focusable="false">${ICONS[name]}</svg>`;
}

export function clock(seconds: number): string {
  const s = Math.max(0, Math.floor(seconds));
  const h = Math.floor(s / 3600);
  const m = Math.floor((s % 3600) / 60);
  const pad = (n: number) => String(n).padStart(2, "0");
  return h ? `${h}:${pad(m)}:${pad(s % 60)}` : `${m}:${pad(s % 60)}`;
}

function el<K extends keyof HTMLElementTagNameMap>(
  tag: K,
  className: string,
  ...children: Node[]
): HTMLElementTagNameMap[K] {
  const node = document.createElement(tag);
  node.className = className;
  node.append(...children);
  return node;
}

function iconButton(
  className: string,
  label: string,
  name: keyof typeof ICONS,
): HTMLButtonElement {
  const button = el("button", `video-button ${className}`);
  button.type = "button";
  button.setAttribute("aria-label", label);
  button.innerHTML = icon(name);
  return button;
}

function slider(
  className: string,
  label: string,
  ...children: Node[]
): HTMLElement {
  const node = el("div", className, ...children);
  node.tabIndex = 0;
  node.setAttribute("role", "slider");
  node.setAttribute("aria-label", label);
  return node;
}

function makeVolume() {
  const fill = el("div", "video-volume-fill");
  const track = slider("video-volume-track", "Volumen", fill);
  track.setAttribute("aria-orientation", "vertical");
  track.setAttribute("aria-valuemin", "0");
  track.setAttribute("aria-valuemax", "100");

  const mute = iconButton("video-mute", "Silenciar", "sound");
  const box = el("div", "video-sound", mute, el("div", "video-volume", track));
  return { box, mute, track, fill };
}

function makeTimeline() {
  const buffered = el("div", "video-buffered");
  const played = el("div", "video-played");
  const line = el("div", "video-preview-line");
  const time = el("div", "video-preview-time");
  const mask = el("div", "video-progress-mask", buffered, played);
  const progress = slider("video-progress", "Posición", mask, line, time);

  const elapsed = el("span", "video-time");
  const remaining = el("span", "video-time");
  const box = el("div", "video-timeline", elapsed, progress, remaining);
  return {
    box,
    progress,
    buffered,
    played,
    elapsed,
    remaining,
    preview: { line, time },
  };
}

function makeRate(): HTMLSelectElement {
  const rate = el("select", "video-rate");
  rate.setAttribute("aria-label", "Velocidad");
  for (const value of RATES) rate.add(new Option(`${value}×`, String(value)));
  return rate;
}

export type Controls = ReturnType<typeof addControls>;

export function addControls(root: HTMLElement) {
  const start = el("button", "video-start");
  start.type = "button";
  const play = iconButton("video-play", "Reproducir", "play");
  const volume = makeVolume();
  const timeline = makeTimeline();
  const rate = makeRate();
  const pip = iconButton("video-pip", "Imagen en imagen", "pip");
  const full = iconButton("video-full", "Pantalla completa", "full");

  const bar = el("div", "video-controls", play, volume.box, timeline.box, rate);
  if (document.pictureInPictureEnabled) bar.append(pip);
  if (document.fullscreenEnabled) bar.append(full);
  root.append(el("div", "video-overlay"), start, bar);

  return { start, play, volume, timeline, rate, pip, full };
}
