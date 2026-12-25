// What a letter holds, shared by the page that fills it (letter.ts) and the two sheets it leaves as (letter-docx.ts and letter-print.ts).

/** A stretch of text. A blank is a space nobody filled, and its text names it. */
export type Run = { text: string; blank: boolean };
export type Part = "date" | "to" | "subject" | "body" | "sign";
export type Paragraph = { part: Part; runs: Run[] };
export type Letter = {
  title: string;
  paragraphs: Paragraph[];
  signers: boolean;
};

export const signersTitle = "Estudiantes que firman la solicitud";
export const signerColumns = ["N.º", "Apellidos y nombres", "Código", "Firma"];
export const signerRows = 22;
