// Two views of one thing, such as a row and its dot on a map, light together:
// the pointer or the focus on one marks every element with the same data-pair.
for (const root of document.querySelectorAll<HTMLElement>("[data-pairs]")) {
  const members = [...root.querySelectorAll<HTMLElement>("[data-pair]")];

  const light = (target: EventTarget | null) => {
    const pair =
      target instanceof Element &&
      target.closest<HTMLElement>("[data-pair]")?.dataset.pair;
    for (const member of members)
      member.classList.toggle("is-lit", member.dataset.pair === pair);
  };

  root.addEventListener("pointerover", (event) => light(event.target));
  root.addEventListener("pointerleave", () => light(null));
  root.addEventListener("focusin", (event) => light(event.target));
  root.addEventListener("focusout", () => light(null));
}
