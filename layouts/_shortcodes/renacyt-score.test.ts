import { expect, test } from "bun:test";
import { readFileSync } from "node:fs";
import { score, type Rules } from "./renacyt-score";

const file = new URL("../../data/renacyt.yaml", import.meta.url);
const rules = Bun.YAML.parse(readFileSync(file, "utf8")) as Rules;

test("a student needs nine points of production, a graduate six", () => {
  const student = score(rules, "estudiante", { q2: 2 });
  expect(student).toMatchObject({ total: 9, workMissing: 1, level: null });

  expect(score(rules, "estudiante", { q1: 2 }).level).toBe("Nivel VII");
  expect(score(rules, "titulo", { q3: 2 }).level).toBe("Nivel VII");
});

test("supervised theses and degrees never stand in for production", () => {
  const adviser = score(rules, "doctor", { "tesis-doctorado": 5, q1: 1 });
  expect(adviser).toMatchObject({ total: 25, workMissing: 1, level: null });
});

test("enough production with a low total still has no level", () => {
  const result = score(rules, "bachiller", { q3: 2 });
  expect(result).toMatchObject({ level: null, next: { missing: 2 } });
});

test("proceedings, books and theses stop at ten points each", () => {
  const result = score(rules, "magister", {
    actas: 30,
    libro: 4,
    capitulo: 9,
    "tesis-pregrado": 100,
  });
  expect(result).toMatchObject({ total: 36, level: "Nivel V" });
});

test("a level starts at its own first point and the last has no next", () => {
  expect(score(rules, "doctor", { q1: 8 })).toMatchObject({
    level: "Nivel IV",
    next: { name: "Nivel III", missing: 20 },
  });
  expect(score(rules, "doctor", { q1: 38 })).toMatchObject({
    level: "Distinguido",
    next: null,
  });
});
