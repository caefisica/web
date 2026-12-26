// The row of exam problems on the home page has no ends. Each time it comes to
// rest, the cards are put in order again around the one in view, so there are
// always cards to its left and to its right. `order` changes only where a card
// is drawn: the choices, the focus and the running drawings stay as they are.
// Keeps the names of this file out of the global scope.
export {};

for (const gallery of document.querySelectorAll<HTMLElement>(".home-gallery")) {
  start(gallery);
}

function start(gallery: HTMLElement) {
  const track = gallery.querySelector<HTMLElement>(".home-track");
  const buttons = gallery.querySelector<HTMLElement>(".home-gallery-buttons");
  if (!track || !buttons) return;
  const cards = [...track.children] as HTMLElement[];
  const middle = Math.floor(cards.length / 2);
  // The card a button is on its way to, so quick presses add up.
  let aim: number | undefined;

  const offsetOf = (card: HTMLElement) =>
    card.getBoundingClientRect().left -
    track.getBoundingClientRect().left -
    parseFloat(getComputedStyle(track).paddingInlineStart);
  const inView = () => {
    const distances = cards.map((card) => Math.abs(offsetOf(card)));
    return distances.indexOf(Math.min(...distances));
  };
  const orderOf = (index: number) => Number(cards[index].style.order);
  // Not scrollBy: that one stops at the first card on its way.
  const scrollToCard = (index: number, behavior: ScrollBehavior) =>
    track.scrollTo({
      left: track.scrollLeft + offsetOf(cards[index]),
      behavior,
    });

  const center = (current: number) => {
    const offset = offsetOf(cards[current]);
    cards.forEach((card, index) => {
      const order = (index - current + middle + cards.length) % cards.length;
      card.style.order = String(order);
    });
    // The card stays where it was on the screen, even halfway through a move.
    track.scrollBy({
      left: offsetOf(cards[current]) - offset,
      behavior: "instant",
    });
  };

  track.addEventListener("scrollend", () => {
    aim = undefined;
    const current = inView();
    if (orderOf(current) !== middle) center(current);
  });

  buttons.addEventListener("click", (event) => {
    const button = (event.target as Element).closest<HTMLElement>("button");
    if (!button) return;
    const from = aim ?? inView();
    const next =
      (from + Number(button.dataset.step) + cards.length) % cards.length;
    const isPastEnd = Math.abs(orderOf(next) - orderOf(from)) > 1;
    if (isPastEnd) center(inView());

    aim = next;
    const calm = matchMedia("(prefers-reduced-motion: reduce)").matches;
    scrollToCard(next, calm ? "instant" : "smooth");
  });

  buttons.hidden = false;
  whenNear(gallery, () => center(0));
}

/** Putting the cards in order lays them out, which the first paint need not wait for. */
function whenNear(gallery: HTMLElement, act: () => void) {
  const near = new IntersectionObserver(
    (entries) => {
      if (!entries.some((entry) => entry.isIntersecting)) return;
      near.disconnect();
      act();
    },
    { rootMargin: "100% 0px" },
  );
  near.observe(gallery);
}
