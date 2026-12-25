// The address follows the open view of a .views block, so a copied link opens
// the same one, such as /oportunidades/#calendario.
const tabs = document.querySelectorAll<HTMLInputElement>(
  '.views input[name="vista"]',
);

function openLinked(): void {
  const id = decodeURIComponent(location.hash.slice(1));
  for (const tab of tabs) if (tab.value === id) tab.checked = true;
}

for (const tab of tabs) {
  tab.addEventListener("change", () =>
    history.replaceState(history.state, "", `#${tab.value}`),
  );
}
addEventListener("hashchange", openLinked);
openLinked();

export {};
