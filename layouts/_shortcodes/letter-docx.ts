// Writes a letter as a Word document. Each part of the letter is a paragraph style, so whoever opens the file changes its look from Word's own list of styles.
import { strToU8, zipSync } from "fflate";

import {
  signerColumns,
  signerRows,
  signersTitle,
  type Letter,
  type Paragraph,
  type Part,
  type Run,
} from "./letter-model";

const HEADER = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';
const OFFICE = "http://schemas.openxmlformats.org";
const WORD = `xmlns:w="${OFFICE}/wordprocessingml/2006/main"`;
const RELATIONS = `${OFFICE}/officeDocument/2006/relationships`;
const WORD_TYPE =
  "application/vnd.openxmlformats-officedocument.wordprocessingml";

const styleOf: Record<Part, string> = {
  date: "Fecha",
  to: "Destinatario",
  subject: "Asunto",
  body: "Normal",
  sign: "Firma",
};

// Control characters are not allowed in XML, and a paste can carry them.
const escape = (text: string): string =>
  text
    // oxlint-disable-next-line no-control-regex
    .replace(/[\u0000-\u0008\u000B\u000C\u000E-\u001F]/g, "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;");

function runXml({ text, blank }: Run): string {
  const look = blank ? '<w:rPr><w:highlight w:val="yellow"/></w:rPr>' : "";
  const lines = text
    .split("\n")
    .map((line) => `<w:t xml:space="preserve">${escape(line)}</w:t>`);

  return `<w:r>${look}${lines.join("<w:br/>")}</w:r>`;
}

const paragraphXml = (style: string, runs: Run[], extra = ""): string =>
  `<w:p><w:pPr><w:pStyle w:val="${style}"/>${extra}</w:pPr>${runs.map(runXml).join("")}</w:p>`;

const plain = (text: string): Run[] => [{ text, blank: false }];

/** The first line of the signature carries the rule to sign on. */
function letterXml(paragraphs: Paragraph[]): string {
  return paragraphs
    .map(({ part, runs }, i) => {
      const signsHere = part === "sign" && paragraphs[i - 1]?.part !== "sign";
      const isLastTo = part === "to" && paragraphs[i + 1]?.part !== "to";

      if (signsHere) return paragraphXml("Nombre", runs);
      return paragraphXml(
        styleOf[part],
        runs,
        isLastTo ? '<w:spacing w:after="360"/>' : "",
      );
    })
    .join("");
}

/** In twentieths of a point, one for each of signerColumns. */
const columnWidths = [600, 4270, 1500, 2700];

function signersXml(subject: Run[]): string {
  const cell = (width: number, text: string, style: string) =>
    `<w:tc><w:tcPr><w:tcW w:w="${width}" w:type="dxa"/><w:vAlign w:val="center"/></w:tcPr>${paragraphXml(style, plain(text))}</w:tc>`;

  const row = (texts: string[], style: string, isHeader: boolean) =>
    `<w:tr><w:trPr><w:cantSplit/><w:trHeight w:val="500" w:hRule="atLeast"/>${isHeader ? "<w:tblHeader/>" : ""}</w:trPr>${columnWidths
      .map((width, i) => cell(width, texts[i] ?? "", style))
      .join("")}</w:tr>`;

  const head = row(signerColumns, "Encabezado", true);
  const rows = Array.from({ length: signerRows }, (_, i) =>
    row([String(i + 1)], "Celda", false),
  );
  const grid = columnWidths
    .map((width) => `<w:gridCol w:w="${width}"/>`)
    .join("");
  const totalWidth = columnWidths.reduce((sum, width) => sum + width, 0);

  return [
    paragraphXml("Destinatario", plain(signersTitle), "<w:pageBreakBefore/>"),
    paragraphXml("Asunto", subject),
    `<w:tbl><w:tblPr><w:tblStyle w:val="Firmas"/><w:tblW w:w="${totalWidth}" w:type="dxa"/><w:tblLayout w:type="fixed"/></w:tblPr><w:tblGrid>${grid}</w:tblGrid>${head}${rows.join("")}</w:tbl>`,
    // Word wants a paragraph after a table that ends the document.
    paragraphXml("Celda", []),
  ].join("");
}

function documentXml({ paragraphs, signers }: Letter): string {
  const subject = paragraphs.find(({ part }) => part === "subject")?.runs ?? [];
  const page =
    '<w:sectPr><w:pgSz w:w="11906" w:h="16838"/><w:pgMar w:top="1418" w:right="1418" w:bottom="1134" w:left="1418" w:header="709" w:footer="709" w:gutter="0"/></w:sectPr>';

  return `${HEADER}<w:document ${WORD}><w:body>${letterXml(paragraphs)}${signers ? signersXml(subject) : ""}${page}</w:body></w:document>`;
}

const style = (name: string, paragraph: string, run = ""): string =>
  `<w:style w:type="paragraph" w:customStyle="1" w:styleId="${name}"><w:name w:val="${name}"/><w:basedOn w:val="Normal"/><w:qFormat/><w:pPr>${paragraph}</w:pPr><w:rPr>${run}</w:rPr></w:style>`;

const thinLine = (side: string): string =>
  `<w:${side} w:val="single" w:sz="4" w:space="6" w:color="808080"/>`;

const cellLines = ["top", "left", "bottom", "right", "insideH", "insideV"]
  .map(
    (side) =>
      `<w:${side} w:val="single" w:sz="4" w:space="0" w:color="A6A6A6"/>`,
  )
  .join("");

const stylesXml = `${HEADER}<w:styles ${WORD}>${[
  '<w:docDefaults><w:rPrDefault><w:rPr><w:rFonts w:ascii="Calibri" w:hAnsi="Calibri" w:eastAsia="Calibri" w:cs="Calibri"/><w:sz w:val="23"/><w:szCs w:val="23"/><w:lang w:val="es-PE"/></w:rPr></w:rPrDefault><w:pPrDefault/></w:docDefaults>',
  '<w:style w:type="paragraph" w:default="1" w:styleId="Normal"><w:name w:val="Normal"/><w:qFormat/><w:pPr><w:spacing w:after="200" w:line="288" w:lineRule="auto"/></w:pPr></w:style>',
  style("Fecha", '<w:spacing w:after="480"/><w:jc w:val="right"/>'),
  style("Destinatario", '<w:spacing w:after="0"/>', "<w:b/>"),
  style(
    "Asunto",
    `<w:pBdr>${thinLine("bottom")}</w:pBdr><w:spacing w:after="300"/>`,
  ),
  style(
    "Nombre",
    `<w:keepNext/><w:pBdr>${thinLine("top")}</w:pBdr><w:spacing w:before="1300" w:after="0"/><w:ind w:right="4900"/>`,
    "<w:b/>",
  ),
  style("Firma", '<w:keepLines/><w:spacing w:after="0"/>'),
  style("Encabezado", '<w:spacing w:after="0" w:line="240"/>', "<w:b/>"),
  style("Celda", '<w:spacing w:after="0" w:line="240"/>'),
  `<w:style w:type="table" w:customStyle="1" w:styleId="Firmas"><w:name w:val="Firmas"/><w:tblPr><w:tblBorders>${cellLines}</w:tblBorders><w:tblCellMar><w:left w:w="100" w:type="dxa"/><w:right w:w="100" w:type="dxa"/></w:tblCellMar></w:tblPr></w:style>`,
].join("")}</w:styles>`;

const contentTypes = `${HEADER}<Types xmlns="${OFFICE}/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/word/document.xml" ContentType="${WORD_TYPE}.document.main+xml"/><Override PartName="/word/styles.xml" ContentType="${WORD_TYPE}.styles+xml"/><Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/></Types>`;

const relations = (targets: Record<string, string>): string =>
  `${HEADER}<Relationships xmlns="${OFFICE}/package/2006/relationships">${Object.entries(
    targets,
  )
    .map(
      ([target, type], i) =>
        `<Relationship Id="rId${i + 1}" Type="${type}" Target="${target}"/>`,
    )
    .join("")}</Relationships>`;

const coreXml = (title: string): string =>
  `${HEADER}<cp:coreProperties xmlns:cp="${OFFICE}/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:title>${escape(title)}</dc:title><dc:language>es-PE</dc:language></cp:coreProperties>`;

export function docxOf(letter: Letter): Uint8Array {
  const files = {
    "[Content_Types].xml": contentTypes,
    "_rels/.rels": relations({
      "word/document.xml": `${RELATIONS}/officeDocument`,
      "docProps/core.xml": `${OFFICE}/package/2006/relationships/metadata/core-properties`,
    }),
    "word/_rels/document.xml.rels": relations({
      "styles.xml": `${RELATIONS}/styles`,
    }),
    "word/document.xml": documentXml(letter),
    "word/styles.xml": stylesXml,
    "docProps/core.xml": coreXml(letter.title),
  };

  return zipSync(
    Object.fromEntries(
      Object.entries(files).map(([path, xml]) => [path, strToU8(xml)]),
    ),
  );
}
