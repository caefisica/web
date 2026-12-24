// Two views of one thing, such as a row and its dot on a map, light together:
// the pointer or the focus on one marks it and its counterparts, the elements of
// another kind with the same data-pair. Rows that share a dot do not light each
// other; the dot lights them all.
for (const root of document.querySelectorAll<HTMLElement>("[data-pairs]")) {
  const members = [
    ...root.querySelectorAll<HTMLElement | SVGElement>("[data-pair]"),
  ];

  const light = (target: EventTarget | null) => {
    const pointed =
      target instanceof Element
        ? target.closest<HTMLElement | SVGElement>("[data-pair]")
        : null;
    for (const member of members) {
      const isCounterpart =
        member.dataset.pair === pointed?.dataset.pair &&
        member.tagName !== pointed?.tagName;
      member.classList.toggle("is-lit", member === pointed || isCounterpart);
    }
  };

  root.addEventListener("pointerover", (event) => light(event.target));
  root.addEventListener("pointerleave", () => light(null));
  root.addEventListener("focusin", (event) => light(event.target));
  root.addEventListener("focusout", () => light(null));
}
