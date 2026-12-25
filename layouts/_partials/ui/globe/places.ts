// What a map shows.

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

/** A city the map names without a marker's weight, such as a capital. */
export interface Town {
  name: string;
  country: string;
  lat: number;
  lon: number;
}

/** Someone whose path the globe draws: the ids of its places, in order. */
export interface Traveller {
  slug: string;
  path: string[];
}
