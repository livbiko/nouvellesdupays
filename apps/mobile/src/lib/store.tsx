import AsyncStorage from '@react-native-async-storage/async-storage';
import { useLocales } from 'expo-localization';
import { createContext, use, useCallback, useEffect, useMemo, useState, type ReactNode } from 'react';
import { translate, type Key, type Lang } from './i18n';
import type { Article } from './types';

// Everything here stays on the phone: no account, no identifier, nothing sent anywhere.
interface Saved { country: string | null; language: Lang | null; articles: Article[] }
const KEY = 'settings:v1';
const FALLBACK_COUNTRY = 'CI';

interface Store {
  country: string;
  setCountry: (iso: string) => void;
  lang: Lang;
  language: Lang | null;
  setLanguage: (l: Lang | null) => void;
  t: (key: Key) => string;
  articles: Article[];
  isSaved: (id: number) => boolean;
  toggleSaved: (a: Article) => void;
}
const Context = createContext<Store | null>(null);

export function StoreProvider({ children }: { children: ReactNode }) {
  const [saved, setSaved] = useState<Saved | null>(null);
  const locale = useLocales()[0];

  useEffect(() => {
    const empty: Saved = { country: null, language: null, articles: [] };
    AsyncStorage.getItem(KEY)
      .then((raw) => setSaved(raw ? { ...empty, ...JSON.parse(raw) } : empty))
      .catch(() => setSaved(empty));
  }, []);

  useEffect(() => {
    if (saved) AsyncStorage.setItem(KEY, JSON.stringify(saved)).catch(() => {});
  }, [saved]);

  const update = useCallback((change: (s: Saved) => Partial<Saved>) => setSaved((s) => (s ? { ...s, ...change(s) } : s)), []);
  const device = locale?.languageCode === 'en' ? 'en' : 'fr'; // French is the site's own language

  const store = useMemo<Store | null>(() => {
    if (!saved) return null;
    const lang = saved.language ?? device;
    const ids = new Set(saved.articles.map((a) => a.id));
    return {
      country: saved.country ?? locale?.regionCode?.toUpperCase() ?? FALLBACK_COUNTRY,
      setCountry: (iso) => update(() => ({ country: iso })),
      lang,
      language: saved.language,
      setLanguage: (language) => update(() => ({ language })),
      t: (key) => translate(lang, key),
      articles: saved.articles,
      isSaved: (id) => ids.has(id),
      toggleSaved: (a) => update((s) => ({
        articles: s.articles.some((x) => x.id === a.id) ? s.articles.filter((x) => x.id !== a.id) : [a, ...s.articles],
      })),
    };
  }, [saved, device, locale?.regionCode, update]);

  return store ? <Context value={store}>{children}</Context> : null;
}

export function useStore(): Store {
  const store = use(Context);
  if (!store) throw new Error('useStore outside StoreProvider');
  return store;
}
