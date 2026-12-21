// Counts one page view. docs/en/despliegue.md lists what the Worker stores.

function referrer(): string {
  if (!document.referrer) return "";
  const { host } = new URL(document.referrer);
  return host === location.host ? "" : host;
}

if (!navigator.webdriver) {
  navigator.sendBeacon(
    "/api/visit",
    new Blob([JSON.stringify({ path: location.pathname, from: referrer() })], {
      type: "application/json",
    }),
  );
}

export {};
