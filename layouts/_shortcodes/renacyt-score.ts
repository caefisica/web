// The rules of data/renacyt.yaml, applied to what a person has done.
export interface Rules {
  degrees: { id: string; points: number }[];
  groups: {
    work?: boolean;
    max?: number;
    items: { id: string; points: number }[];
  }[];
  work_min: number;
  work_min_student: number;
  levels: { name: string; from: number }[];
}

export interface Score {
  total: number;
  /** Production points still missing for any level. */
  workMissing: number;
  /** The level reached, or null when the request would be refused. */
  level: string | null;
  /** The next level and the points it is away, or null at the last one. */
  next: { name: string; missing: number } | null;
}

export function score(
  rules: Rules,
  degree: string,
  counts: Record<string, number>,
): Score {
  let total = rules.degrees.find(({ id }) => id === degree)!.points;
  let work = 0;

  for (const group of rules.groups) {
    const sum = group.items.reduce(
      (points, item) => points + item.points * (counts[item.id] ?? 0),
      0,
    );
    const counted = Math.min(sum, group.max ?? Infinity);
    total += counted;
    if (group.work) work += counted;
  }

  const workMin =
    degree === "estudiante" ? rules.work_min_student : rules.work_min;
  const workMissing = Math.max(0, workMin - work);
  const reached = rules.levels.filter(({ from }) => total >= from);
  const next = rules.levels[reached.length];

  return {
    total,
    workMissing,
    level: workMissing ? null : (reached[reached.length - 1]?.name ?? null),
    next: next ? { name: next.name, missing: next.from - total } : null,
  };
}
