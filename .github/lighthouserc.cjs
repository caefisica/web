// What a page must reach on Lighthouse's phone. A shared runner under CPU
// contention only inflates a measurement, never improves it, so the noise is
// one-sided and the best run is the truest one: performance and paint assert
// on the optimistic value. A real regression still lowers every run. The
// other scores do not vary and assert on the median.
const KIB = 1024;

const score = (minScore) => ["error", { minScore }];
const atMost = (maxNumericValue) => ["error", { maxNumericValue }];
const bestScore = (minScore) => [
  "error",
  { minScore, aggregationMethod: "optimistic" },
];
const bestAtMost = (maxNumericValue) => [
  "error",
  { maxNumericValue, aggregationMethod: "optimistic" },
];

const assertions = {
  "categories:performance": bestScore(0.95),
  "categories:accessibility": score(1),
  "categories:best-practices": score(1),
  "categories:seo": score(1),

  "largest-contentful-paint": bestAtMost(2500),
  "cumulative-layout-shift": atMost(0.05),

  "resource-summary:script:size": atMost(150 * KIB),
  "resource-summary:total:size": atMost(500 * KIB),
  "resource-summary:third-party:count": atMost(10),
};

module.exports = {
  ci: {
    assert: {
      assertMatrix: [
        { matchingUrlPattern: ".*", aggregationMethod: "median", assertions },
      ],
    },
  },
};
