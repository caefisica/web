// Replaces the browser's controls on a talk's mp4 with the site's own: play,
// volume, a timeline with what is buffered and a time preview, speed, picture
// in picture and full screen. The controls hide after two idle seconds while
// the video plays. The video remembers where it stopped, so a two-hour talk
// resumes on the next visit. Without this script the browser's controls stay.
import {
  addControls,
  clock,
  icon,
  RATES,
  type Controls,
} from "./video/controls";
import { load, save } from "./video/memory";
import { followTrack } from "./video/track";

const IDLE_MS = 2000;
const RATE_KEY = "video:rate";
/** A position this close to either end, in seconds, is not worth resuming. */
const RESUME_MARGIN = 30;
/** How far the video plays, in seconds, between two saves of its position. */
const SAVE_EVERY = 5;

interface Player {
  root: HTMLElement;
  video: HTMLVideoElement;
  controls: Controls;
  /** Shows the controls, and hides them again when the video plays on. */
  wake: () => void;
}

function enhance(root: HTMLElement, video: HTMLVideoElement): void {
  video.controls = false;
  root.tabIndex = 0;
  root.setAttribute("role", "region");
  root.setAttribute("aria-label", video.getAttribute("aria-label") ?? "Video");
  root.dataset.status = "ready";

  const player: Player = {
    root,
    video,
    controls: addControls(root),
    wake: startIdle(root, video),
  };
  startPlay(player);
  startResume(player);
  startTimeline(player);
  startVolume(player);
  startRate(player);
  startScreens(player);
  startKeys(player);
}

function startIdle(root: HTMLElement, video: HTMLVideoElement): () => void {
  let timer = 0;
  const wake = () => {
    delete root.dataset.idle;
    clearTimeout(timer);
    if (!video.paused)
      timer = window.setTimeout(() => (root.dataset.idle = ""), IDLE_MS);
  };

  root.addEventListener("pointermove", wake);
  root.addEventListener("focusin", wake);
  return wake;
}

function toggle(video: HTMLVideoElement): void {
  if (video.paused) void video.play();
  else video.pause();
}

function seek({ video, wake }: Player, time: number): void {
  if (!video.duration) return;
  video.currentTime = Math.min(video.duration, Math.max(0, time));
  wake();
}

function startPlay({ root, video, controls, wake }: Player): void {
  const { start, play } = controls;

  video.addEventListener("play", () => {
    root.dataset.status = "playing";
    play.innerHTML = icon("pause");
    play.setAttribute("aria-label", "Pausar");
    wake();
  });
  video.addEventListener("pause", () => {
    root.dataset.status = "paused";
    play.innerHTML = icon("play");
    play.setAttribute("aria-label", "Reproducir");
    wake();
  });

  video.addEventListener("click", () => toggle(video));
  play.addEventListener("click", () => toggle(video));
  start.addEventListener("click", () => {
    void video.play();
    root.focus({ preventScroll: true });
  });
}

function startResume({ root, video, controls }: Player): void {
  const key = `video:${root.dataset.key}`;
  const resume = Number(load(key)) || 0;
  let saved = 0;

  const label = () => {
    const action = resume ? `Continuar desde ${clock(resume)}` : "Reproducir";
    const length = video.duration ? ` · ${clock(video.duration)}` : "";
    controls.start.innerHTML = `${icon("play")}<span>${action}${length}</span>`;
  };
  const remember = () => {
    const time = video.currentTime;
    const isWorthIt =
      time > RESUME_MARGIN && time < video.duration - RESUME_MARGIN;
    save(key, isWorthIt ? String(Math.floor(time)) : null);
  };

  video.addEventListener("loadedmetadata", () => {
    if (resume && resume < video.duration - RESUME_MARGIN)
      video.currentTime = resume;
    label();
  });
  video.addEventListener("timeupdate", () => {
    if (Math.abs(video.currentTime - saved) < SAVE_EVERY) return;
    saved = video.currentTime;
    remember();
  });

  video.addEventListener("pause", remember);
  video.addEventListener("ended", () => save(key, null));
  window.addEventListener("pagehide", remember);
  label();
}

function startTimeline(player: Player): void {
  const { video, controls } = player;
  const { progress, played, buffered, elapsed, remaining, preview } =
    controls.timeline;

  const drawTime = () => {
    const length = video.duration || 0;
    const time = video.currentTime;
    elapsed.textContent = clock(time);
    remaining.textContent = `−${clock(length - time)}`;
    played.style.width = length ? `${(time / length) * 100}%` : "0";

    progress.setAttribute("aria-valuemax", String(Math.floor(length)));
    progress.setAttribute("aria-valuenow", String(Math.floor(time)));
    progress.setAttribute(
      "aria-valuetext",
      `${clock(time)} de ${clock(length)}`,
    );
  };
  const drawBuffer = () => {
    const range = playedRange(video);
    if (!range || !video.duration) return;
    const [from, to] = range;
    buffered.style.left = `${(from / video.duration) * 100}%`;
    buffered.style.width = `${((to - from) / video.duration) * 100}%`;
  };
  const drawPreview = (fraction: number) => {
    if (!video.duration) return;
    preview.line.style.left = preview.time.style.left = `${fraction * 100}%`;
    preview.time.innerHTML = `<b>${clock(fraction * video.duration)}</b> / ${clock(video.duration)}`;
  };

  video.addEventListener("loadedmetadata", drawTime);
  video.addEventListener("timeupdate", drawTime);
  video.addEventListener("progress", drawBuffer);
  drawTime();

  followTrack(
    progress,
    "across",
    (fraction) => seek(player, fraction * video.duration),
    drawPreview,
  );
  progress.addEventListener("keydown", (e) => {
    if (e.key === "Home") seek(player, 0);
    else if (e.key === "End") seek(player, video.duration);
    else return;
    e.preventDefault();
  });
}

/** The buffered range that holds the playhead, or the last one. */
function playedRange(
  video: HTMLVideoElement,
): [from: number, to: number] | undefined {
  const { buffered, currentTime } = video;
  if (!buffered.length) return undefined;

  let at = buffered.length - 1;
  for (let i = 0; i < buffered.length; i++) {
    if (buffered.start(i) <= currentTime && currentTime <= buffered.end(i))
      at = i;
  }
  return [buffered.start(at), buffered.end(at)];
}

function startVolume({ video, controls }: Player): void {
  const { mute, track, fill } = controls.volume;

  const draw = () => {
    const volume = video.muted ? 0 : video.volume;
    fill.style.height = `${volume * 100}%`;
    track.setAttribute("aria-valuenow", String(Math.round(volume * 100)));
    mute.innerHTML = icon(volume ? "sound" : "muted");
    mute.setAttribute("aria-label", volume ? "Silenciar" : "Activar sonido");
  };
  const set = (volume: number) => {
    video.volume = Math.min(1, Math.max(0, volume));
    video.muted = video.volume === 0;
  };

  video.addEventListener("volumechange", draw);
  draw();

  mute.addEventListener("click", () => {
    const isSilent = video.muted || video.volume === 0;
    video.muted = !isSilent;
    if (isSilent && video.volume === 0) video.volume = 1;
  });
  followTrack(track, "up", set);
  track.addEventListener("keydown", (e) => {
    const values: Record<string, number> = {
      ArrowUp: video.volume + 0.1,
      ArrowRight: video.volume + 0.1,
      ArrowDown: video.volume - 0.1,
      ArrowLeft: video.volume - 0.1,
      Home: 0,
      End: 1,
    };
    if (!(e.key in values)) return;
    set(values[e.key]);
    e.preventDefault();
    e.stopPropagation();
  });
}

function startRate({ video, controls }: Player): void {
  const { rate } = controls;
  const saved = Number(load(RATE_KEY));
  video.playbackRate = RATES.includes(saved) ? saved : 1;
  rate.value = String(video.playbackRate);

  rate.addEventListener("change", () => {
    video.playbackRate = Number(rate.value);
    save(RATE_KEY, rate.value);
  });
}

function startScreens({ root, video, controls }: Player): void {
  const { pip, full } = controls;
  pip.addEventListener("click", () =>
    document.pictureInPictureElement
      ? document.exitPictureInPicture()
      : video.requestPictureInPicture(),
  );
  full.addEventListener("click", () =>
    document.fullscreenElement
      ? document.exitFullscreen()
      : root.requestFullscreen(),
  );
  video.addEventListener("dblclick", () => full.click());
}

/** Keys act while focus is anywhere in the player, except in the speed menu. */
function startKeys(player: Player): void {
  const { root, video, controls, wake } = player;
  const { rate, pip, full, volume } = controls;
  const skip = (seconds: number) => () =>
    seek(player, video.currentTime + seconds);

  const keys: Record<string, () => void> = {
    " ": () => toggle(video),
    k: () => toggle(video),
    m: () => volume.mute.click(),
    f: () => full.click(),
    arrowleft: skip(-5),
    arrowright: skip(5),
    j: skip(-10),
    l: skip(10),
  };
  if (document.pictureInPictureEnabled) keys.p = () => pip.click();
  for (let tenth = 0; tenth < 10; tenth++) {
    keys[tenth] = () => seek(player, (tenth / 10) * video.duration);
  }

  root.addEventListener("keydown", (e) => {
    if (e.target === rate || e.metaKey || e.ctrlKey || e.altKey) return;
    // A space on a button presses that button.
    if (e.key === " " && e.target instanceof HTMLButtonElement) return;
    const act = keys[e.key.toLowerCase()];
    if (!act) return;

    act();
    e.preventDefault();
    wake();
  });
}

for (const root of document.querySelectorAll<HTMLElement>(".video[data-key]")) {
  const video = root.querySelector("video");
  if (video) enhance(root, video);
}
