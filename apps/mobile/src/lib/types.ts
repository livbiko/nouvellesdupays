// The parts of the public API (apps/api/src/routes.js, youtubeDirectory.js) this app reads.
export interface Country {
  iso_code: string;
  name: string;
  region: string;
  capital: string | null;
  population: string | number | null;
  languages: string[];
  flag_url: string | null;
  lat: number;
  lng: number;
}

export interface Article {
  id: number;
  headline: string;
  summary: string | null;
  image_url: string | null;
  original_url: string;
  category: string;
  published_at: string | null;
  publisher_name: string;
  /** Only in lists that mix countries. */
  country_iso?: string;
  country_name?: string;
}

export interface Publisher {
  id: number;
  name: string;
  homepage_url: string;
  logo_url: string | null;
  feed_status: string;
}

export interface Story {
  headline: string;
  articles: {
    headline: string;
    original_url: string;
    published_at: string | null;
    publisher_name: string;
    tag: string | null;
  }[];
}

export interface Video {
  youtube_video_id: string;
  url: string;
  title: string;
  published_at: string | null;
  thumbnail_url: string;
  channel_name: string | null;
  country_iso: string | null;
}

export interface Channel {
  id: number;
  name: string;
  description: string | null;
  platform: string;
  channel_url: string | null;
  page_url: string | null;
  logo_url: string | null;
}

export interface Channels {
  live_now: Channel[];
  national_tv: Channel[];
  local_voices: Channel[];
  africa_voices?: Channel[];
}

export interface FacebookPage {
  key: string;
  name: string;
  url: string;
}

export interface AfricaSummary {
  regions: {
    region: string;
    countries: { iso_code: string; name: string; flag_url: string | null; articles_24h: number }[];
  }[];
}

export interface Ranked {
  id: number;
  name: string;
  account_url: string;
  country_name: string;
  country_iso: string;
  country_flag_url: string | null;
  metric_value: number;
}

export interface Rankings {
  youtube_by_subscribers: Ranked[];
  youtube_by_views: Ranked[];
}
