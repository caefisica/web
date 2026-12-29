import { expect, test } from "bun:test";
import { matchingChapter } from "./bookmarks";

const subject = "/apuntes/estado-s%C3%B3lido/";
const chapter = subject + "6-electrones-libres/";
const old = subject + "1-electrones-libres/";

test("a chapter can change number or lose it", () => {
  expect(matchingChapter(old, [chapter])).toBe(chapter);
  const unnumbered = subject + "electrones-libres/";
  expect(matchingChapter(old.slice(0, -1), [unnumbered])).toBe(unnumbered);
});

test("a missing page needs an unambiguous match in its own subject", () => {
  expect(
    matchingChapter(old, ["/apuntes/otra/6-electrones-libres/"]),
  ).toBeUndefined();
  expect(
    matchingChapter(old, [chapter, subject + "7-electrones-libres/"]),
  ).toBeUndefined();
  expect(matchingChapter(subject + "1-otro/", [chapter])).toBeUndefined();
});
