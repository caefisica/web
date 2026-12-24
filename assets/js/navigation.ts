// A data-toggle button opens the .disclosure whose id it names. CSS animates
// the height and hides the folded content by data-open.
for (const button of document.querySelectorAll<HTMLButtonElement>(
  "[data-toggle]",
)) {
  const target = document.getElementById(button.dataset.toggle ?? "");
  if (!target) continue;
  button.addEventListener("click", () => {
    const open = button.getAttribute("aria-expanded") !== "true";
    button.setAttribute("aria-expanded", String(open));
    target.dataset.open = String(open);
  });
}

// The main menu is a drawer on narrow screens only.
const menu = document.getElementById("main-menu");
window.matchMedia("(width >= 48rem)").addEventListener("change", (event) => {
  if (event.matches && menu?.matches(":popover-open")) menu.hidePopover();
});
