// What a page must reach on Lighthouse's phone, on the median of its runs.
// The time a runner takes varies, so performance has a margin; the other scores
// do not vary.
const KIB = 1024;

const score = (minScore) => ["error", { minScore }];
const atMost = (maxNumericValue) => ["error", { maxNumericValue }];

const assertions = {
  "categories:performance": score(0.95),
  "categories:accessibility": score(1),
  "categories:best-practices": score(1),
  "categories:seo": score(1),

  "largest-contentful-paint": atMost(2500),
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
