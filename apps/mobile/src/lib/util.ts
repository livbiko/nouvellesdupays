// Pure helpers, kept free of React Native imports so `npm test` can run them in Node.

/** Links come from hundreds of outside feeds: only ever open ordinary web addresses. */
export function safeUrl(url: string | null | undefined): string | null {
  const trimmed = (url ?? '').trim();
  return /^https?:\/\/[^\s/]+/i.test(trimmed) ? trimmed : null;
}

/** Android refuses plain-http pictures, so ask for the https version. */
export function imageUrl(url: string | null | undefined): string | null {
  const safe = safeUrl(url);
  return safe ? safe.replace(/^http:/i, 'https:') : null;
}

/** Adds a page to a list. New articles shift the offsets, so a page can repeat rows already shown. */
export function appendUnique<T extends { id: number }>(current: T[], next: T[]): T[] {
  const seen = new Set(current.map((x) => x.id));
  const fresh = next.filter((x) => !seen.has(x.id) && seen.add(x.id));
  return fresh.length ? [...current, ...fresh] : current;
}

/** Search text without accents or case: "cote" finds "Côte d'Ivoire". */
export function fold(text: string): string {
  return text.normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase().trim();
}

export type Age = { unit: 'now' | 'min' | 'hour' | 'day' | 'date'; value: number };

export function age(iso: string | null | undefined, now = Date.now()): Age | null {
  const at = iso ? Date.parse(iso) : NaN;
  if (Number.isNaN(at)) return null;
  const minutes = Math.floor((now - at) / 60000);
  if (minutes < 1) return { unit: 'now', value: 0 };
  if (minutes < 60) return { unit: 'min', value: minutes };
  if (minutes < 24 * 60) return { unit: 'hour', value: Math.floor(minutes / 60) };
  const days = Math.floor(minutes / (24 * 60));
  return days < 7 ? { unit: 'day', value: days } : { unit: 'date', value: at };
}

/** Published in the last `hours`; an outlet that went quiet should not lead the page. */
export function isRecent(iso: string | null | undefined, hours: number, now = Date.now()): boolean {
  const at = iso ? Date.parse(iso) : NaN;
  return at > now - hours * 3600_000;
}

/** Moves `key` to the front of a most-recent-first list and says which keys no longer fit. */
export function touch(keys: string[], key: string, max: number): { keep: string[]; drop: string[] } {
  const order = [key, ...keys.filter((k) => k !== key)];
  return { keep: order.slice(0, max), drop: order.slice(max) };
}

export const CONTINENTS = ['africa', 'europe', 'americas', 'middleEast', 'asia', 'oceania'] as const;
export type Continent = (typeof CONTINENTS)[number];

/** Same grouping as the website's YouTube directory; the Americas are one group here. */
export function continentOf(region: string): Continent {
  if (/Africa/.test(region)) return 'africa';
  if (/Europe/.test(region)) return 'europe';
  if (/America|Caribbean/.test(region)) return 'americas';
  if (region === 'Middle East') return 'middleEast';
  if (region === 'Oceania') return 'oceania';
  return 'asia';
}
