/**
 * Follows a pointer along a track: reports the fraction under it while the
 * button is down, and on hover when `hover` is given.
 */
export function followTrack(
  area: HTMLElement,
  direction: "across" | "up",
  set: (fraction: number) => void,
  hover?: (fraction: number) => void,
): void {
  const at = (e: PointerEvent) => {
    const box = area.getBoundingClientRect();
    const fraction =
      direction === "up"
        ? (box.bottom - e.clientY) / box.height
        : (e.clientX - box.left) / box.width;
    return Math.min(1, Math.max(0, fraction));
  };

  area.addEventListener("pointerdown", (e) => {
    if (e.button !== 0) return;
    area.setPointerCapture(e.pointerId);
    area.dataset.state = "interacting";
    set(at(e));
  });
  area.addEventListener("pointermove", (e) => {
    if (area.hasPointerCapture(e.pointerId)) set(at(e));
    hover?.(at(e));
  });

  const end = () => delete area.dataset.state;
  area.addEventListener("pointerup", end);
  area.addEventListener("pointercancel", end);
}
