// The courses of the plan and how they lead to each other.

export type Role = "self" | "before" | "after";

export interface Course {
  id: string;
  link: HTMLAnchorElement;
  needs: string[];
  lane: number;
  row: number;
}

export interface Reached {
  role: Role;
  distance: number;
}

export function readCourses(board: HTMLElement): Map<string, Course> {
  const courses = new Map<string, Course>();
  [...board.children].forEach((cycle, row) => {
    for (const link of cycle.querySelectorAll<HTMLAnchorElement>("a")) {
      const id = link.dataset.course ?? "";
      const needs = (link.dataset.needs ?? "").split(" ").filter(Boolean);
      const lane = Number(link.parentElement?.style.getPropertyValue("--lane"));
      courses.set(id, { id, link, needs, lane, row });
    }
  });
  return courses;
}

/** The courses joined to one, by how many lines away they are. */
export function reach(
  courses: Map<string, Course>,
  id: string,
): Map<string, Reached> {
  const reached = new Map<string, Reached>([
    [id, { role: "self", distance: 0 }],
  ]);

  const walk = (role: Role, next: (course: Course) => string[]) => {
    let edge = [id];
    for (let distance = 1; edge.length; distance += 1) {
      edge = edge
        .flatMap((at) => {
          const course = courses.get(at);
          return course ? next(course) : [];
        })
        .filter((at) => courses.has(at) && !reached.has(at));
      for (const at of edge) reached.set(at, { role, distance });
    }
  };

  walk("before", (course) => course.needs);
  walk("after", (course) =>
    [...courses.values()]
      .filter((other) => other.needs.includes(course.id))
      .map((other) => other.id),
  );
  return reached;
}
