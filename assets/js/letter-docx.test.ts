import { expect, test } from "bun:test";
import { strFromU8, unzipSync } from "fflate";
import { docxOf } from "./letter-docx";
import type { Letter } from "./letter-model";

const letter: Letter = {
  title: "Solicitud",
  paragraphs: [
    { part: "subject", runs: [{ text: "Asunto: aula", blank: false }] },
    {
      part: "body",
      runs: [
        { text: "Curso <A> & \u0001B\nsegunda línea", blank: false },
        { text: "[código]", blank: true },
      ],
    },
  ],
  signers: false,
};

const bodyOf = (value: Letter): string =>
  strFromU8(unzipSync(docxOf(value))["word/document.xml"]!);

test("what a person writes cannot break the document", () => {
  const xml = bodyOf(letter);

  expect(xml).toContain("Curso &lt;A&gt; &amp; B</w:t><w:br/>");
  expect(xml).not.toContain("\u0001");
});

test("only a blank nobody filled is highlighted", () => {
  const highlighted = bodyOf(letter).match(/<w:highlight.*?<\/w:r>/g);

  expect(highlighted).toHaveLength(1);
  expect(highlighted![0]).toContain("[código]");
});

test("a letter of a group carries a sheet to sign", () => {
  expect(bodyOf(letter)).not.toContain("<w:tbl>");
  expect(bodyOf({ ...letter, signers: true })).toContain("<w:tbl>");
});
