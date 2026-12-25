export const reducedMotion = matchMedia("(prefers-reduced-motion: reduce)");

/**
 * The share of the way left that a value chasing its target covers in dt. In
 * tau it covers 63%.
 */
export function chase(dt: number, tau: number): number {
  return 1 - Math.exp(-dt / tau);
}
