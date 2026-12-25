// The globe that every map of the site draws; see docs/en/fisicos.md.

export interface Place {
  id: string;
  name: string;
  short: string;
  country: string;
  /** The country's code, on a globe that shows the places of one country at a time. */
  code?: string;
  url: string;
  lat: number;
  lon: number;
  n: number;
}

// Someone whose path the globe draws: the ids of its places, in order.
export interface Traveller {
  slug: string;
  path: string[];
}

interface Mask {
  south: number;
  west: number;
  north: number;
  east: number;
  res: number;
  width: number;
  // Row r's run boundaries are bounds[starts[r]] up to bounds[starts[r + 1]].
  starts: Uint32Array;
  bounds: Uint16Array;
}

interface Cluster {
  x: number;
  y: number;
  r: number;
  places: Place[];
  n: number;
}

// What is drawn for the cluster its first place leads. It leaves the marker it
// splits from, and slides into the one it joins, instead of jumping.
interface Marker {
  // Where it is drawn, and how far that is from where it belongs.
  x: number;
  y: number;
  dx: number;
  dy: number;
  r: number;
  alpha: number;
  label: number;
  // The label side last used, tried first so that it does not flip about.
  side: number;
}

type Box = [left: number, top: number, right: number, bottom: number];

/** A city the map names without a marker's weight, such as a capital. */
export interface Town {
  name: string;
  country: string;
  lat: number;
  lon: number;
}

export interface GlobeOptions {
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

interface View {
  lon: number;
  lat: number;
  zoom: number;
}

interface Flight {
  from: View;
  to: View;
  start: number;
  ms: number;
}

// A zoom under way: the ground that has to stay under a point of the screen.
interface Zooming {
  zoom: number;
  x: number;
  y: number;
  ground: [number, number];
}

const RAD = Math.PI / 180;
// Dot rows at level 0 sit 180/190 ≈ 0.95° apart, and each zoom doubling
// halves the spacing. Level 7 is about 0.0074°, under the 0.01° detail mask.
const ROWS = 190;
const MAX_LEVEL = 7;
// The part of each doubling of the zoom over which a level's own dots appear.
const FADE = 0.3;
const MAX_ZOOM = 512;
const MIN_ZOOM = 0.8;
const CLUSTER_PX = 26;
const TOWN_R = 2.5;
// An arc rises to this share of the radius for every radian it spans.
const LIFT = 0.12;
const DRAW_MS = 900;
// The time in which a chased value covers 63% of what is left of its way.
const ZOOM_MS = 90;
const MARKER_MS = 70;
// Peru runs about 18.5° north to south; the span leaves a margin.
const PERU = { lon: -75, lat: -9.3, span: 21 };

interface Masks {
  land: Mask[];
  // The territory of each country that can be lit, by its code.
  countries: Map<string, Mask>;
}

const NO_MASKS: Masks = { land: [], countries: new Map() };

const HEADER_BYTES = 20;

// The rows of a mask: run lengths as varints, turned into the columns where each row changes.
function readRows(
  rows: Uint8Array,
  width: number,
  height: number,
): Pick<Mask, "starts" | "bounds"> {
  const starts = new Uint32Array(height + 1);
  const bounds: number[] = [];
  let at = 0;

  const run = (): number => {
    let n = 0;
    let shift = 0;
    let b: number;
    do {
      b = rows[at++];
      n |= (b & 0x7f) << shift;
      shift += 7;
    } while (b & 0x80);
    return n;
  };

  for (let r = 0; r < height; r++) {
    starts[r] = bounds.length;
    for (let x = run(); x < width; x += run()) bounds.push(x);
  }
  starts[height] = bounds.length;

  if (at !== rows.length) throw new Error("land.bin: row length mismatch");
  return { starts, bounds: Uint16Array.from(bounds) };
}

function readMasks(buf: ArrayBuffer): Masks {
  const masks: Masks = { land: [], countries: new Map() };
  const count = new Uint8Array(buf)[0];
  let at = 1;

  for (let m = 0; m < count; m++) {
    const header = new DataView(buf, at, HEADER_BYTES);
    const south = header.getInt32(2, true) / 100;
    const west = header.getInt32(6, true) / 100;
    const res = header.getUint16(10, true);
    const width = header.getUint16(12, true);
    const height = header.getUint16(14, true);
    const length = header.getUint32(16, true);

    const rows = new Uint8Array(buf, at + HEADER_BYTES, length);
    const mask: Mask = {
      south,
      west,
      north: south + height / res,
      east: west + width / res,
      res,
      width,
      ...readRows(rows, width, height),
    };

    const [first, second] = [header.getUint8(0), header.getUint8(1)];
    if (first) masks.countries.set(String.fromCharCode(first, second), mask);
    else masks.land.push(mask);
    at += HEADER_BYTES + length;
  }

  // The finest mask that covers a point decides it.
  masks.land.sort((a, b) => b.res - a.res);
  return masks;
}

function inside(masks: Mask[], lat: number, lon: number): boolean {
  for (const m of masks) {
    if (lat < m.south || lat >= m.north || lon < m.west || lon >= m.east)
      continue;
    const r = Math.floor((lat - m.south) * m.res);
    const c = Math.floor((lon - m.west) * m.res);
    let lo = m.starts[r];
    let hi = m.starts[r + 1];
    const first = lo;
    // Count the boundaries at or before the cell: an odd count is inside.
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (m.bounds[mid] <= c) lo = mid + 1;
      else hi = mid;
    }
    return ((lo - first) & 1) === 1;
  }
  return false;
}

// The nearest zoom, at or under this one, where no dot is half faded. A view at
// rest there has one even grid.
function evenZoom(zoom: number): number {
  const z = Math.log2(zoom);
  const level = Math.floor(z);
  if (level < 1 || level >= MAX_LEVEL || z - level >= FADE) return zoom;
  return 2 ** level;
}

function wrap(lon: number): number {
  return ((((lon + 180) % 360) + 360) % 360) - 180;
}

// The share of the way left to cover in dt that a value chasing its target does.
function chase(dt: number, tau: number): number {
  return 1 - Math.exp(-dt / tau);
}

function clamp(v: number, lo: number, hi: number): number {
  return Math.min(hi, Math.max(lo, v));
}

type Vec = [number, number, number];

function vec(lat: number, lon: number): Vec {
  const p = lat * RAD;
  const l = lon * RAD;
  return [Math.cos(p) * Math.cos(l), Math.cos(p) * Math.sin(l), Math.sin(p)];
}

// The great circle from a to b, as unit vectors at t = 0 … 1.
function slerp(a: Vec, b: Vec, t: number, omega: number): Vec {
  if (omega < 1e-9) return a;
  const s = Math.sin(omega);
  const ka = Math.sin((1 - t) * omega) / s;
  const kb = Math.sin(t * omega) / s;
  return [ka * a[0] + kb * b[0], ka * a[1] + kb * b[1], ka * a[2] + kb * b[2]];
}

function between(a: Vec, b: Vec): number {
  const dot = a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  return Math.acos(clamp(dot, -1, 1));
}

export async function loadMasks(url: string): Promise<Masks> {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${url}: ${response.status}`);
  return readMasks(await response.arrayBuffer());
}

export class Globe {
  private readonly ctx: CanvasRenderingContext2D;
  private readonly reduced = matchMedia("(prefers-reduced-motion: reduce)");
  private width = 0;
  private height = 0;
  private dpr = 1;
  private lon = PERU.lon;
  private lat = PERU.lat;
  private zoom = 1;
  private frame = 0;
  private painted = 0;
  private flight?: Flight;
  private zooming?: Zooming;
  private clusters: Cluster[] = [];
  // By the id of the place that leads each.
  private readonly markers = new Map<string, Marker>();
  // The place that led each place's cluster in the last frame.
  private readonly leads = new Map<string, string>();
  private hover?: Cluster;
  private selected = new Set<string>();
  private readonly byId: Map<string, Place>;
  // Both may arrive after the first frame, which then shows the markers alone.
  private masks = NO_MASKS;
  private lit: string[];
  private people: Traveller[] = [];
  // The paths drawn, and the one drawn on top when a person is focused.
  private routes: Traveller[] = [];
  private focus?: string;
  private drawStart = 0;
  private pending?: Traveller;
  private colors = {
    fg: "",
    bg: "",
    surface: "",
    line: "",
    muted: "",
    accent: "",
  };
  private readonly pointers = new Map<number, { x: number; y: number }>();
  private moved = 0;
  private pinch = 0;

  constructor(
    private readonly canvas: HTMLCanvasElement,
    private readonly options: GlobeOptions,
  ) {
    this.lit =
      options.opensOn === "places" ? options.lit : options.lit.slice(0, 1);
    this.ctx = canvas.getContext("2d")!;
    this.byId = new Map(options.places.map((p) => [p.id, p]));
    this.readColors();
    new ResizeObserver(() => this.resize()).observe(canvas);
    new MutationObserver(() => {
      this.readColors();
      this.draw();
    }).observe(document.documentElement, {
      attributes: true,
      attributeFilter: ["data-dark-mode"],
    });
    canvas.addEventListener("pointerdown", (e) => this.down(e));
    canvas.addEventListener("pointermove", (e) => this.move(e));
    canvas.addEventListener("pointerup", (e) => this.up(e));
    canvas.addEventListener("pointercancel", (e) =>
      this.pointers.delete(e.pointerId),
    );
    canvas.addEventListener("pointerleave", () => this.setHover(undefined));
    canvas.addEventListener("wheel", (e) => this.wheel(e), { passive: false });
    canvas.addEventListener("keydown", (e) => this.key(e));
    canvas.addEventListener("dblclick", (e) => {
      const [x, y] = this.local(e);
      this.zoomTo(x, y, this.goal * 2);
    });
    void document.fonts.ready.then(() => this.draw());
  }

  // The globe fills the shorter side at zoom 1.
  private get radius(): number {
    return Math.min(this.width, this.height) * 0.45 * this.zoom;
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
    this.flyTo(PERU.lon, PERU.lat, this.fitZoom(PERU.span));
  }

  // Mark the marker that holds a place, as the pointer over it does.
  point(id: string | undefined): void {
    this.hover = this.clusters.find((c) => c.places.some((p) => p.id === id));
    this.draw();
  }

  // Light a country and fly to it.
  country(code: string): void {
    this.lit = [code];
    const { lon, lat, zoom } = this.countryView(code);
    this.flyTo(lon, lat, zoom);
  }

  private openingView(): View {
    if (this.options.opensOn !== "places") return this.countryView(this.lit[0]);
    const { lat, lon, arc } = this.centre(this.options.places);
    return { lat, lon, zoom: this.fitZoom(Math.max(arc * 1.15, 12)) };
  }

  // The view of Peru needs no mask, so it can be the first frame.
  private countryView(code: string): View {
    const mask = this.masks.countries.get(code);
    if (code === "PE" || !mask)
      return { ...PERU, zoom: this.fitZoom(PERU.span) };
    const lat = (mask.south + mask.north) / 2;
    const across = (mask.east - mask.west) * Math.cos(lat * RAD);
    return {
      lon: (mask.west + mask.east) / 2,
      lat,
      zoom: this.fitZoom(1.1 * Math.max(across, mask.north - mask.south)),
    };
  }

  world(): void {
    this.flyTo(this.lon, clamp(this.lat, -30, 30), 1);
  }

  zoomBy(factor: number): void {
    this.zoomTo(this.width / 2, this.height / 2, this.goal * factor);
  }

  // Mark places and draw the path of everyone who studied or works at one.
  select(ids: string[]): void {
    this.selected = new Set(ids);
    this.routes = this.people.filter(
      (p) => p.path.length > 1 && p.path.some((id) => this.selected.has(id)),
    );
    this.focus = undefined;
    this.drawStart = performance.now();
    this.draw();
  }

  // Draw one person's path and fly to show all of it.
  follow(person: Traveller): void {
    this.selected = new Set(person.path);
    this.routes = [person];
    this.focus = person.slug;
    this.drawStart = performance.now();
    // Before the first layout there is no size to fit the path to.
    if (!this.width) {
      this.pending = person;
      return;
    }
    const stops = person.path
      .map((id) => this.byId.get(id))
      .filter((p): p is Place => p !== undefined);
    if (!stops.length) return this.draw();
    const { lat, lon, arc } = this.centre(stops);
    // Loose enough that the stops clear the panel on the right.
    this.flyTo(lon, lat, this.fitZoom(Math.max(arc * 2.6, 10)));
  }

  // Bring one drawn path to the front, or none.
  highlight(slug: string | undefined): void {
    if (slug === this.focus) return;
    this.focus = slug;
    this.draw();
  }

  // The zoom at which an arc of `degrees` spans most of the shorter side.
  private fitZoom(degrees: number): number {
    const r0 = Math.min(this.width, this.height) * 0.45;
    const half = Math.sin((Math.min(degrees, 170) / 2) * RAD);
    const zoom = clamp(
      (Math.min(this.width, this.height) * 0.42) / (r0 * half),
      MIN_ZOOM,
      MAX_ZOOM,
    );
    return evenZoom(zoom);
  }

  private readColors(): void {
    const style = getComputedStyle(this.canvas);
    for (const k of Object.keys(this.colors) as (keyof Globe["colors"])[]) {
      this.colors[k] = style.getPropertyValue(`--${k}`).trim();
    }
  }

  private resize(): void {
    const rect = this.canvas.getBoundingClientRect();
    const first = this.width === 0;
    this.width = rect.width;
    this.height = rect.height;
    this.dpr = Math.min(devicePixelRatio || 1, 2);
    this.canvas.width = Math.round(rect.width * this.dpr);
    this.canvas.height = Math.round(rect.height * this.dpr);
    if (first) Object.assign(this, this.openingView());
    this.paint();
    if (this.pending) this.follow(this.pending);
    this.pending = undefined;
  }

  // Screen offset from the centre, and whether the point faces the viewer.
  private project(lat: number, lon: number): [number, number, number] {
    const R = this.radius;
    const p = lat * RAD;
    const dl = (lon - this.lon) * RAD;
    const p0 = this.lat * RAD;
    const cp = Math.cos(p);
    const cosc = Math.sin(p0) * Math.sin(p) + Math.cos(p0) * cp * Math.cos(dl);
    const x = R * cp * Math.sin(dl);
    const y =
      R * (Math.cos(p0) * Math.sin(p) - Math.sin(p0) * cp * Math.cos(dl));
    return [this.width / 2 + x, this.height / 2 - y, cosc];
  }

  private invert(sx: number, sy: number): [number, number] | undefined {
    const x = sx - this.width / 2;
    const y = this.height / 2 - sy;
    const rho = Math.hypot(x, y);
    const R = this.radius;
    if (rho > R) return undefined;
    if (rho === 0) return [this.lat, this.lon];
    const c = Math.asin(rho / R);
    const p0 = this.lat * RAD;
    const lat = Math.asin(
      Math.cos(c) * Math.sin(p0) + (y * Math.sin(c) * Math.cos(p0)) / rho,
    );
    const lon =
      this.lon * RAD +
      Math.atan2(
        x * Math.sin(c),
        rho * Math.cos(c) * Math.cos(p0) - y * Math.sin(c) * Math.sin(p0),
      );
    return [lat / RAD, wrap(lon / RAD)];
  }

  private draw(): void {
    if (!this.frame)
      this.frame = requestAnimationFrame((now) => this.paint(now));
  }

  private paint(now = performance.now()): void {
    cancelAnimationFrame(this.frame);
    this.frame = 0;
    if (!this.width || !this.height) return;

    // A first frame after a rest moves by one frame, not by the whole rest.
    const dt = clamp(now - this.painted, 0, 32);
    this.painted = now;
    if (this.advance(now, dt)) this.draw();

    this.paintDisc();
    this.paintDots();
    this.paintRoutes();

    this.clusters = this.cluster();
    if (this.moveMarkers(dt)) this.draw();
    this.paintMarkers();
  }

  private paintDisc(): void {
    const { ctx, width, height, dpr, colors } = this;
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.clearRect(0, 0, width, height);

    ctx.beginPath();
    ctx.arc(width / 2, height / 2, this.radius, 0, 2 * Math.PI);
    ctx.fillStyle = colors.surface;
    ctx.fill();
    ctx.strokeStyle = colors.line;
    ctx.lineWidth = 1;
    ctx.stroke();
  }

  // Where a point lifted off the ground lands on the screen, and whether it shows. The
  // terms of the view are worked out once for all the points of a frame.
  private lifted(): (v: Vec, lift: number) => [number, number, boolean] {
    const R = this.radius;
    const cx = this.width / 2;
    const cy = this.height / 2;
    const cl = Math.cos(this.lon * RAD);
    const sl = Math.sin(this.lon * RAD);
    const cp = Math.cos(this.lat * RAD);
    const sp = Math.sin(this.lat * RAD);

    return (v, lift) => {
      const front = v[0] * cl + v[1] * sl;
      const x = v[1] * cl - v[0] * sl;
      const y = cp * v[2] - sp * front;
      const z = sp * v[2] + cp * front;
      const k = 1 + lift;
      // A point behind the globe still shows where it clears the disc.
      const seen = z > 0 || Math.hypot(x, y) * k > 1;
      return [cx + R * x * k, cy - R * y * k, seen];
    };
  }

  // The legs of the paths draw in order when the selection changes.
  private paintRoutes(): void {
    if (!this.routes.length) return;
    const { ctx, colors } = this;

    const t = this.reduced.matches
      ? 1
      : clamp((performance.now() - this.drawStart) / DRAW_MS, 0, 1);
    if (t < 1) this.draw();
    const eased = 1 - (1 - t) ** 3;

    ctx.strokeStyle = colors.accent;
    ctx.fillStyle = colors.accent;
    ctx.lineCap = "round";
    ctx.lineJoin = "round";

    const screen = this.lifted();
    const single = this.routes.length === 1;
    const order = [...this.routes].sort(
      (a, b) => Number(a.slug === this.focus) - Number(b.slug === this.focus),
    );
    for (const person of order) {
      const on = single || person.slug === this.focus;
      ctx.globalAlpha = on ? 1 : this.focus ? 0.12 : 0.4;
      ctx.lineWidth = on ? 2 : 1.25;

      const stops = person.path
        .map((id) => this.byId.get(id))
        .filter((p): p is Place => p !== undefined);
      const reach = eased * (stops.length - 1);
      for (let i = 0; i < stops.length - 1 && i < reach; i++) {
        const share = Math.min(1, reach - i);
        const end = this.leg(stops[i], stops[i + 1], share, screen);
        if (on && end) this.arrow(...end);
      }
    }
    ctx.globalAlpha = 1;
  }

  // A leg is a great circle lifted off the ground in proportion to its length, so a long
  // one reads as a flight. Draws the given share of it and returns its last two points.
  private leg(
    from: Place,
    to: Place,
    share: number,
    screen: ReturnType<Globe["lifted"]>,
  ): [[number, number], [number, number]] | undefined {
    const { ctx } = this;
    const a = vec(from.lat, from.lon);
    const b = vec(to.lat, to.lon);
    const omega = between(a, b);
    const n = clamp(Math.ceil(omega / RAD), 12, 120);

    let pen = false;
    let tip: [number, number] | undefined;
    let back: [number, number] | undefined;
    ctx.beginPath();
    for (let s = 0; s <= n; s++) {
      const u = (share * s) / n;
      const height = LIFT * omega * Math.sin(Math.PI * u);
      const [x, y, seen] = screen(slerp(a, b, u, omega), height);
      if (!seen) {
        pen = false;
        continue;
      }

      if (pen) ctx.lineTo(x, y);
      else ctx.moveTo(x, y);
      pen = true;
      back = tip;
      tip = [x, y];
    }
    ctx.stroke();

    return tip && back ? [back, tip] : undefined;
  }

  // A small head on a leg's end shows which way the person went.
  private arrow([x0, y0]: [number, number], [x1, y1]: [number, number]): void {
    const angle = Math.atan2(y1 - y0, x1 - x0);
    const size = 7;
    const { ctx } = this;
    ctx.beginPath();
    ctx.moveTo(x1, y1);
    ctx.lineTo(
      x1 - size * Math.cos(angle - 0.45),
      y1 - size * Math.sin(angle - 0.45),
    );
    ctx.lineTo(
      x1 - size * Math.cos(angle + 0.45),
      y1 - size * Math.sin(angle + 0.45),
    );
    ctx.closePath();
    ctx.fill();
  }

  // The rows of dots in view, from first to last, and how far to each side they show.
  private rowsInView(step: number): {
    first: number;
    last: number;
    lonReach: number;
  } {
    // Angular radius of the visible cap.
    const corner = Math.hypot(this.width, this.height) / 2;
    const reach = Math.asin(Math.min(1, corner / this.radius)) / RAD;
    const latLo = Math.max(-90 + step, this.lat - reach);
    const latHi = Math.min(90 - step, this.lat + reach);

    const polar = this.lat + reach >= 90 || this.lat - reach <= -90;
    const widest = Math.sin(reach * RAD) / Math.cos(this.lat * RAD);
    return {
      first: Math.ceil((latLo + 90) / step),
      last: Math.floor((latHi + 90) / step),
      lonReach: polar
        ? 180
        : Math.min(180, Math.asin(Math.min(1, widest)) / RAD + step),
    };
  }

  // The dots of level L sit on rows i·s and, in each row, columns k·360/n.
  // Level L+1 keeps every one of them and adds the odd rows and columns, so
  // a dot never moves as the zoom grows; the added ones fade in. A dot keeps one
  // size through every level, or all of them would shrink at once at each step.
  private paintDots(): void {
    const { ctx, width, height, colors } = this;
    const R = this.radius;
    const z = Math.log2(Math.max(this.zoom, 1));
    const level = Math.min(MAX_LEVEL, Math.floor(z));
    const fade = level === MAX_LEVEL ? 1 : Math.min(1, (z - level) / FADE);
    const step = 180 / (ROWS << level);
    const spacing = ((R / Math.max(this.zoom, 1)) * Math.PI) / ROWS;
    const size = clamp(spacing * 0.36, 0.9, 2.6);

    // A lit country's dots draw brighter than its neighbours'. Each tone has a path for
    // the dots kept from the level below and one for those fading in.
    const old = new Path2D();
    const fresh = new Path2D();
    const litOld = new Path2D();
    const litFresh = new Path2D();
    const lit = this.lit.flatMap(
      (code) => this.masks.countries.get(code) ?? [],
    );

    const { first, last, lonReach } = this.rowsInView(step);
    const sinView = Math.sin(this.lat * RAD);
    const cosView = Math.cos(this.lat * RAD);
    for (let i = first; i <= last; i++) {
      const lat = -90 + i * step;
      const n =
        (1 << level) * Math.max(1, Math.round(2 * ROWS * Math.cos(lat * RAD)));
      const colStep = 360 / n;

      // What project() works out, with the terms the whole row shares taken out.
      const cosLat = Math.cos(lat * RAD);
      const up = Math.sin(lat * RAD);
      const across = R * cosLat;
      const k0 = Math.floor((this.lon - lonReach + 180) / colStep);
      const k1 = Math.ceil((this.lon + lonReach + 180) / colStep);

      for (let k = k0; k <= k1 && k - k0 < n; k++) {
        const kk = ((k % n) + n) % n;
        const lon = -180 + kk * colStep;
        const dl = (lon - this.lon) * RAD;
        const facing = cosLat * Math.cos(dl);
        const cosc = sinView * up + cosView * facing;
        const x = width / 2 + across * Math.sin(dl);
        const y = height / 2 - R * (cosView * up - sinView * facing);
        if (cosc <= 0 || x < -4 || y < -4 || x > width + 4 || y > height + 4)
          continue;
        if (!inside(this.masks.land, lat, lon)) continue;

        const added = level > 0 && ((i & 1) === 1 || (kk & 1) === 1);
        // Dots shrink toward the limb, as a sphere's surface does.
        const r = size * (0.45 + 0.55 * Math.sqrt(cosc));
        const path = lit.some((mask) => inside([mask], lat, lon))
          ? added
            ? litFresh
            : litOld
          : added
            ? fresh
            : old;
        path.moveTo(x + r, y);
        path.arc(x, y, r, 0, 2 * Math.PI);
      }
    }

    ctx.fillStyle = colors.fg;
    for (const [kept, adding, alpha] of [
      [old, fresh, 0.3],
      [litOld, litFresh, 0.62],
    ] as const) {
      ctx.globalAlpha = alpha;
      ctx.fill(kept);
      ctx.globalAlpha = alpha * fade;
      ctx.fill(adding);
    }
    ctx.globalAlpha = 1;
  }

  private isShown(place: Place): boolean {
    return place.code === undefined || this.lit.includes(place.code);
  }

  // Places merge greedily, largest first, into the marker within reach.
  private cluster(): Cluster[] {
    const out: Cluster[] = [];
    for (const p of this.options.places) {
      if (!this.isShown(p)) continue;
      const [x, y, cosc] = this.project(p.lat, p.lon);
      if (cosc <= 0.05) continue;
      const near = out.find((c) => Math.hypot(c.x - x, c.y - y) < CLUSTER_PX);
      if (near) {
        near.places.push(p);
        near.n += p.n;
      } else out.push({ x, y, r: 0, places: [p], n: p.n });
    }
    // A group needs room for its count.
    for (const c of out) {
      c.r = Math.min(18, 4 + 1.3 * Math.sqrt(c.n));
      if (c.places.length > 1) c.r = Math.max(c.r, 8);
    }
    return out;
  }

  // Moves each marker towards its cluster, and a marker whose cluster is gone
  // into the one that took its places. Returns whether any still moves.
  private moveMarkers(dt: number): boolean {
    const step = this.reduced.matches ? 1 : chase(dt, MARKER_MS);
    const home = new Map<string, Cluster>();
    for (const c of this.clusters) for (const p of c.places) home.set(p.id, c);

    for (const c of this.clusters) {
      const id = c.places[0].id;
      if (this.markers.has(id)) continue;
      const parent = this.markers.get(this.leads.get(id) ?? "");
      this.markers.set(id, {
        x: parent?.x ?? c.x,
        y: parent?.y ?? c.y,
        dx: parent ? parent.x - c.x : 0,
        dy: parent ? parent.y - c.y : 0,
        r: parent ? 3 : c.r,
        alpha: parent ? 0 : 1,
        label: 0,
        side: 0,
      });
    }

    let moving = false;
    for (const [id, m] of this.markers) {
      const c = home.get(id);
      if (!c) {
        if (this.fadeOut(id, m, step)) moving = true;
        else this.markers.delete(id);
        continue;
      }

      const leads = c.places[0].id === id;
      if (this.leads.get(id) !== c.places[0].id) {
        m.dx = m.x - c.x;
        m.dy = m.y - c.y;
      }

      m.dx -= m.dx * step;
      m.dy -= m.dy * step;
      m.x = c.x + m.dx;
      m.y = c.y + m.dy;
      m.r += ((leads ? c.r : 3) - m.r) * step;
      m.alpha += ((leads ? 1 : 0) - m.alpha) * step;

      const rest = Math.hypot(m.dx, m.dy) + Math.abs(m.r - (leads ? c.r : 3));
      if (!leads && m.alpha < 0.02) this.markers.delete(id);
      else if (rest > 0.1 || (leads && m.alpha < 0.99)) moving = true;
    }

    this.leads.clear();
    for (const [id, c] of home) this.leads.set(id, c.places[0].id);
    return moving;
  }

  // Fades the marker of a country that is no longer lit where it stands. One
  // that went behind the globe is gone at once. Returns whether any is left.
  private fadeOut(id: string, m: Marker, step: number): boolean {
    const place = this.byId.get(id);
    if (!place || this.isShown(place)) return false;
    const [x, y, cosc] = this.project(place.lat, place.lon);
    if (cosc <= 0.05) return false;

    m.x = x;
    m.y = y;
    m.alpha -= m.alpha * step;
    return m.alpha > 0.02;
  }

  private paintMarkers(): void {
    const { ctx, colors } = this;
    const taken: Box[] = [];
    const leading = new Map(this.clusters.map((c) => [c.places[0].id, c]));
    ctx.textBaseline = "middle";

    // Those on their way into another go under it.
    const order = [...this.markers].sort(
      ([a], [b]) => Number(leading.has(a)) - Number(leading.has(b)),
    );
    for (const [id, m] of order) {
      const c = leading.get(id);
      const on =
        c !== undefined &&
        (c.places[0].id === this.hover?.places[0].id ||
          c.places.some((p) => this.selected.has(p.id)));

      ctx.beginPath();
      ctx.arc(m.x, m.y, m.r + (on ? 2 : 0), 0, 2 * Math.PI);
      ctx.fillStyle = colors.accent;
      ctx.globalAlpha = (on ? 1 : 0.88) * m.alpha;
      ctx.fill();
      ctx.globalAlpha = m.alpha;
      ctx.lineWidth = 2;
      ctx.strokeStyle = colors.bg;
      ctx.stroke();

      if (!c) continue;
      if (c.places.length > 1) {
        ctx.font = "600 11px Jost, sans-serif";
        ctx.textAlign = "center";
        ctx.fillStyle = "#fff";
        ctx.fillText(String(c.places.length), m.x, m.y + 0.5);
      }
      taken.push([c.x - c.r, c.y - c.r, c.x + c.r, c.y + c.r]);
    }
    ctx.globalAlpha = 1;
    this.paintLabels(taken);
    this.paintTowns(taken);
  }

  // The towns of the lit country, in the room the places leave. One under a
  // marker keeps only its name. Over several countries they would only crowd it.
  private paintTowns(taken: Box[]): void {
    const { ctx, colors } = this;
    if (this.lit.length !== 1) return;
    for (const town of this.options.towns ?? []) {
      if (town.country !== this.lit[0]) continue;
      const [x, y, cosc] = this.project(town.lat, town.lon);
      if (cosc <= 0.05) continue;

      const marker = this.clusters.find(
        (c) => Math.hypot(c.x - x, c.y - y) < c.r + TOWN_R,
      );
      if (!marker) {
        ctx.beginPath();
        ctx.arc(x, y, TOWN_R, 0, 2 * Math.PI);
        ctx.fillStyle = colors.fg;
        ctx.fill();
        ctx.stroke();
      }

      const width = ctx.measureText(town.name).width;
      const spot = this.labelSpot(
        marker ?? { x, y, r: TOWN_R },
        0,
        width,
        taken,
      );
      if (!spot) continue;
      ctx.fillStyle = colors.muted;
      ctx.strokeText(town.name, spot.x, spot.y);
      ctx.fillText(town.name, spot.x, spot.y);
    }
  }

  // Each marker is named after its biggest place, biggest marker first, where the
  // label covers nothing taken.
  private paintLabels(taken: Box[]): void {
    const { ctx, colors } = this;
    ctx.font = "500 12px Jost, sans-serif";
    ctx.textAlign = "left";
    ctx.lineJoin = "round";
    ctx.lineWidth = 3;
    ctx.strokeStyle = colors.bg;

    for (const c of this.clusters) {
      const m = this.markers.get(c.places[0].id)!;
      const others = c.places.length - 1;
      const text = c.places[0].short + (others ? ` y ${others} más` : "");
      const width = ctx.measureText(text).width;
      const spot = this.labelSpot(c, m.side, width, taken);
      if (!spot) {
        m.label = 0;
        continue;
      }

      m.side = spot.side;
      m.label = this.reduced.matches ? 1 : Math.min(1, m.label + 0.12);
      if (m.label < 1) this.draw();

      const hovered = c.places[0].id === this.hover?.places[0].id;
      ctx.globalAlpha = m.label;
      ctx.fillStyle = hovered ? colors.accent : colors.fg;
      ctx.strokeText(text, spot.x + m.dx, spot.y + m.dy);
      ctx.fillText(text, spot.x + m.dx, spot.y + m.dy);
    }
    ctx.globalAlpha = 1;
  }

  // The first free side for a label of this width: the last one it had, then
  // right, left, above and below. Takes the room it finds.
  private labelSpot(
    c: { x: number; y: number; r: number },
    last: number,
    w: number,
    taken: Box[],
  ): { x: number; y: number; side: number } | undefined {
    const gap = c.r + 5;
    const spots: [number, number][] = [
      [c.x + gap, c.y],
      [c.x - gap - w, c.y],
      [c.x - w / 2, c.y - gap - 4],
      [c.x - w / 2, c.y + gap + 4],
    ];

    for (const side of [last, 0, 1, 2, 3]) {
      const [x, y] = spots[side];
      const box: Box = [x - 2, y - 8, x + w + 2, y + 8];
      if (box[0] < 0 || box[2] > this.width) continue;
      if (box[1] < 0 || box[3] > this.height) continue;
      if (
        taken.some(
          (t) =>
            t[0] < box[2] && box[0] < t[2] && t[1] < box[3] && box[1] < t[3],
        )
      )
        continue;

      taken.push(box);
      return { x, y, side };
    }
    return undefined;
  }

  private hit(x: number, y: number): Cluster | undefined {
    let best: Cluster | undefined;
    let dist = Infinity;
    for (const c of this.clusters) {
      const d = Math.hypot(c.x - x, c.y - y);
      if (d <= c.r + 6 && d < dist) {
        best = c;
        dist = d;
      }
    }
    return best;
  }

  private setHover(c: Cluster | undefined): void {
    if (c?.places[0].id === this.hover?.places[0].id) return;
    this.hover = c;
    this.options.onHover?.(c?.places ?? []);
    this.canvas.style.cursor = c ? "pointer" : "";
    this.draw();
  }

  private local(e: MouseEvent): [number, number] {
    const rect = this.canvas.getBoundingClientRect();
    return [e.clientX - rect.left, e.clientY - rect.top];
  }

  private down(e: PointerEvent): void {
    this.canvas.setPointerCapture(e.pointerId);
    const [x, y] = this.local(e);
    this.pointers.set(e.pointerId, { x, y });
    if (this.pointers.size === 1) this.moved = 0;
    if (this.pointers.size === 2) this.pinch = this.spread();
    this.flight = undefined;
    this.zooming = undefined;
  }

  private spread(): number {
    const [a, b] = [...this.pointers.values()];
    return Math.hypot(a.x - b.x, a.y - b.y);
  }

  private move(e: PointerEvent): void {
    const [x, y] = this.local(e);
    const last = this.pointers.get(e.pointerId);
    if (!last) {
      this.setHover(this.hit(x, y));
      return;
    }

    const dx = x - last.x;
    const dy = y - last.y;
    last.x = x;
    last.y = y;
    if (this.pointers.size === 2) {
      this.pinched();
      return;
    }

    this.moved += Math.hypot(dx, dy);
    this.rotate(dx, dy);
  }

  // Two fingers zoom about the point between them.
  private pinched(): void {
    const d = this.spread();
    const [a, b] = [...this.pointers.values()];
    const zoom = (this.zoom * d) / this.pinch;
    if (this.pinch > 0) this.zoomAt((a.x + b.x) / 2, (a.y + b.y) / 2, zoom);

    this.pinch = d;
    this.moved = Infinity;
  }

  private rotate(dx: number, dy: number): void {
    const deg = 1 / (this.radius * RAD);
    this.lon = wrap(
      this.lon - (dx * deg) / Math.max(0.2, Math.cos(this.lat * RAD)),
    );
    this.lat = clamp(this.lat + dy * deg, -85, 85);
    this.draw();
  }

  private up(e: PointerEvent): void {
    const [x, y] = this.local(e);
    this.pointers.delete(e.pointerId);
    if (this.pointers.size > 0 || this.moved > 4) return;
    const c = this.hit(x, y);
    if (c) this.open(c);
  }

  // A count zooms to fit its places. A place, or places that share one
  // campus and cannot separate, opens the panel.
  private open(c: Cluster): void {
    if (c.places.length === 1) {
      this.options.onPick(c.places);
      return;
    }
    const { lat, lon, arc } = this.centre(c.places);
    const zoom = this.fitZoom(arc * 2.2);
    if (arc < 1e-4 || this.zoom >= MAX_ZOOM * 0.99)
      this.options.onPick(c.places);
    else this.flyTo(lon, lat, Math.max(zoom, this.zoom * 1.5));
  }

  // The mean point of some places, and the widest span, in degrees, they
  // cover around it.
  private centre(places: Place[]): { lat: number; lon: number; arc: number } {
    let x = 0;
    let y = 0;
    let z = 0;
    for (const p of places) {
      x += Math.cos(p.lat * RAD) * Math.cos(p.lon * RAD);
      y += Math.cos(p.lat * RAD) * Math.sin(p.lon * RAD);
      z += Math.sin(p.lat * RAD);
    }
    const lat = Math.atan2(z, Math.hypot(x, y)) / RAD;
    const lon = Math.atan2(y, x) / RAD;
    let arc = 0;
    for (const p of places)
      arc = Math.max(arc, 2 * this.angle(lat, lon, p.lat, p.lon));
    return { lat, lon, arc };
  }

  private angle(
    lat1: number,
    lon1: number,
    lat2: number,
    lon2: number,
  ): number {
    const a =
      Math.sin(((lat2 - lat1) * RAD) / 2) ** 2 +
      Math.cos(lat1 * RAD) *
        Math.cos(lat2 * RAD) *
        Math.sin(((lon2 - lon1) * RAD) / 2) ** 2;
    return (2 * Math.asin(Math.sqrt(a))) / RAD;
  }

  private wheel(e: WheelEvent): void {
    // A trackpad's pinch arrives as a wheel with Ctrl held.
    if (!this.options.hasWheelZoom && !e.ctrlKey) return;
    e.preventDefault();
    const [x, y] = this.local(e);
    const lines = e.deltaMode === 1 ? 16 : e.deltaMode === 2 ? 400 : 1;
    this.zoomTo(x, y, this.goal * Math.exp((-e.deltaY * lines) / 400));
  }

  // Where a zoom under way ends, so that quick notches or presses add up.
  private get goal(): number {
    return this.zooming?.zoom ?? this.zoom;
  }

  // Zoom towards a value over some frames, the ground under (x, y) staying put.
  private zoomTo(x: number, y: number, zoom: number): void {
    const ground = this.invert(x, y) ?? [this.lat, this.lon];
    const onGlobe = this.invert(x, y) !== undefined;
    this.flight = undefined;
    this.zooming = {
      zoom: clamp(zoom, MIN_ZOOM, MAX_ZOOM),
      x: onGlobe ? x : this.width / 2,
      y: onGlobe ? y : this.height / 2,
      ground,
    };
    this.draw();
  }

  // Moves the view one frame along. Returns whether there is more to go.
  private advance(now: number, dt: number): boolean {
    if (this.flight) return this.fly(this.flight, now);
    if (!this.zooming) return false;
    const { zoom, x, y, ground } = this.zooming;
    const left = Math.log(zoom / this.zoom);
    const done = this.reduced.matches || Math.abs(left) < 0.002;
    const next = done ? zoom : this.zoom * Math.exp(left * chase(dt, ZOOM_MS));
    this.settleAt(ground, x, y, next);
    if (done) this.zooming = undefined;
    return !done;
  }

  // Zoom so the ground under (x, y) stays under it. Two passes correct the
  // curvature the first leaves.
  private zoomAt(x: number, y: number, zoom: number): void {
    zoom = clamp(zoom, MIN_ZOOM, MAX_ZOOM);
    const ground = this.invert(x, y);
    if (ground) this.settleAt(ground, x, y, zoom);
    else this.zoom = zoom;
    this.draw();
  }

  private settleAt(
    [lat, lon]: [number, number],
    x: number,
    y: number,
    zoom: number,
  ): void {
    this.zoom = zoom;
    for (let pass = 0; pass < 2; pass++) {
      const now = this.invert(x, y);
      if (!now) break;
      this.lon = wrap(this.lon + wrap(lon - now[1]));
      this.lat = clamp(this.lat + lat - now[0], -85, 85);
    }
  }

  private flyTo(lon: number, lat: number, zoom: number): void {
    const from = { lon: this.lon, lat: this.lat, zoom: this.zoom };
    const change = Math.abs(Math.log(zoom / from.zoom));
    this.zooming = undefined;
    this.flight = {
      from,
      to: { lon, lat, zoom },
      start: performance.now(),
      ms: this.reduced.matches ? 0 : clamp(600 + 110 * change, 600, 1200),
    };
    this.draw();
  }

  private fly({ from, to, start, ms }: Flight, now: number): boolean {
    const t = ms ? clamp((now - start) / ms, 0, 1) : 1;
    const eased = t < 0.5 ? 4 * t ** 3 : 1 - (2 - 2 * t) ** 3 / 2;
    const ratio = to.zoom / from.zoom;
    // Close up, a degree covers more of the screen. The turn follows the zoom so
    // that the ground crosses the screen at an even pace.
    const turned =
      Math.abs(ratio - 1) < 0.01
        ? eased
        : (1 - ratio ** -eased) / (1 - 1 / ratio);
    this.lon = wrap(from.lon + wrap(to.lon - from.lon) * turned);
    this.lat = from.lat + (to.lat - from.lat) * turned;
    this.zoom = from.zoom * ratio ** eased;
    if (t === 1) this.flight = undefined;
    return t < 1;
  }

  private key(e: KeyboardEvent): void {
    const pan = 60;
    const moves: Record<string, () => void> = {
      ArrowLeft: () => this.rotate(pan, 0),
      ArrowRight: () => this.rotate(-pan, 0),
      ArrowUp: () => this.rotate(0, pan),
      ArrowDown: () => this.rotate(0, -pan),
      "+": () => this.zoomBy(2),
      "=": () => this.zoomBy(2),
      "-": () => this.zoomBy(0.5),
    };
    const act = moves[e.key];
    if (!act) return;
    e.preventDefault();
    act();
  }
}
