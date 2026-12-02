// Server-side (React Server Component) API access for the landing pages.
// API_INTERNAL_URL lets the web pods talk to the API over the cluster
// network (http://nouvellesdupays-api...:4000) instead of going back out
// through the public ingress; it falls back to the public URL.
import type {
  AfricaSummary, Article, Country, CountryCreatorsPage, CreatorCountry, CreatorListEntry, CreatorProfile, LandingPayload, LandingVideo, Publisher, PublisherSearchResult, RankingsData, RegionArticle, SourceIndexEntry, SourceProfile,
  TitrologieCluster, VideoChannel, VideoChannels, YoutubeDirectory, LatestVideo, YoutubeExplorer, FacebookDirectory, FacebookVideo, FacebookPagesDirectory,
} from './types';

const API_URL = process.env.API_INTERNAL_URL || process.env.NEXT_PUBLIC_API_URL || 'http://localhost:4000';

export class ApiUnavailableError extends Error {}

// revalidate 0 = no cache (fresh on every request).
async function getJson<T>(path: string, revalidate = 60): Promise<T | null> {
  let res: Response;
  try {
    const caching: RequestInit = revalidate === 0 ? { cache: 'no-store' } : { next: { revalidate } };
    res = await fetch(`${API_URL}${path}`, { ...caching, signal: AbortSignal.timeout(8000) });
  } catch (err) {
    console.error(`[serverApi] ${path} unreachable: ${(err as Error).message}`);
    throw new ApiUnavailableError(path);
  }
  if (res.status === 404) return null;
  if (!res.ok) {
    console.error(`[serverApi] ${path} returned ${res.status}`);
    throw new ApiUnavailableError(path);
  }
  return res.json() as Promise<T>;
}

export const serverApi = {
  // Not cached: with a revalidate window, Next.js kept serving the last good
  // render after an admin suspended a video (the refresh got a 404 and the
  // stale page stayed public until the web pods restarted - seen 2026-10-08).
  // Fetching fresh makes suspend/reject take effect on the next request.
  landing: (slug: string) => getJson<LandingPayload>(`/api/youtube/videos/${encodeURIComponent(slug)}`, 0),
  videos: (params = '') => getJson<LandingVideo[]>(`/api/youtube/videos${params}`, 120),
  africaChannels: (limit = 48) => getJson<VideoChannel[]>(`/api/youtube/channels?limit=${limit}`, 600),

  // /africa pages: news moves fast but a few minutes of cache is fine, and it
  // keeps a crawler hitting every country page from hammering the API.
  africaSummary: () => getJson<AfricaSummary>('/api/africa/summary', 300),
  regionArticles: (region: string, limit = 24) =>
    getJson<RegionArticle[]>(`/api/africa/regions/${encodeURIComponent(region)}/articles?limit=${limit}`, 120),
  country: (iso: string) => getJson<Country>(`/api/countries/${iso}`, 3600),
  countryArticles: (iso: string, params: string) => getJson<Article[]>(`/api/countries/${iso}/articles?${params}`, 120),
  featured: (iso: string) => getJson<Article[]>(`/api/countries/${iso}/featured`, 120),
  publishers: (iso: string) => getJson<Publisher[]>(`/api/countries/${iso}/publishers`, 600),
  videoChannels: (iso: string) => getJson<VideoChannels>(`/api/countries/${iso}/video-channels`, 600),
  titrologie: (iso: string) => getJson<TitrologieCluster[]>(`/api/countries/${iso}/titrologie`, 300),

  // /source/<slug> pages and the sitemap. The profile is not cached, for the same reason as `landing`: after a
  // publisher was suspended the API returned 404 but the page kept the last good render, linking readers to a
  // parked domain, until the web pods restarted (Notre Voie, 2026-11-10). ~60 views a day, 0.1-0.4 s each.
  source: (slug: string) => getJson<SourceProfile>(`/api/sources/${encodeURIComponent(slug)}`, 0),
  sources: () => getJson<SourceIndexEntry[]>('/api/sources', 3600),

  // /africa/rankings: top African media by publicly measured audience.
  // Cached 1 hour — audience data is refreshed at most weekly.
  rankings: () => getJson<RankingsData>('/api/rankings', 3600),

  // /creators pages and the sitemap: approved creators only. The profile is not cached, like `source`, so a creator
  // an admin rejects or flags disappears on the next request instead of after the web pods restart.
  creators: (params = '') => getJson<CreatorListEntry[]>(`/api/creators${params}`, 300),
  creator: (slug: string) => getJson<CreatorProfile>(`/api/creators/${encodeURIComponent(slug)}`, 0),
  // Build #255: which countries have a creator page, and one country's page (not cached, like the profile).
  creatorCountries: () => getJson<CreatorCountry[]>('/api/creators/countries', 300),
  countryCreators: (iso: string) => getJson<CountryCreatorsPage>(`/api/creators/countries/${encodeURIComponent(iso)}`, 0),
  // CR-2026-11-16-11: /youtube directory (channels + approved creators, filters, facets). The API caches 5 min.
  youtubeDirectory: (qs: string) => getJson<YoutubeDirectory>(`/api/youtube/directory${qs}`, 0),
  // CR-2026-11-18-08: the directory channels' newest uploads (stored daily from the official API; the API caches 5 min).
  latestVideos: (qs = '') => getJson<{ items: LatestVideo[]; updated_at?: string | null }>(`/api/youtube/latest-videos${qs}`, 0),
  // CR-2026-11-25-04: the "Explorer par pays" tree (counts from the directory, the API caches 5 min).
  youtubeExplorer: () => getJson<YoutubeExplorer>('/api/youtube/explorer', 0),

  // CR-2026-11-27-01: /facebook - videos entered by an admin (the API caches 1 min and forgets on every admin change).
  facebookDirectory: (qs: string) => getJson<FacebookDirectory>(`/api/facebook/directory${qs}`, 0),
  facebookLatest: (qs = '') => getJson<{ items: FacebookVideo[]; updated_at: string | null }>(`/api/facebook/latest${qs}`, 0),
  facebookExplorer: () => getJson<YoutubeExplorer>('/api/facebook/explorer', 0),
  // 2026-12-02: the media's Facebook pages (API caches 10 min).
  facebookPages: (qs: string) => getJson<FacebookPagesDirectory>(`/api/facebook/pages${qs}`, 300),
  facebookPagesExplorer: () => getJson<YoutubeExplorer>('/api/facebook/pages/explorer', 300),

  // /publishers: searchable directory of all active publishers.
  // Short cache (60 s) since scores update daily and search results should feel fresh.
  publisherSearch: (q = '', limit = 100) =>
    getJson<PublisherSearchResult[]>(`/api/publishers?q=${encodeURIComponent(q)}&limit=${limit}`, 60),
};

export const SITE_URL = 'https://nouvellesdupays.com';
