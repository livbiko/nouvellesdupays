import names from './countryNames.json';
import { age, type Continent } from './util';

export type Lang = 'fr' | 'en';

const strings = {
  fr: {
    news: 'Actualités', countries: 'Pays', videos: 'Vidéos', saved: 'Enregistrés', settings: 'Réglages',
    stories: 'Titrologie', media: 'Médias', byOutlet: 'La une de chaque média', allNews: 'Toutes les actualités', all: 'Tout',
    storiesIntro: 'La même actualité, racontée par plusieurs médias.',
    storiesEmpty: 'Aucune actualité couverte par plusieurs perspectives éditoriales ces dernières 48 heures.',
    empty: 'Aucun article pour le moment.', emptyCategory: 'Aucun article dans cette rubrique.',
    emptyMedia: 'Aucun média répertorié pour le moment.', emptyVideos: 'Aucune vidéo récente.',
    emptySaved: 'Aucun article enregistré', emptySavedHint: 'Touchez le signet d’un article pour le retrouver ici.',
    searchCountry: 'Rechercher un pays', noCountry: 'Aucun pays trouvé.',
    offline: 'Impossible de charger. Vérifiez votre connexion.', stale: 'Hors connexion : dernières informations enregistrées.',
    retry: 'Réessayer', save: 'Enregistrer', unsave: 'Retirer des enregistrés', share: 'Partager',
    myCountry: 'Mon pays', setMyCountry: 'Choisir comme mon pays', isMyCountry: 'C’est mon pays', change: 'Changer',
    world: 'Monde', language: 'Langue', auto: 'Automatique', about: 'À propos', website: 'Ouvrir le site',
    privacy: 'Confidentialité', contact: 'Nous contacter', openFailed: 'Impossible d’ouvrir ce lien.',
    aboutText: 'NouvellesDuPays rassemble les titres des médias du monde entier. Chaque article s’ouvre sur le site du média qui l’a publié.',
    publisher: 'NouvellesDuPays est édité par LIVBIKO LIMITED.',
    dataText: 'Votre pays, votre langue et vos articles enregistrés restent sur ce téléphone.',
    back: 'Retour', globeIntro: 'Touchez un pays pour voir ses actualités',
    videosIntro: 'Les dernières vidéos des médias', savedIntro: 'Vos articles enregistrés',
    globe: 'Globe terrestre. Tous les pays sont aussi dans la liste ci-dessous.',
    featured: 'À la une', breaking: 'Dernière minute', breakingIntro: 'Publié il y a moins d’une heure.',
    breakingEmpty: 'Rien de nouveau depuis une heure.',
    latest: 'Dernières', live: 'En direct', nationalTv: 'TV nationale', voices: 'Voix', africaVoices: 'Voix d’Afrique',
    liveIntro: 'Chaînes d’information en continu. Le direct s’ouvre sur YouTube ou sur le site de la chaîne.',
    voicesIntro: 'Youtubeurs et chaînes qui parlent de l’actualité.',
    emptyChannels: 'Aucune chaîne répertoriée pour ce pays.', facebook: 'Pages Facebook', emptyFacebook: 'Aucune page Facebook répertoriée pour ce pays.',
    africaTitle: 'Explorer l’Afrique', africaHint: 'Actualités par région et classements', rankings: 'Classements', articlesToday: 'articles en 24\u00a0h',
    regionNews: 'La une de la région', bySubscribers: 'Abonnés', byViews: 'Vues',
    rankingsIntro: 'Les chaînes YouTube des médias africains, d’après les chiffres publics de YouTube.', emptyRankings: 'Aucun classement pour le moment.',
  },
  en: {
    news: 'News', countries: 'Countries', videos: 'Videos', saved: 'Saved', settings: 'Settings',
    stories: 'Compare', media: 'Media', byOutlet: 'Latest from each outlet', allNews: 'All news', all: 'All',
    storiesIntro: 'The same story, told by different outlets.',
    storiesEmpty: 'No story covered from several editorial perspectives in the last 48 hours.',
    empty: 'No articles yet.', emptyCategory: 'No articles in this section.',
    emptyMedia: 'No media listed yet.', emptyVideos: 'No recent videos.',
    emptySaved: 'No saved articles', emptySavedHint: 'Tap an article’s bookmark to find it here.',
    searchCountry: 'Search for a country', noCountry: 'No country found.',
    offline: 'Couldn’t load. Check your connection.', stale: 'Offline: showing the last saved news.',
    retry: 'Try again', save: 'Save', unsave: 'Remove from saved', share: 'Share',
    myCountry: 'My country', setMyCountry: 'Make this my country', isMyCountry: 'This is my country', change: 'Change',
    world: 'World', language: 'Language', auto: 'Automatic', about: 'About', website: 'Open the website',
    privacy: 'Privacy', contact: 'Contact us', openFailed: 'Couldn’t open this link.',
    aboutText: 'NouvellesDuPays gathers headlines from media around the world. Each article opens on the website of the outlet that published it.',
    publisher: 'NouvellesDuPays is published by LIVBIKO LIMITED.',
    dataText: 'Your country, language and saved articles stay on this phone.',
    back: 'Back', globeIntro: 'Tap a country to see its news',
    videosIntro: 'The latest videos from the media', savedIntro: 'Your saved articles',
    globe: 'Globe. Every country is also in the list below.',
    featured: 'Top stories', breaking: 'Breaking', breakingIntro: 'Published less than an hour ago.',
    breakingEmpty: 'Nothing new in the last hour.',
    latest: 'Latest', live: 'Live now', nationalTv: 'National TV', voices: 'Voices', africaVoices: 'Africa Voices',
    liveIntro: 'Round-the-clock news channels. The live stream opens on YouTube or on the channel’s own site.',
    voicesIntro: 'YouTubers and channels that talk about the news.',
    emptyChannels: 'No channel listed for this country.', facebook: 'Facebook pages', emptyFacebook: 'No Facebook page listed for this country.',
    africaTitle: 'Explore Africa', africaHint: 'News by region, and rankings', rankings: 'Rankings', articlesToday: 'articles in 24\u00a0h',
    regionNews: 'Top stories in the region', bySubscribers: 'Subscribers', byViews: 'Views',
    rankingsIntro: 'YouTube channels of African media, from YouTube’s public figures.', emptyRankings: 'No rankings yet.',
  },
} satisfies Record<Lang, Record<string, string>>;

export type Key = keyof (typeof strings)['fr'];
export const translate = (lang: Lang, key: Key) => strings[lang][key];

export const CATEGORIES = ['politics', 'business', 'sports', 'entertainment', 'health', 'technology'] as const;
const categories: Record<Lang, Record<string, string>> = {
  fr: { politics: 'Politique', business: 'Économie', sports: 'Sport', entertainment: 'Culture', health: 'Santé', technology: 'Technologie' },
  en: { politics: 'Politics', business: 'Business', sports: 'Sport', entertainment: 'Culture', health: 'Health', technology: 'Technology' },
};
/** null for "other": the site never shows it as a section. */
export const categoryName = (lang: Lang, key: string): string | null => categories[lang][key] ?? null;

const continents: Record<Lang, Record<Continent, string>> = {
  fr: { africa: 'Afrique', europe: 'Europe', americas: 'Amériques', middleEast: 'Moyen-Orient', asia: 'Asie', oceania: 'Océanie' },
  en: { africa: 'Africa', europe: 'Europe', americas: 'Americas', middleEast: 'Middle East', asia: 'Asia', oceania: 'Oceania' },
};
export const continentName = (lang: Lang, key: Continent) => continents[lang][key];

// The regions of /api/africa, by the names it gives them.
const regions: Record<string, string> = {
  'West Africa': 'Afrique de l’Ouest', 'East Africa': 'Afrique de l’Est', 'Central Africa': 'Afrique centrale',
  'North Africa': 'Afrique du Nord', 'Southern Africa': 'Afrique australe',
};
export const regionName = (lang: Lang, region: string) => (lang === 'fr' ? regions[region] ?? region : region);

/** 3500000 is "3,5 M" in French and "3.5M" in English. */
export function shortNumber(lang: Lang, value: number): string {
  for (const [size, fr, en] of [[1e9, ' Md', 'B'], [1e6, ' M', 'M'], [1e3, ' k', 'K']] as const) {
    if (value >= size) {
      const n = value / size;
      const digits = String(n >= 100 ? Math.floor(n) : Math.floor(n * 10) / 10);
      return lang === 'fr' ? digits.replace('.', ',') + fr : digits + en;
    }
  }
  return String(value);
}

// Same public wording as the website's Titrologie.tsx.
const tags: Record<Lang, Record<string, string>> = {
  fr: {
    public_state: 'Média public', government_aligned: 'Proche du gouvernement', party_aligned: 'Proche d’un parti',
    opposition_aligned: 'Proche de l’opposition', independent: 'Indépendant', commercial_generalist: 'Commercial / généraliste',
    editorially_mixed: 'Éditorialement mixte', specialist: 'Spécialisé',
  },
  en: {
    public_state: 'Public media', government_aligned: 'Close to the government', party_aligned: 'Close to a party',
    opposition_aligned: 'Close to the opposition', independent: 'Independent', commercial_generalist: 'Commercial / general',
    editorially_mixed: 'Editorially mixed', specialist: 'Specialist',
  },
};
export const tagName = (lang: Lang, tag: string | null): string | null => (tag ? tags[lang][tag] ?? null : null);

export function countryName(lang: Lang, iso: string, name?: string | null): string {
  return (names as Record<string, Record<Lang, string>>)[iso]?.[lang] ?? name ?? iso;
}

export function timeAgo(lang: Lang, iso: string | null | undefined): string | null {
  const a = age(iso);
  if (!a) return null;
  const isFr = lang === 'fr';
  switch (a.unit) {
    case 'now': return isFr ? 'à l’instant' : 'just now';
    case 'min': return isFr ? `il y a ${a.value} min` : `${a.value} min ago`;
    case 'hour': return isFr ? `il y a ${a.value} h` : `${a.value} h ago`;
    case 'day': return isFr ? `il y a ${a.value} j` : `${a.value} d ago`;
    case 'date': return new Date(a.value).toLocaleDateString(isFr ? 'fr-FR' : 'en-GB', { day: 'numeric', month: 'short', year: 'numeric' });
  }
}
