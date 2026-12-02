export interface Country {
  iso_code: string;
  name: string;
  region: string;
  capital: string | null;
  population: number | null;
  languages: string[];
  timezone: string | null;
  flag_url: string | null;
  lat: number;
  lng: number;
}

// /source/<slug> (GET /api/sources/:slug). Audience figures are only ever publicly measured
// values with their source; a platform without one shows nothing, never an estimate.
export interface SourceAudience {
  metric: 'subscribers' | 'followers' | 'total_views' | 'video_count' | 'avg_recent_views' | 'recent_uploads_30d';
  value: number;
  source: 'youtube_data_api' | 'reviewer';
  measured_at: string;
}

export interface PublisherScore {
  kind: 'activity' | 'reliability' | 'quality' | 'audience' | 'overall';
  total_score: number;
  score_band: 'low' | 'moderate' | 'good' | 'high' | 'priority';
  score_breakdown: Record<string, unknown>;
}

export interface SourceProfile {
  id: number;
  slug: string;
  name: string;
  homepage_url: string;
  logo_url: string | null;
  feed_status: 'active' | 'unavailable' | 'pending';
  language: string;
  source_type: string | null;
  creator_kind: 'organisation' | 'individual';
  description: string | null;
  city: string | null;
  country_name: string;
  country_iso: string;
  country_region: string | null;
  editorial_tags: string[] | null;
  editorial_confidence: 'high' | 'medium' | 'low' | 'unknown' | null;
  ownership_type: string | null;
  owner: string | null;
  editorial_review_required: boolean | null;
  feeds: { feed_type: string; feed_url: string; enabled: boolean; last_success_at: string | null; consecutive_failures: number }[];
  social_accounts: {
    platform: 'youtube' | 'facebook' | 'tiktok' | 'x' | 'instagram';
    url: string;
    handle: string | null;
    verification: 'unverified' | 'linked_from_site' | 'verified';
    status: string;
    audience: SourceAudience[];
  }[];
  articles: { id: number; headline: string; original_url: string; published_at: string | null; category: string | null }[];
  scores: PublisherScore[];
  rank_in_country: number | null;
  total_in_country: number | null;
}


export interface PublisherSearchResult {
  id: number;
  slug: string;
  name: string;
  homepage_url: string;
  logo_url: string | null;
  country_iso: string;
  country_name: string;
  country_flag_url: string | null;
  country_region: string | null;
  overall_score: number | null;
  score_band: 'low' | 'moderate' | 'good' | 'high' | 'priority' | null;
  top_subscribers: number | null;
}

export interface SourceIndexEntry {
  slug: string;
  name: string;
  country_iso: string;
  latest_at: string | null;
}

export interface Publisher {
  id: number;
  slug?: string | null;
  name: string;
  homepage_url: string;
  logo_url: string | null;
  feed_status: 'active' | 'unavailable' | 'pending' | 'suspended';
  language: string;
  source_type: string | null;
  feed_url: string | null;
  feed_type: 'rss' | 'atom' | 'sitemap-news' | null;
  youtube_url: string | null;
  facebook_url: string | null;
  instagram_url: string | null;
  tiktok_url: string | null;
  editorial_tags: string[] | null;
  editorial_confidence: 'high' | 'medium' | 'low' | 'unknown' | null;
  top_subscribers: number | null;
  overall_score: number | null;
}

export interface Article {
  id: number;
  headline: string;
  summary: string | null;
  image_url: string | null;
  original_url: string;
  author: string | null;
  category: string;
  published_at: string | null;
  publisher_id: number;
  publisher_name: string;
  publisher_url: string;
  editorial_tags: string[] | null;
  editorial_confidence: 'high' | 'medium' | 'low' | 'unknown' | null;
}

export interface VideoChannel {
  id: number;
  name: string;
  description: string | null;
  topic: string | null;
  platform: 'youtube' | 'terrestrial' | 'satellite' | 'cable' | 'iptv' | 'streaming';
  youtube_channel_id: string | null;
  channel_url: string;
  page_url: string | null;
  logo_url: string | null;
  category?: string;
  country_iso?: string;
  country_name?: string;
  country_flag_url?: string | null;
  subscriber_count?: number | null;
  is_selected_country?: boolean;
  latest_video: { title: string | null; url: string | null; published_at: string | null } | null;
}

export interface VideoChannels {
  live_now: VideoChannel[];
  local_voices: VideoChannel[];
  national_tv: VideoChannel[];
  // Pan-African channels, present (possibly empty) for African countries
  // only. Optional so an older API response still type-checks.
  africa_voices?: VideoChannel[];
}

export interface TitrologieArticle {
  headline: string;
  original_url: string;
  published_at: string | null;
  publisher_name: string;
  tag: string | null;
}

export interface TitrologieCluster {
  headline: string;
  articles: TitrologieArticle[];
}

export interface EvidenceSource {
  category: string;
  url: string;
  note?: string;
  accessed_at?: string;
}

export interface EditorialProfile {
  publisher_id: number;
  publisher_name: string;
  country_name: string;
  ownership_type: string | null;
  owner: string | null;
  classification_tags: string[];
  political_party_association: string | null;
  historical_context: string | null;
  current_context: string | null;
  confidence: 'high' | 'medium' | 'low' | 'unknown';
  evidence_summary: string | null;
  evidence_sources: EvidenceSource[];
  classification_date: string | null;
  last_reviewed: string | null;
  evidence_date: string | null;
}

export interface LandingVideo {
  id: number;
  youtube_video_id: string;
  slug: string;
  title: string;
  description: string | null;
  thumbnail_url: string;
  channel_name: string | null;
  channel_url: string | null;
  language: string | null;
  category: string | null;
  published_at: string | null;
  landing_headline: string | null;
  landing_cta_text: string | null;
  country_iso: string | null;
  country_name: string | null;
  country_flag_url: string | null;
}

export interface LandingPayload {
  video: LandingVideo;
  country: {
    iso_code: string;
    name: string;
    region: string;
    capital: string | null;
    population: number | null;
    languages: string[];
    flag_url: string | null;
  } | null;
  publisher: { id: number; name: string; homepage_url: string; logo_url: string | null } | null;
  related_videos: LandingVideo[];
  related_news: {
    id: number;
    headline: string;
    original_url: string;
    published_at: string | null;
    image_url: string | null;
    publisher_id: number;
    publisher_name: string;
  }[];
  cta_text: string;
}

// /africa/rankings (GET /api/rankings). Values only when audience_metrics has
// rows; never estimated — an entry without numbers simply won't appear in the list.
export interface RankingsEntry {
  id: number;
  slug: string | null;
  name: string;
  homepage_url: string;
  logo_url: string | null;
  country_name: string;
  country_iso: string;
  country_region: string | null;
  country_flag_url: string | null;
  platform: 'youtube' | 'facebook' | 'tiktok' | 'x' | 'instagram';
  account_url: string;
  handle: string | null;
  verification: string;
  metric_value: number;
  metric_name: string;
  measured_at: string;
}

export interface EditorialRankEntry {
  id: number;
  slug: string;
  name: string;
  homepage_url: string;
  logo_url: string | null;
  country_name: string;
  country_iso: string;
  country_region: string | null;
  country_flag_url: string | null;
  total_score: number;
  score_band: 'low' | 'moderate' | 'good' | 'high' | 'priority';
  computed_at: string;
}

export interface RankingsData {
  youtube_by_subscribers: RankingsEntry[];
  youtube_by_views: RankingsEntry[];
  all_by_followers: RankingsEntry[];
  editorial_by_overall: EditorialRankEntry[];
}

export interface AfricaCountry {
  iso_code: string;
  name: string;
  capital: string | null;
  population: number | null;
  flag_url: string | null;
  publishers: number;
  articles_24h: number;
  latest_at: string | null;
  national_tv: number;
  voices: number;
}

export interface AfricaSummary {
  regions: { region: string; countries: AfricaCountry[] }[];
}

export interface RegionArticle {
  id: number;
  headline: string;
  summary: string | null;
  image_url: string | null;
  original_url: string;
  category: string;
  published_at: string | null;
  publisher_id: number;
  publisher_name: string;
  publisher_url: string;
  country_iso: string;
  country_name: string;
  country_flag_url: string | null;
}

// Public creator directory (Build #231): approved creators only.
export type CreatorKind = 'individual' | 'group' | 'media_brand';

// CR-2026-11-16-11: GET /api/youtube/directory. Numbers are null when unknown (never estimated).
export interface DirectoryEntry {
  key: string;
  source: 'createur' | 'chaine';
  name: string;
  description: string | null;
  profile_path: string | null;
  url: string | null;
  avatar_url: string | null;
  country_iso: string | null;
  country_name: string | null;
  flag_url: string | null;
  region: string | null;
  continent: string | null;
  type: string | null;
  // A channel curated in several countries or rails is one entry (country_name "N pays", country_iso null).
  types?: string[];
  country_list?: { iso: string; name: string; flag_url: string | null; continent: string | null; region?: string | null }[];
  categories: string[];
  primary_category: string | null;
  languages: string[];
  languages_from_country: boolean;
  subscribers: number | null;
  total_views: number | null;
  stats_measured_at?: string | null; // CR-2026-11-18-02: date of the channel_metrics measurement
  score: number | null;
  rank: number | null;
  growth: number | null;
}

// CR-2026-11-18-08: GET /api/youtube/latest-videos item - a directory channel's upload, read daily from the official API.
export interface LatestVideo {
  youtube_video_id: string;
  url: string;
  title: string;
  published_at: string;
  thumbnail_url: string | null;
  channel_name: string;
  channel_url: string | null;
  profile_path: string | null;
  country_iso: string | null;
  country_name: string | null;
  flag_url: string | null;
  // CR-2026-11-25-04
  type?: string | null;
  category?: string | null;
  category_name?: string | null;
  category_name_en?: string | null;
  category_names?: Record<string, string> | null;
}

// CR-2026-11-25-04: GET /api/youtube/explorer - continents (Africa by region) -> countries -> categories -> subcategories.
export interface ExplorerCategoryCount {
  slug: string;
  count: number;
  subcategories?: { slug: string; count: number }[];
}

export interface ExplorerCountry {
  iso: string;
  name: string;
  flag_url: string | null;
  count: number;
  categories: ExplorerCategoryCount[];
}

export interface ExplorerGroup {
  key: string;
  label: string;
  count: number;
  countries: ExplorerCountry[] | null;
  regions?: ExplorerGroup[] | null;
}

export interface YoutubeExplorer {
  continents: ExplorerGroup[];
  categories: { slug: string; parent_slug: string | null; name_fr: string; name_en?: string | null; names?: Record<string, string> | null }[];
}

export interface DirectoryCountryFacet {
  iso: string;
  name: string;
  flag_url: string | null;
  continent: string | null;
  region?: string | null;
  count: number;
  creators: number;
  categories: string[];
}

export interface YoutubeDirectory {
  total: number;
  page: number;
  per: number;
  sort: string;
  items: DirectoryEntry[];
  facets: {
    continents: { key: string; label: string; count: number }[];
    countries: DirectoryCountryFacet[];
    categories: { slug: string; name_fr: string; name_en?: string | null; names?: Record<string, string> | null; parent_slug: string | null; count: number }[];
    types: { key: string; label: string; count: number }[];
    languages: { key: string; label: string; count: number }[];
  };
  // CR-2026-11-17-03: with a place filter, what exists in that place (nested menus); every switched-on category.
  place_facets?: YoutubeDirectory['facets'] | null;
  taxonomy?: DirectoryCategory[];
}

export interface DirectoryCategory {
  slug: string;
  parent_slug: string | null;
  name_fr: string;
  name_en?: string | null;
  names?: Record<string, string> | null;
  description_fr: string | null;
}

export interface CreatorListEntry {
  slug: string;
  display_name: string;
  creator_kind: CreatorKind;
  confidence: string;
  languages: string[];
  approved_at: string | null;
  updated_at: string;
  country_iso: string | null;
  country_name: string | null;
  region: string | null;
  primary_category: string | null;
  primary_category_en?: string | null; // CR-2026-11-25-06
  primary_category_names?: Record<string, string> | null;
  subscribers: number | null;
  profile_image_url: string | null;
  score: number | null; // latest global overall score (Build #235), null when not ranked
  rank: number | null;
}

// Build #255: countries with approved creators, and one country's creator page (/youtube/<country> since Build #261).
export interface CreatorCountry {
  iso: string;
  name: string;
  region: string | null;
  approved: number;
  has_page: boolean;
}

export interface CreatorMetric {
  value: number;
  source: string;
  measured_at: string;
}

export interface CountryCreator {
  slug: string;
  display_name: string;
  creator_kind: CreatorKind;
  confidence: string;
  languages: string[];
  categories: { slug: string; name_fr: string; name_en?: string | null; names?: Record<string, string> | null; is_primary: boolean }[];
  channel: {
    platform: string;
    url: string;
    handle: string | null;
    profile_image_url: string | null;
    platform_verified: boolean | null;
    channel_id: string | null; // YouTube UC… id, for the latest-videos embed (Build #261)
    metrics: Record<string, CreatorMetric>;
  } | null;
  rank: number | null; // overall rank in the country, latest computation; null until ranked
  score: number | null;
  total: number | null;
  ranked_at: string | null;
}

export interface CountryCreatorsPage {
  country: { iso: string; name: string; region: string | null; flag_url: string | null };
  min_creators: number;
  creators: CountryCreator[];
}

export type RankingDimension = 'overall' | 'popularity' | 'engagement' | 'content' | 'growth' | 'activity';

export interface CreatorRanking {
  scope: 'country' | 'region' | 'africa' | 'global' | 'category';
  scope_key: string;
  dimension: RankingDimension;
  rank: number;
  score: number;
  total: number;
  computed_at: string;
}

export interface CreatorAudience {
  metric: string;
  value: number;
  source: string;
  measured_at: string;
}

export interface CreatorProfile {
  slug: string;
  display_name: string;
  creator_kind: CreatorKind;
  confidence: string;
  languages: string[];
  bio: string | null;
  official_website: string | null;
  publisher_slug: string | null;
  publisher_name: string | null;
  approved_at: string | null;
  updated_at: string;
  country_iso: string | null;
  country_name: string | null;
  region: string | null;
  categories: { slug: string; name_fr: string; name_en: string; is_primary: boolean }[];
  accounts: {
    platform: string;
    url: string;
    handle: string | null;
    display_name: string | null;
    profile_image_url: string | null;
    verification: string;
    platform_verified: boolean | null;
    channel_id: string | null; // YouTube UC… id, for the uploads-playlist embed (Build #260)
    audience: CreatorAudience[];
  }[];
  evidence: string[];
  rankings: CreatorRanking[];
  history: { day: string; subscribers: number | null; total_views: number | null }[]; // Build #260, oldest first
  ranking_inputs: { used: RankingDimension[]; missing: RankingDimension[]; weights: Record<string, number> } | null;
}

// CR-2026-11-27-01: a Facebook video entered by an admin (GET /api/facebook/directory, /latest). thumbnail_url is a
// path on our API (the admin's upload) or null; player_url is Facebook's official player, loaded only on click.
export interface FacebookVideo {
  key: string;
  id: number;
  url: string;
  player_url: string;
  title: string;
  page_name: string;
  page_url: string | null;
  published_at: string;
  thumbnail_url: string | null;
  country_iso: string | null;
  country_name: string | null;
  flag_url: string | null;
  continent: string | null;
  type: string | null;
  language: string | null;
  category: string | null;
}

// 2026-12-02: a media's Facebook page (GET /api/facebook/pages) - the link found on the media's own website
// (verification 'unverified' / 'linked_from_site') or checked by our team ('verified').
export interface FacebookPage {
  key: string;
  id: number;
  name: string;
  url: string;
  verification: 'unverified' | 'linked_from_site' | 'verified';
  source_path: string | null;
  homepage_url: string | null;
  country_iso: string | null;
  country_name: string | null;
  flag_url: string | null;
  continent: string | null;
  language: string | null;
}

export interface FacebookPagesDirectory {
  total: number;
  page: number;
  per: number;
  items: FacebookPage[];
  facets: YoutubeDirectory['facets'];
  place_facets?: YoutubeDirectory['facets'] | null;
}

export interface FacebookDirectory {
  total: number;
  page: number;
  per: number;
  items: FacebookVideo[];
  facets: YoutubeDirectory['facets'];
  place_facets?: YoutubeDirectory['facets'] | null;
  taxonomy?: DirectoryCategory[];
  updated_at: string | null;
}
