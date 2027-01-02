// Titrologie: groups today's coverage of the SAME story across publishers
// with different editorial classifications, so a reader sees the spread
// instead of one framing. No ML/NER available here -- clustering is plain
// word-overlap, tuned against real live headlines (see below) rather than
// a made-up threshold.
//
// Two headlines are "the same story" only if they share enough SIGNIFICANT
// words -- a shared theme/date fragment (many different "Rentrée scolaire
// 2026-2027" stories about unrelated schools) must NOT cluster, while two
// headlines naming the same people/places (e.g. "Ouattara et Doumbouya...
// coopération" from two publishers) must. Tuning note from a real sample:
// the Ouattara/Doumbouya pair scored Jaccard ~0.55 on 6 shared tokens; a
// pair of unrelated "Rentrée scolaire 2026-2027" stories scored ~0.21 on 3
// shared tokens (year + theme words only) -- JACCARD_THRESHOLD sits between
// the two with MIN_SHARED_TOKENS as a second gate against short-headline
// false positives.
//
// 2027-01-02, retuned on 28,600 live headlines (193 countries, 48 h): a pair
// also matches at 0.30 when it shares 3 words (about 13 of 16 sampled pairs
// were the same story; at 0.25 about 12 of 16, with more loose matches, so the
// line stays at 0.30).
const JACCARD_THRESHOLD = 0.35;
const MIN_SHARED_TOKENS = 2;
const LOOSE_JACCARD_THRESHOLD = 0.30;
const LOOSE_MIN_SHARED_TOKENS = 3;
// Scripts written without spaces are compared by character pairs, and one
// shared word already gives several pairs, so they need more in common.
const MIN_SHARED_PAIRS = 4;

// Accents (U+0300-U+036F) and Arabic vowel signs / tatweel (U+064B-U+065F,
// U+0640) are dropped, so the same word matches with or without them. Written
// as \u escapes, never as literal marks, so re-saving this file in another
// encoding can't silently break it.
const ACCENTS = /[\u0300-\u036f]/g;
const ARABIC_MARKS = /[\u064b-\u065f\u0640]/g;

// NFC at the end puts Korean syllables back together after NFD split them.
function foldWord(text) {
  return text.normalize('NFD').replace(ACCENTS, '').normalize('NFC').toLowerCase().replace(ARABIC_MARKS, '');
}

const STOPWORDS = new Set([
  'le', 'la', 'les', 'de', 'des', 'du', 'un', 'une', 'et', 'en', 'dans', 'pour', 'sur', 'avec',
  'plus', 'sa', 'son', 'ses', 'leur', 'leurs', 'qui', 'que', 'ce', 'cette', 'ces', 'au', 'aux',
  'a', 'il', 'elle', 'ils', 'elles', 'ne', 'pas', 'est', 'sont', 'ont', 'va', 'vont', 'comme',
  'apres', 'avant', 'entre', 'ainsi', 'mais', 'ou', 'donc', 'or', 'ni', 'car', 'se', 'ses', 'par',
  'to', 'the', 'of', 'in', 'and', 'a', 'for', 'on', 'with',
  'from', 'after', 'over', 'its', 'his', 'her', 'has', 'have', 'are', 'was', 'were', 'will', 'not',
  'says', 'say', 'amid', 'into', 'about', 'that', 'this', 'their', 'who', 'how', 'why', 'what', 'than',
  'las', 'los', 'del', 'una', 'con', 'por', 'para', 'como', 'mas', 'sus', 'esta', 'tras', 'ante', 'desde', 'hasta', 'sobre',
  'nao', 'com', 'dos', 'das', 'uma', 'mais', 'pelo', 'pela',
  'der', 'die', 'und', 'mit', 'von', 'den', 'dem', 'fur', 'auf', 'ist', 'ein', 'eine', 'het', 'van', 'een', 'voor', 'met',
  'из', 'для', 'что', 'как', 'это', 'при', 'или', 'его', 'она', 'они', 'был', 'после',
  'على', 'إلى', 'عن', 'بعد', 'هذا', 'هذه', 'التي', 'الذي', 'بين', 'خلال', 'قبل',
].map(foldWord));

// Priority order when a publisher carries multiple classification tags --
// the most politically distinctive tag wins for grouping purposes, so a
// publisher tagged both party_aligned and commercial_generalist shows under
// its party column, not lumped in with plain generalists.
const TAG_PRIORITY = [
  'party_aligned', 'opposition_aligned', 'government_aligned', 'public_state',
  'independent', 'editorially_mixed', 'specialist', 'commercial_generalist', 'unknown',
];

function primaryTag(tags) {
  for (const t of TAG_PRIORITY) {
    if (tags.includes(t)) return t;
  }
  return tags[0] || null;
}

const NO_SPACE_SCRIPT = new RegExp(
  '[' + ['Han', 'Hiragana', 'Katakana', 'Thai', 'Lao', 'Khmer', 'Myanmar'].map((x) => `\\p{Script=${x}}`).join('') + ']', 'u'
);
const HANGUL = /\p{Script=Hangul}/u;
const YEAR = /^(19|20)\d\d$/;

// Letters of every alphabet are kept. (Until 2027-01-02 only a-z0-9 was, so
// an Arabic, Cyrillic, Greek, Japanese... headline had no words at all and
// could never match anything.)
function significantTokens(headline) {
  const words = foldWord(headline || '').replace(/[^\p{L}\p{N}\p{M}\s]/gu, ' ').split(/\s+/).filter(Boolean);
  const tokens = new Set();
  for (const w of words) {
    if (YEAR.test(w) || STOPWORDS.has(w)) continue; // a shared year says nothing about the story
    if (NO_SPACE_SCRIPT.test(w)) {
      const chars = [...w];
      for (let i = 0; i + 1 < chars.length; i++) tokens.add(chars[i] + chars[i + 1]);
    } else if (w.length >= (HANGUL.test(w) ? 2 : 3)) {
      tokens.add(w);
    }
  }
  return tokens;
}

function jaccard(a, b) {
  let shared = 0;
  for (const t of a) if (b.has(t)) shared++;
  const union = a.size + b.size - shared;
  return { score: union === 0 ? 0 : shared / union, shared };
}

function sameStory(a, b, pairsOnly) {
  const { score, shared } = jaccard(a, b);
  if (pairsOnly) return score >= LOOSE_JACCARD_THRESHOLD && shared >= MIN_SHARED_PAIRS;
  return (score >= JACCARD_THRESHOLD && shared >= MIN_SHARED_TOKENS)
    || (score >= LOOSE_JACCARD_THRESHOLD && shared >= LOOSE_MIN_SHARED_TOKENS);
}

// Union-find over article indices, pure -- takes pre-fetched articles
// (each needs headline, publisher_id, classification_tags), returns groups
// of indices whose headlines are judged the same story.
function clusterArticles(articles) {
  const tokens = articles.map((a) => significantTokens(a.headline));
  const noSpaces = articles.map((a) => NO_SPACE_SCRIPT.test(a.headline || ''));
  const parent = articles.map((_, i) => i);
  function find(i) {
    while (parent[i] !== i) { parent[i] = parent[parent[i]]; i = parent[i]; }
    return i;
  }
  function union(i, j) {
    const ri = find(i), rj = find(j);
    if (ri !== rj) parent[ri] = rj;
  }

  for (let i = 0; i < articles.length; i++) {
    for (let j = i + 1; j < articles.length; j++) {
      if (articles[i].publisher_id === articles[j].publisher_id) continue; // same story, same outlet isn't cross-perspective
      if (sameStory(tokens[i], tokens[j], noSpaces[i] || noSpaces[j])) union(i, j);
    }
  }

  const groups = new Map();
  articles.forEach((_, i) => {
    const root = find(i);
    if (!groups.has(root)) groups.set(root, []);
    groups.get(root).push(i);
  });

  return [...groups.values()]
    .map((indices) => indices.map((i) => articles[i]))
    .filter((group) => {
      const distinctPublishers = new Set(group.map((a) => a.publisher_id));
      const distinctTags = new Set(group.map((a) => primaryTag(a.classification_tags)));
      return distinctPublishers.size >= 2 && distinctTags.size >= 2;
    });
}

module.exports = { clusterArticles, primaryTag, significantTokens, jaccard };
