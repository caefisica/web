// The map of the study plan on the home page. Pointing at a course, or focusing
// it, lights every course before it and every one it opens, and the lines
// between them draw themselves outwards from it.
import { listen } from "./plan/choosing";
import { reach, readCourses, type Course, type Reached } from "./plan/courses";
import { draw, drawOutwards, light, makeCanvas, makeLines } from "./plan/lines";
import { place } from "./plan/routing";

const plan = document.querySelector<HTMLElement>(".home-plan");
const map = plan?.querySelector<HTMLElement>(".home-plan-map");
if (plan && map) start(plan, map);

function start(root: HTMLElement, board: HTMLElement) {
  const courses = readCourses(board);
  const cards = [...root.querySelectorAll<HTMLElement>("[data-card]")];
  const calm = matchMedia("(prefers-reduced-motion: reduce)");
  const canvas = makeCanvas(board);
  const lines = makeLines(canvas, courses);
  let chosen = "";

  function choose(id: string, isOpening = false) {
    if (id === chosen) return;
    chosen = id;
    const reached = reach(courses, id);
    markCourses(courses, reached, isOpening);
    for (const card of cards) {
      card.classList.toggle("is-on", card.dataset.card === id);
    }

    const fresh = lines.filter((line) => light(line, reached));
    // Where lines join, the ones that touch the chosen course stay on top.
    const near = lines.filter((line) => "near" in line.path.dataset);
    canvas.append(...near.map((line) => line.path));
    placeLit();

    if (calm.matches) return;
    for (const line of fresh) {
      if (isOpening) draw(line, "forwards", line.from.row);
      else drawOutwards(line, reached);
    }
  }

  /** Only the lit lines take room, so a path never bends around lines nobody sees. */
  function placeLit() {
    const lit = lines.filter((line) => line.path.dataset.role);
    place(lit, board, courses);
  }

  new ResizeObserver(placeLit).observe(board);
  listen(board, choose, () => chosen);
  whenSeen(board, () => {
    if (!chosen) choose(root.dataset.first ?? "", true);
  });
}

/** The opening path is drawn down the plan from its first cycle; every other one grows outwards from the chosen course. */
function markCourses(
  courses: Map<string, Course>,
  reached: Map<string, Reached>,
  isOpening: boolean,
) {
  for (const course of courses.values()) {
    const state = reached.get(course.id);
    const step = isOpening ? course.row : (state?.distance ?? 0);
    course.link.dataset.role = state?.role ?? "";
    course.link.style.setProperty("--step", String(step));
  }
}

function whenSeen(board: HTMLElement, act: () => void) {
  const seen = new IntersectionObserver(
    (entries) => {
      if (!entries.some((entry) => entry.isIntersecting)) return;
      seen.disconnect();
      act();
    },
    { rootMargin: "0px 0px -35% 0px" },
  );
  seen.observe(board);
}
