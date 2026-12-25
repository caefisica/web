// Counts one page view. docs/en/despliegue.md lists what the Worker stores.
import params from "@params";

function referrer(): string {
  if (!document.referrer) return "";
  const { host } = new URL(document.referrer);
  return host === location.host ? "" : host;
}

if (params.counter && !navigator.webdriver) {
  navigator.sendBeacon(
    params.counter,
    new Blob([JSON.stringify({ path: location.pathname, from: referrer() })], {
      type: "application/json",
    }),
  );
}
