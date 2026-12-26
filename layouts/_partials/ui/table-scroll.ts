// Safari does not let the keyboard focus a scrolling box without a tabindex.
const focusWhenScrollable = new ResizeObserver((entries) => {
  const boxes = entries.map(({ target }) => target as HTMLElement);
  // All are read before any is written: a write makes the next read lay out the page again.
  const areWide = boxes.map((box) => box.scrollWidth > box.clientWidth);

  boxes.forEach((box, i) => {
    if (areWide[i]) box.tabIndex = 0;
    else box.removeAttribute("tabindex");
  });
});

for (const box of document.querySelectorAll(
  ".math-scroll, .table-scroll, .opp-cal-wrap",
)) {
  focusWhenScrollable.observe(box);
}
