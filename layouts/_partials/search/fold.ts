// Text as a search compares it: in lower case and without accents. fold.html
// gives the exact names of a page the same form.
export function fold(text: string): string {
  return text
    .toLowerCase()
    .normalize("NFD")
    .replace(/\p{M}/gu, "")
    .replace(/\s+/g, " ");
}
