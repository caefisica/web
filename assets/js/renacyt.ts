// Adds up the points of the form on /investigacion/renacyt/ as the reader fills it.
import rules from "@params";
import { score, type Rules, type Score } from "./renacyt-score";

const form = document.querySelector<HTMLFormElement>(".renacyt")!;
const level = form.querySelector<HTMLElement>("[data-level]")!;
const total = form.querySelector<HTMLElement>("[data-total]")!;
const hint = form.querySelector<HTMLElement>("[data-hint]")!;

const number = new Intl.NumberFormat("es-PE");
const points = (n: number) =>
  `${number.format(n)} ${n === 1 ? "punto" : "puntos"}`;

function advice({ workMissing, level, next }: Score): string {
  if (workMissing) return `Faltan ${points(workMissing)} de producción`;
  if (!next) return "Pide además un índice h de 10 o más en Scopus";
  if (!level) return `Faltan ${points(next.missing)}`;
  return `A ${points(next.missing)} del ${next.name.replace("Nivel", "nivel")}`;
}

function counts(): Record<string, number> {
  const inputs = form.querySelectorAll<HTMLInputElement>(
    'input[type="number"]',
  );
  return Object.fromEntries(
    [...inputs].map((input) => [
      input.name,
      Math.max(0, Math.floor(input.valueAsNumber || 0)),
    ]),
  );
}

function update(): void {
  const degree = form.querySelector<HTMLSelectElement>("select")!.value;
  const result = score(rules as unknown as Rules, degree, counts());

  level.textContent = result.level ?? "Aún sin nivel";
  total.textContent = points(result.total);
  hint.textContent = advice(result);
  for (const step of form.querySelectorAll<HTMLElement>("[data-step]"))
    step.toggleAttribute("data-on", step.dataset.step === result.level);
}

form.addEventListener("input", update);
form.addEventListener("submit", (event) => event.preventDefault());
update();
form.querySelector<HTMLElement>(".renacyt-result")!.hidden = false;
