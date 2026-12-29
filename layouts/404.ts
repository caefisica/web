import params from "@params";
import { matchingChapter } from "./_partials/docs/bookmarks";

const link = document.querySelector<HTMLAnchorElement>("#chapter-link");
const chapter = matchingChapter(location.pathname, params.chapters.split("\n"));
if (link && chapter) {
  link.href = chapter + location.hash;
  link.classList.remove("hidden");
}
