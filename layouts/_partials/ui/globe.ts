// The globe that every map of the site draws; see docs/en/fisicos.md. This file
// joins its parts, which are in globe/.
import { Land } from "./globe/dots";
import { listenToGestures } from "./globe/gestures";
import { paintLabels, paintTowns, Room } from "./globe/labels";
import { Markers, type Cluster } from "./globe/markers";
import { NO_MASKS, type Masks } from "./globe/masks";
import type { Place, Town, Traveller } from "./globe/places";
import { Routes } from "./globe/routes";
import { centre, clamp, RAD } from "./globe/sphere";
import { paintDisc, readColors, type Surface } from "./globe/surface";
import { View, type Camera } from "./globe/view";

export { loadMasks } from "./globe/masks";
export type { Place, Town, Traveller } from "./globe/places";

export interface GlobeOptions {
  /** Biggest first. */
  places: Place[];
  /** The country codes whose dots draw brighter: all of them over every place, the first over one country. */
  lit: string[];
  towns?: Town[];
  /** What the first frame shows: the first lit country, by default, or every place. */
  opensOn?: "country" | "places";
  /** Whether a plain wheel zooms. Without it only a pinch does, and the page scrolls. */
  hasWheelZoom?: boolean;
  onPick: (places: Place[]) => void;
  onHover?: (places: Place[]) => void;
}

// Peru runs about 18.5° north to south; the span leaves a margin.
const PERU = { lon: -75, lat: -9.3, span: 21 };

export class Globe {
  private readonly view = new View(() => this.draw());
  private readonly surface: Surface;
  private readonly land = new Land();
  private readonly markers: Markers;
  private readonly routes: Routes;
  private lit: string[];
  // Both may arrive after the first frame, which then shows the markers alone.
  private masks = NO_MASKS;
  private people: Traveller[] = [];

  private hover?: Cluster;
  private selected = new Set<string>();
  private pending?: Traveller;
  private frame = 0;
  private painted = 0;

  constructor(
    private readonly canvas: HTMLCanvasElement,
    private readonly options: GlobeOptions,
  ) {
    const places = new Map(options.places.map((p) => [p.id, p]));
    this.lit =
      options.opensOn === "places" ? options.lit : options.lit.slice(0, 1);
    this.routes = new Routes(places);
    this.markers = new Markers(
      places,
      ({ code }) => code === undefined || this.lit.includes(code),
    );
    this.surface = {
      ctx: canvas.getContext("2d")!,
      view: this.view,
      colors: readColors(canvas),
    };

    listenToGestures(canvas, this.view, options.hasWheelZoom ?? false, {
      hover: (at) => this.setHover(at && this.markers.at(at.x, at.y)),
      press: (x, y) => this.open(this.markers.at(x, y)),
    });
    this.watchPage();
  }

  private watchPage(): void {
    new ResizeObserver(() => this.resize()).observe(this.canvas);
    new MutationObserver(() => {
      this.surface.colors = readColors(this.canvas);
      this.draw();
    }).observe(document.documentElement, {
      attributes: true,
      attributeFilter: ["data-dark-mode"],
    });
    void document.fonts.ready.then(() => this.draw());
  }

  setMasks(masks: Masks): void {
    this.masks = masks;
    this.draw();
  }

  setPeople(people: Traveller[]): void {
    this.people = people;
    // Places picked before the people arrived still lack their paths.
    if (this.selected.size) this.select([...this.selected]);
  }

  peru(): void {
    this.view.flyTo(this.countryView("PE"));
  }

  world(): void {
    const { lon, lat } = this.view;
    this.view.flyTo({ lon, lat: clamp(lat, -30, 30), zoom: 1 });
  }

  /** Lights a country and flies to it. */
  country(code: string): void {
    this.lit = [code];
    this.view.flyTo(this.countryView(code));
  }

  zoomBy(factor: number): void {
    this.view.zoomBy(factor);
  }

  /** Marks the marker that holds a place, as the pointer over it does. */
  point(id: string | undefined): void {
    this.hover = this.markers.holding(id);
    this.draw();
  }

  /** Marks places and draws the path of everyone who studied or works at one. */
  select(ids: string[]): void {
    this.selected = new Set(ids);
    this.routes.show(
      this.people.filter(
        ({ path }) =>
          path.length > 1 && path.some((id) => this.selected.has(id)),
      ),
    );
    this.draw();
  }

  /** Draws one person's path and flies to show all of it. */
  follow(person: Traveller): void {
    this.selected = new Set(person.path);
    this.routes.show([person], person.slug);
    // Before the first layout there is no size to fit the path to.
    if (!this.view.width) {
      this.pending = person;
      return;
    }

    const stops = this.routes.stopsOf(person);
    if (!stops.length) return this.draw();
    const { lat, lon, arc } = centre(stops);
    // Loose enough that the stops clear the panel on the right.
    const zoom = this.view.fitZoom(Math.max(arc * 2.6, 10));
    this.view.flyTo({ lon, lat, zoom });
  }

  /** Brings one drawn path to the front, or none. */
  highlight(slug: string | undefined): void {
    if (this.routes.highlight(slug)) this.draw();
  }

  private openingView(): Camera {
    if (this.options.opensOn !== "places") return this.countryView(this.lit[0]);
    const { lat, lon, arc } = centre(this.options.places);
    return { lat, lon, zoom: this.view.fitZoom(Math.max(arc * 1.15, 12)) };
  }

  // The view of Peru needs no mask, so it can be the first frame.
  private countryView(code: string): Camera {
    const mask = this.masks.countries.get(code);
    if (code === "PE" || !mask) {
      const { lon, lat, span } = PERU;
      return { lon, lat, zoom: this.view.fitZoom(span) };
    }

    const lat = (mask.south + mask.north) / 2;
    const across = (mask.east - mask.west) * Math.cos(lat * RAD);
    const span = 1.1 * Math.max(across, mask.north - mask.south);
    return {
      lon: (mask.west + mask.east) / 2,
      lat,
      zoom: this.view.fitZoom(span),
    };
  }

  private setHover(cluster: Cluster | undefined): void {
    if (cluster?.places[0].id === this.hover?.places[0].id) return;
    this.hover = cluster;
    this.options.onHover?.(cluster?.places ?? []);
    this.canvas.style.cursor = cluster ? "pointer" : "";
    this.draw();
  }

  // A count zooms to fit its places. A place, or places that share one
  // campus and cannot separate, opens the panel.
  private open(cluster: Cluster | undefined): void {
    if (!cluster) return;
    const { places } = cluster;
    const { lat, lon, arc } = centre(places);
    if (places.length === 1 || arc < 1e-4 || this.view.isClosest)
      return this.options.onPick(places);

    const zoom = Math.max(this.view.fitZoom(arc * 2.2), this.view.zoom * 1.5);
    this.view.flyTo({ lon, lat, zoom });
  }

  private resize(): void {
    const { width, height } = this.canvas.getBoundingClientRect();
    const isFirst = this.view.width === 0;
    this.view.width = width;
    this.view.height = height;
    if (isFirst) this.view.jumpTo(this.openingView());

    const dpr = Math.min(devicePixelRatio || 1, 2);
    this.canvas.width = Math.round(width * dpr);
    this.canvas.height = Math.round(height * dpr);
    this.surface.ctx.setTransform(dpr, 0, 0, dpr, 0, 0);

    this.paint();
    if (this.pending) this.follow(this.pending);
    this.pending = undefined;
  }

  private draw(): void {
    this.frame ||= requestAnimationFrame((now) => this.paint(now));
  }

  private paint(now = performance.now()): void {
    cancelAnimationFrame(this.frame);
    this.frame = 0;
    if (!this.view.width || !this.view.height) return;

    // A first frame after a rest moves by one frame, not by the whole rest.
    const dt = clamp(now - this.painted, 0, 32);
    this.painted = now;
    const isTurning = this.view.advance(now, dt);
    const isGathering = this.markers.update(this.view, dt);

    paintDisc(this.surface);
    this.land.paint(this.surface, this.masks, this.lit);
    const isTravelling = this.routes.paint(this.surface);
    this.markers.paint(this.surface, (cluster) => this.isOn(cluster));
    const isNaming = this.paintNames();

    if (isTurning || isGathering || isTravelling || isNaming) this.draw();
  }

  private isOn({ places }: Cluster): boolean {
    return (
      places[0].id === this.hover?.places[0].id ||
      places.some((p) => this.selected.has(p.id))
    );
  }

  private paintNames(): boolean {
    const { surface, markers } = this;
    const room = new Room(this.view, markers.clusters);
    const isNaming = paintLabels(surface, markers, room, this.hover);

    // Over several countries the towns would only crowd the map.
    if (this.lit.length === 1) {
      const towns = this.options.towns ?? [];
      const inside = towns.filter(({ country }) => country === this.lit[0]);
      paintTowns(surface, inside, markers.clusters, room);
    }
    return isNaming;
  }
}
