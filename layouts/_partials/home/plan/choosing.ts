// How a reader chooses a course: the pointer, the keyboard or a finger.

const HOVER_INTENT_MS = 70;

export function listen(
  board: HTMLElement,
  choose: (id: string) => void,
  current: () => string,
) {
  const courseAt = (target: EventTarget | null) =>
    target instanceof Element
      ? target.closest<HTMLElement>("[data-course]")?.dataset.course
      : undefined;
  let intent = 0;
  let isTouch = false;
  let beforeTouch = "";

  // A short wait lets the pointer cross other courses on its way to the card.
  board.addEventListener("pointerover", (event) => {
    if (event.pointerType !== "mouse") return;
    clearTimeout(intent);
    const id = courseAt(event.target);
    if (id) intent = window.setTimeout(() => choose(id), HOVER_INTENT_MS);
  });
  board.addEventListener("pointerleave", () => clearTimeout(intent));

  board.addEventListener("pointerdown", (event) => {
    isTouch = event.pointerType !== "mouse";
    beforeTouch = current();
  });
  board.addEventListener("focusin", (event) => {
    const id = courseAt(event.target);
    if (id) choose(id);
  });

  // A finger has no hover: the first tap shows the course and the second opens it.
  board.addEventListener("click", (event) => {
    const id = courseAt(event.target);
    if (!id || !isTouch || event.detail === 0 || id === beforeTouch) return;
    event.preventDefault();
    choose(id);
  });
}
