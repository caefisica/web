import params from "@params";
import type { PDFDocumentProxy, PDFPageProxy, RenderTask } from "pdfjs-dist";
import type { TextItem } from "pdfjs-dist/types/src/display/api";
import type { PdfSelectionController } from "textglide";

type PdfLib = typeof import("pdfjs-dist");

// pdf.js is about 400 kB, so it loads only when the first document opens.
let library: Promise<PdfLib> | undefined;

function loadLibrary(): Promise<PdfLib> {
  library ??= import(params.lib).then((lib: PdfLib) => {
    lib.GlobalWorkerOptions.workerSrc = params.worker;
    return lib;
  });
  return library;
}

class Viewer {
  private readonly stage: HTMLElement;
  private readonly page: HTMLElement;
  private readonly text: HTMLElement;
  private readonly status: HTMLElement;
  private readonly count: HTMLElement;
  private readonly prev: HTMLButtonElement;
  private readonly next: HTMLButtonElement;
  private loading?: Promise<void>;
  private lib?: PdfLib;
  private selection?: PdfSelectionController;
  private document?: PDFDocumentProxy;
  private task?: RenderTask;
  private drawing: Promise<void> = Promise.resolve();
  private generation = 0;
  private pageNumber = 1;
  private width = 0;

  constructor(private readonly root: HTMLElement) {
    this.stage = root.querySelector(".doc-stage")!;
    this.page = root.querySelector(".doc-page")!;
    this.text = root.querySelector("[data-pdf-text-layer]")!;
    this.status = root.querySelector(".doc-status")!;
    this.count = root.querySelector("[data-pdf-count]")!;
    this.prev = root.querySelector("[data-pdf-prev]")!;
    this.next = root.querySelector("[data-pdf-next]")!;
    this.prev.addEventListener("click", () => this.go(this.pageNumber - 1));
    this.next.addEventListener("click", () => this.go(this.pageNumber + 1));
    new ResizeObserver(() => {
      if (this.document && Math.abs(this.stage.clientWidth - this.width) > 1) {
        void this.render();
      }
    }).observe(this.stage);
  }

  load(): Promise<void> {
    this.loading ??= this.open();
    return this.loading;
  }

  private async open(): Promise<void> {
    this.root.dataset.state = "loading";
    try {
      this.lib = await loadLibrary();
      this.document = await this.lib.getDocument({
        url: this.root.dataset.pdf!,
      }).promise;
      this.root.dataset.pages = String(this.document.numPages);
      await this.render();
      this.root.dataset.state = "ready";
    } catch {
      this.root.dataset.state = "error";
      this.status.textContent =
        "No se pudo mostrar el documento. Descárgalo o ábrelo en otra pestaña.";
    }
  }

  private go(pageNumber: number): void {
    if (!this.document) return;
    if (pageNumber < 1 || pageNumber > this.document.numPages) return;
    this.pageNumber = pageNumber;
    void this.render();

    // The buttons are under the page, so the next one would open at its foot.
    if (this.stage.getBoundingClientRect().top < 0) {
      this.stage.scrollIntoView({ behavior: "instant" });
    }
  }

  // Draws run one at a time, so pages reach the screen in order; a newer request cancels the running one and skips the ones queued before it.
  private render(): Promise<void> {
    const generation = ++this.generation;
    this.task?.cancel();
    const drawn = this.drawing.then(() => {
      if (generation === this.generation) return this.draw();
    });
    this.drawing = drawn.catch(() => undefined);
    return drawn;
  }

  // The page draws on a canvas of its own and replaces the old one when it is done, so turning a
  // page never shows a blank. The canvas holds the page at the stage's width times the pixel ratio, so text stays sharp.
  private async draw(): Promise<void> {
    const document = this.document!;
    const page = await document.getPage(this.pageNumber);
    this.width = this.stage.clientWidth;
    const scale =
      (this.width / page.getViewport({ scale: 1 }).width) * devicePixelRatio;
    const viewport = page.getViewport({ scale });

    const canvas = window.document.createElement("canvas");
    canvas.width = Math.floor(viewport.width);
    canvas.height = Math.floor(viewport.height);
    this.task = page.render({ canvas, viewport });

    const total = document.numPages;
    this.count.textContent = `Página ${this.pageNumber} de ${total}`;
    this.prev.disabled = this.pageNumber <= 1;
    this.next.disabled = this.pageNumber >= total;

    try {
      await this.task.promise;
    } catch (error) {
      if ((error as Error).name === "RenderingCancelledException") return;
      throw error;
    }

    // The template reads the ratio from the first /MediaBox in the file, which can be absent,
    // ignore /Rotate or differ from this page's.
    this.page.style.setProperty(
      "--page-ratio",
      `${viewport.width} / ${viewport.height}`,
    );
    this.selection?.reset();
    this.text.replaceChildren();
    this.page.querySelector("canvas")!.replaceWith(canvas);

    // Without its text the page still reads; only selecting is lost.
    void this.addText(page, canvas).catch(() => undefined);
  }

  // Lays the invisible text of the page over its canvas, for selecting and copying.
  private async addText(
    page: PDFPageProxy,
    canvas: HTMLCanvasElement,
  ): Promise<void> {
    const [{ createPdfSelection }, content] = await Promise.all([
      import(params.selection) as Promise<typeof import("textglide")>,
      page.getTextContent({ disableNormalization: true }),
    ]);
    if (!canvas.isConnected || content.items.length === 0) return;

    const scale = this.width / page.getViewport({ scale: 1 }).width;
    this.page.style.setProperty("--total-scale-factor", String(scale));
    const layer = new this.lib!.TextLayer({
      textContentSource: content,
      container: this.text,
      viewport: page.getViewport({ scale }),
    });
    await layer.render();
    if (!canvas.isConnected) return;

    this.selection ??= createPdfSelection({ scroller: this.stage });
    this.selection.registerPage({
      page: page.pageNumber,
      pageElement: this.page,
      textLayer: this.text,
      canvas,
      items: content.items as TextItem[],
      styles: content.styles,
      textDivs: layer.textDivs,
    });
  }
}

// An open viewer loads when it nears the screen. A closed one loads on its first "Ver".
const nearScreen = new IntersectionObserver(
  (entries) => {
    for (const entry of entries) {
      if (!entry.isIntersecting) continue;
      nearScreen.unobserve(entry.target);
      viewers.get(entry.target)?.load();
    }
  },
  { rootMargin: "50% 0px" },
);

const viewers = new WeakMap<Element, Viewer>();

for (const root of document.querySelectorAll<HTMLElement>("[data-pdf]")) {
  const viewer = new Viewer(root);
  viewers.set(root, viewer);
  const toggle = root.querySelector("[data-toggle]");
  if (toggle)
    toggle.addEventListener("click", () => void viewer.load(), { once: true });
  else nearScreen.observe(root);
}
