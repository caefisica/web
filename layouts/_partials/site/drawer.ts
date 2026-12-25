// The main menu is a drawer on narrow screens only.
const menu = document.getElementById("main-menu");

matchMedia("(width >= 48rem)").addEventListener("change", (event) => {
  if (event.matches && menu?.matches(":popover-open")) menu.hidePopover();
});

export {};
