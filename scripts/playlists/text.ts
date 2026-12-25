export function tidy(title: string): string {
  return title.replace(/\s+/g, " ").trim();
}

export function decode(text: string): string {
  const named: Record<string, string> = {
    amp: "&",
    lt: "<",
    gt: ">",
    quot: '"',
    apos: "'",
  };
  return text.replace(/&(#x?[\da-f]+|\w+);/gi, (whole, ref: string) => {
    if (ref[0] !== "#") return named[ref] ?? whole;
    return String.fromCodePoint(
      ref[1] === "x" ? parseInt(ref.slice(2), 16) : Number(ref.slice(1)),
    );
  });
}
