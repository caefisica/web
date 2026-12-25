// The pointer, the wheel and the keys that move the view.
import type { View } from "./view";

interface Actions {
  /** The pointer is over a point, or has left the canvas. */
  hover: (at?: { x: number; y: number }) => void;
  press: (x: number, y: number) => void;
}

/** A pointer that moved more than this drags; it does not press. */
const PRESS_PX = 4;
const PAN_PX = 60;

export function listenToGestures(
  canvas: HTMLCanvasElement,
  view: View,
  hasWheelZoom: boolean,
  actions: Actions,
): void {
  const local = (e: MouseEvent): [number, number] => {
    const rect = canvas.getBoundingClientRect();
    return [e.clientX - rect.left, e.clientY - rect.top];
  };

  listenToPointers(canvas, view, local, actions);
  listenToKeys(canvas, view);

  canvas.addEventListener(
    "wheel",
    (e) => {
      // A trackpad's pinch arrives as a wheel with Ctrl held.
      if (!hasWheelZoom && !e.ctrlKey) return;
      e.preventDefault();
      const unit = e.deltaMode === 1 ? 16 : e.deltaMode === 2 ? 400 : 1;
      view.zoomBy(Math.exp((-e.deltaY * unit) / 400), ...local(e));
    },
    { passive: false },
  );
  canvas.addEventListener("dblclick", (e) => view.zoomBy(2, ...local(e)));
}

function listenToPointers(
  canvas: HTMLCanvasElement,
  view: View,
  local: (e: MouseEvent) => [number, number],
  { hover, press }: Actions,
): void {
  const pointers = new Map<number, { x: number; y: number }>();
  let moved = 0;
  let pinch = 0;

  const spread = () => {
    const [a, b] = [...pointers.values()];
    return Math.hypot(a.x - b.x, a.y - b.y);
  };
  // Two fingers zoom about the point between them.
  const zoomByPinch = () => {
    const [a, b] = [...pointers.values()];
    const now = spread();
    if (pinch > 0) view.zoomAt((a.x + b.x) / 2, (a.y + b.y) / 2, now / pinch);
    pinch = now;
    moved = Infinity;
  };

  canvas.addEventListener("pointerdown", (e) => {
    canvas.setPointerCapture(e.pointerId);
    const [x, y] = local(e);
    pointers.set(e.pointerId, { x, y });
    if (pointers.size === 1) moved = 0;
    if (pointers.size === 2) pinch = spread();
    view.stop();
  });

  canvas.addEventListener("pointermove", (e) => {
    const [x, y] = local(e);
    const last = pointers.get(e.pointerId);
    if (!last) return hover({ x, y });

    const [dx, dy] = [x - last.x, y - last.y];
    last.x = x;
    last.y = y;
    if (pointers.size === 2) return zoomByPinch();

    moved += Math.hypot(dx, dy);
    view.rotate(dx, dy);
  });

  canvas.addEventListener("pointerup", (e) => {
    pointers.delete(e.pointerId);
    if (pointers.size === 0 && moved <= PRESS_PX) press(...local(e));
  });
  canvas.addEventListener("pointercancel", (e) => pointers.delete(e.pointerId));
  canvas.addEventListener("pointerleave", () => hover());
}

function listenToKeys(canvas: HTMLCanvasElement, view: View): void {
  const keys: Record<string, () => void> = {
    ArrowLeft: () => view.rotate(PAN_PX, 0),
    ArrowRight: () => view.rotate(-PAN_PX, 0),
    ArrowUp: () => view.rotate(0, PAN_PX),
    ArrowDown: () => view.rotate(0, -PAN_PX),
    "+": () => view.zoomBy(2),
    "=": () => view.zoomBy(2),
    "-": () => view.zoomBy(0.5),
  };

  canvas.addEventListener("keydown", (e) => {
    const act = keys[e.key];
    if (!act) return;
    e.preventDefault();
    act();
  });
}
