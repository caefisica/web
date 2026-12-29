import { afterAll, expect, mock, test } from "bun:test";

const input = new EventTarget() as HTMLInputElement;
const dialog = Object.assign(new EventTarget(), {
  dataset: {},
  querySelectorAll: () => [],
});
const failure = mock(() => {});
const nothing = mock(() => {});
const settle = mock(() => {});
const init = mock(async () => {});
const delayed = Promise.withResolvers<never>();

async function download(query: string) {
  if (query === "old") return delayed.promise;
  throw new Error("missing fragment");
}

const previousDocument = globalThis.document;
Object.defineProperty(globalThis, "document", {
  configurable: true,
  value: {
    getElementById: (id: string) => (id === "search" ? dialog : input),
    addEventListener() {},
    querySelectorAll: () => [],
  },
});

mock.module("@params", () => ({ default: { bundlePath: "test-search/" } }));
mock.module("test-search/pagefind.js", () => ({
  init,
  options: async () => {},
  filters: async () => ({}),
  search: async () => ({ results: [] }),
  debouncedSearch: async (query: string) => ({
    results: ["bad", "old"].includes(query)
      ? [{ id: "1", data: () => download(query) }]
      : [],
  }),
}));
mock.module("./report", () => ({ settle, report() {} }));
mock.module("./results", () => ({
  showFailure: failure,
  showNothing: nothing,
  showSuggestions() {},
  moveSelection() {},
  selected() {},
  showResults() {},
}));

afterAll(() => {
  mock.restore();
  Object.defineProperty(globalThis, "document", { value: previousDocument });
});

async function type(query: string) {
  input.value = query;
  input.dispatchEvent(new Event("input"));
  await Bun.sleep(0);
}

test("search recovers after initialization fails and reports missing fragments", async () => {
  init.mockRejectedValueOnce(new Error("offline"));
  await import("./dialog");
  await type("one");
  expect(failure).toHaveBeenCalledTimes(1);

  await type("two");
  expect(init).toHaveBeenCalledTimes(2);
  expect(nothing).toHaveBeenCalledWith("two");

  await type("bad");
  expect(failure).toHaveBeenCalledTimes(2);
  expect(settle).toHaveBeenLastCalledWith(undefined);
});

test("a late failure leaves the current search visible", async () => {
  await import("./dialog");
  await type("old");
  await type("new");
  expect(nothing).toHaveBeenCalledWith("new");

  failure.mockClear();
  delayed.reject(new Error("offline"));
  await Bun.sleep(0);
  expect(failure).not.toHaveBeenCalled();
});
