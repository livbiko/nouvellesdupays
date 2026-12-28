import AsyncStorage from '@react-native-async-storage/async-storage';
import { useCallback, useEffect, useRef, useState } from 'react';
import type { Article } from './types';
import { touch } from './util';

export const SITE = 'https://nouvellesdupays.com';
export const EMAIL = 'contact@nouvellesdupays.com';
const TIMEOUT_MS = 20_000;
const CACHE = 'cache:';
const CACHE_ORDER = 'cache-order';
// Android gives AsyncStorage 6 MB in all, shared with the reader's settings. A list is about 30 KB.
const CACHE_MAX = 60;

async function getJson<T>(path: string): Promise<T> {
  const abort = new AbortController();
  const timer = setTimeout(() => abort.abort(), TIMEOUT_MS);
  try {
    const res = await fetch(`${SITE}${path}`, { signal: abort.signal, headers: { Accept: 'application/json' } });
    if (!res.ok) throw new Error(`${path}: ${res.status}`);
    return (await res.json()) as T;
  } finally {
    clearTimeout(timer);
  }
}

let writes: Promise<void> = Promise.resolve();
/** Keeps the most recently loaded lists only. Writes run one at a time so the order list stays right. */
function remember(path: string, data: unknown) {
  writes = writes.then(async () => {
    const { keep, drop } = touch(JSON.parse((await AsyncStorage.getItem(CACHE_ORDER)) ?? '[]'), path, CACHE_MAX);
    await AsyncStorage.multiRemove(drop.map((p) => CACHE + p));
    await AsyncStorage.setItem(CACHE_ORDER, JSON.stringify(keep));
    await AsyncStorage.setItem(CACHE + path, JSON.stringify(data));
  }).catch(() => {});
}

export const PAGE = 30;
const country = (iso: string) => `/api/countries/${encodeURIComponent(iso)}`;
export const paths = {
  countries: '/api/countries',
  articles: (iso: string, category: string | null) =>
    `${country(iso)}/articles?limit=${PAGE}${category ? `&category=${encodeURIComponent(category)}` : ''}`,
  /** The newest article of each outlet, so that one busy outlet cannot fill the screen. */
  latestByOutlet: (iso: string) => `${country(iso)}/articles?limit=8&distinct_publisher=1`,
  publishers: (iso: string) => `${country(iso)}/publishers`,
  stories: (iso: string) => `${country(iso)}/titrologie`,
  featured: (iso: string) => `${country(iso)}/featured`,
  /** The newest articles of every section, among which "Breaking" keeps those of the last hour. */
  newest: (iso: string) => `${country(iso)}/articles?limit=60`,
  channels: (iso: string) => `${country(iso)}/video-channels`,
  facebookPages: (iso: string) => `/api/facebook/pages?per=60&country=${encodeURIComponent(iso)}`,
  africa: '/api/africa/summary',
  africaRegion: (region: string) => `/api/africa/regions/${encodeURIComponent(region)}/articles?limit=60`,
  rankings: '/api/rankings',
  videos: (iso: string | null) => `/api/youtube/latest-videos?limit=40${iso ? `&country=${encodeURIComponent(iso)}` : ''}`,
};
export const articlesPage = (iso: string, category: string | null, offset: number) =>
  getJson<Article[]>(`${paths.articles(iso, category)}&offset=${offset}`);

/**
 * Loads a path, showing the copy saved on the phone while the network answers (and instead of it when offline).
 * `stale` means the network failed and what is shown is that saved copy.
 */
export function useApi<T>(path: string | null) {
  const [state, setState] = useState<{ path: string | null; data: T | null; failed: boolean; loading: boolean }>({
    path, data: null, failed: false, loading: true,
  });
  const latest = useRef(0);

  const load = useCallback(async () => {
    if (!path) return;
    const run = ++latest.current;
    const current = () => run === latest.current;
    setState((s) => (s.path === path ? { ...s, loading: true } : { path, data: null, failed: false, loading: true }));
    let answered = false;
    AsyncStorage.getItem(CACHE + path).then((raw) => {
      if (raw && !answered && current()) {
        const saved = JSON.parse(raw) as T;
        setState((s) => (s.data ? s : { ...s, data: saved }));
      }
    }).catch(() => {});
    try {
      const data = await getJson<T>(path);
      answered = true;
      if (current()) setState({ path, data, failed: false, loading: false });
      remember(path, data);
    } catch {
      if (current()) setState((s) => ({ ...s, failed: true, loading: false }));
    }
  }, [path]);

  useEffect(() => {
    load();
    return () => { latest.current++; };
  }, [load]);

  const fresh = state.path === path;
  const data = fresh ? state.data : null;
  const failed = fresh && state.failed;
  return { data, loading: !fresh || state.loading, error: failed && !data, stale: failed && !!data, reload: load };
}
