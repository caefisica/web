import { afterAll, expect, mock, test } from "bun:test";

const input = new EventTarget() as HTMLInputElement;
const dialog = Object.assign(new EventTarget(), {
  dataset: {},
  querySelectorAll: () => [],
});
const failure = mock(() => {});
const nothing = mock(() => {});
const display = mock(() => {});
const hit = {
  id: "course",
  data: async () => ({ url: "/curso/", meta: {}, excerpt: "" }),
};
const lookup = mock(async (word: string, options?: object) => ({
  results: !options && ["aa", "bb"].includes(word) ? [hit] : [],
}));
const settle = mock(() => {});
const init = mock(async () => {});
const delayed = Promise.withResolvers<never>();
const dictionary = mock(async () => {
  throw new Error("dictionary unavailable");
});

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
mock.module("./vocabulary", () => ({
  loadVocabulary: dictionary,
  startsWord: dictionary,
  closestWord: dictionary,
}));
mock.module("test-search/pagefind.js", () => ({
  init,
  options: async () => {},
  filters: async () => ({}),
  search: lookup,
  debouncedSearch: async (query: string) => ({
    results: ["bad", "old"].includes(query)
      ? [{ id: "1", data: () => download(query) }]
      : query === "curso"
        ? [hit]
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
  showResults: display,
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

test("a dictionary outage leaves the requested results available", async () => {
  await import("./dialog");
  display.mockClear();
  dictionary.mockClear();
  await type("curso");
  expect(dictionary).toHaveBeenCalled();
  expect(display).toHaveBeenCalledTimes(1);
});

test("dropping the rarest word reuses the searches for each word", async () => {
  await import("./dialog");
  lookup.mockClear();
  display.mockClear();
  await type("aa bb");
  expect(display).toHaveBeenCalledTimes(1);
  expect(
    lookup.mock.calls.filter(([, options]) => !options).map(([word]) => word),
  ).toEqual(["aa", "bb"]);
});
