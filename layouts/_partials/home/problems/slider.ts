// The sliders that change a drawing, and what each says about its value.

const READINGS: Record<string, (value: number) => string> = {
  "scene-polarizadores": (degrees) => {
    const passed = Math.sin((degrees * Math.PI) / 90) ** 2 / 8;
    return `${degrees}°: pasa el ${decimal(passed * 100, 1)} %`;
  },
  "scene-cruz-del-sur": readLatitude,
  "scene-momia": (years) =>
    `${years} años: queda el ${decimal(100 * 2 ** (-years / 5570), 0)} %`,
  "scene-gas": (celsius) =>
    `${celsius} °C: ${times((celsius + 273) / 293, 2)} el volumen`,
  "scene-estrellas": (width) => `${times(width, 1)} el diámetro`,
};

function decimal(value: number, digits: number) {
  return value.toLocaleString("es-PE", { maximumFractionDigits: digits });
}

function times(value: number, digits: number) {
  return `${decimal(value, digits)} ${value === 1 ? "vez" : "veces"}`;
}

function readLatitude(degrees: number) {
  const place = degrees < 0 ? `${-degrees}° sur` : `${degrees}° norte`;
  if (degrees === -12) return `${place}, como en Lima: sale completa`;
  if (degrees <= 26) return `${place}: sale completa`;
  // Its northernmost star is 57° south of the equator of the sky.
  return `${place}: ${degrees < 33 ? "sale solo una parte" : "ya no sale"}`;
}

/** --value is what the slider of a scene marks. */
export function startSlider(input: HTMLInputElement) {
  const scene = input.closest<HTMLElement>(".home-scene");
  const reading = scene?.querySelector("output");
  const name = [...(scene?.classList ?? [])].find((one) => one in READINGS);
  if (!scene || !reading || !name) return;

  input.addEventListener("input", () => {
    scene.style.setProperty("--value", input.value);
    // The change that answers the problem is slow. A hand on the slider is not.
    scene.classList.add("is-held");
    reading.textContent = READINGS[name](Number(input.value));
  });
}
