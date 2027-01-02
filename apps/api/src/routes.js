const { registerPublisherSubmissionRoute } = require('./publisherRegistration');
const { registerAdminRoutes } = require('./admin');
const { registerTrackingRoutes } = require('./tracking');
const { registerLeadRoutes } = require('./leads');
const { registerYoutubeRoutes } = require('./youtube');
const { registerAfricaRoutes } = require('./africa');
const { registerRankingsRoutes } = require('./rankings');
const { registerPublicCreatorRoutes } = require('./publicCreators');
const { registerYoutubeDirectoryRoutes } = require('./youtubeDirectory');
const { registerFacebookRoutes } = require('./facebook');
const { withLatestVideos } = require('./videoChannels');
const { cleanHeadline } = require('@nouvellesdupays/shared/src/text');
const { clusterArticles, primaryTag } = require('@nouvellesdupays/shared/src/titrologie');

// Articles ingested before the worker started cleaning headlines (entity-
// encoded or whitespace-padded titles) are cleaned on the way out, so no
// bulk rewrite of the articles table is needed.
const withCleanHeadline = (row) => ({ ...row, headline: cleanHeadline(row.headline) });

// GET /api/countries/:iso/articles: the columns of one list row (a = articles, p = publishers, ep = editorial_profiles).
const ARTICLE_LIST_COLUMNS = `a.id, a.headline, a.summary, a.image_url, a.original_url, a.author,
  a.category, a.published_at, p.id AS publisher_id, p.name AS publisher_name,
  p.homepage_url AS publisher_url, ep.classification_tags AS editorial_tags,
  ep.confidence AS editorial_confidence`;
// How many of a country's newest articles the one-per-publisher list looks at before falling back to a full scan.
const DISTINCT_PUBLISHER_WINDOW = 2000;

async function routes(fastify) {
  const pool = fastify.pg;
  registerPublisherSubmissionRoute(fastify);
  registerAdminRoutes(fastify);
  registerTrackingRoutes(fastify);
  registerLeadRoutes(fastify);
  registerYoutubeRoutes(fastify);
  registerAfricaRoutes(fastify);
  registerRankingsRoutes(fastify);
  registerPublicCreatorRoutes(fastify);
  registerYoutubeDirectoryRoutes(fastify);
  registerFacebookRoutes(fastify);

  fastify.get('/health', async () => {
    await pool.query('SELECT 1');
    return { status: 'ok', db: 'connected' };
  });

  fastify.get('/api/countries', async () => {
    const { rows } = await pool.query(
      `SELECT iso_code, name, region, capital, population, languages, timezone, flag_url, lat, lng
       FROM countries ORDER BY name`
    );
    return rows;
  });

  fastify.get('/api/countries/:iso', async (req, reply) => {
    const iso = req.params.iso.toUpperCase();
    const { rows } = await pool.query(
      `SELECT iso_code, name, region, capital, population, languages, timezone, flag_url, lat, lng
       FROM countries WHERE iso_code = $1`,
      [iso]
    );
    if (rows.length === 0) return reply.code(404).send({ error: 'country not found' });
    return rows[0];
  });

  // Source Card grid (Phase 4): the same publisher list the country panel
  // always fetched, now widened with the fields a card needs -- feed
  // link/type (LATERAL, since a publisher could technically have more than
  // one feed row but only one is ever wired up in practice), social links
  // (nullable, unpopulated for most publishers today -- the frontend just
  // omits a button when a field is null, never fabricates one), and the
  // same editorial_tags/confidence pair articles already carry.
  fastify.get('/api/countries/:iso/publishers', async (req, reply) => {
    const iso = req.params.iso.toUpperCase();
    const { rows } = await pool.query(
      `SELECT p.id, p.slug, p.name, p.homepage_url, p.logo_url, p.feed_status, p.language,
              p.source_type, p.youtube_url, p.facebook_url, p.instagram_url, p.tiktok_url,
              f.feed_url, f.feed_type,
              ep.classification_tags AS editorial_tags, ep.confidence AS editorial_confidence,
              aud.top_subscribers,
              sc.overall_score
       FROM publishers p
       JOIN countries c ON c.id = p.country_id
       LEFT JOIN LATERAL (
         SELECT feed_url, feed_type FROM feeds WHERE publisher_id = p.id ORDER BY id LIMIT 1
       ) f ON true
       LEFT JOIN editorial_profiles ep ON ep.publisher_id = p.id
       -- Latest subscriber count across all non-dead social accounts for this publisher.
       LEFT JOIN LATERAL (
         SELECT am.value::float8 AS top_subscribers
           FROM social_accounts sa
           JOIN LATERAL (
             SELECT value FROM audience_metrics
              WHERE social_account_id = sa.id AND metric = 'subscribers'
              ORDER BY measured_at DESC LIMIT 1
           ) am ON true
          WHERE sa.publisher_id = p.id AND sa.status <> 'dead'
          ORDER BY am.value DESC NULLS LAST LIMIT 1
       ) aud ON true
       -- Latest overall score from publisher-scores worker.
       LEFT JOIN LATERAL (
         SELECT total_score AS overall_score
           FROM source_scores
          WHERE publisher_id = p.id AND score_kind = 'overall'
          ORDER BY computed_at DESC LIMIT 1
       ) sc ON true
       -- Suspended publishers (deactivated by an admin) are not shown to readers.
       WHERE c.iso_code = $1 AND p.feed_status <> 'suspended'
       ORDER BY sc.overall_score DESC NULLS LAST, aud.top_subscribers DESC NULLS LAST, p.name`,
      [iso]
    );
    return rows;
  });

  // "À la une" featured strip: latest article from each of a country's
  // curated top outlets (publishers.is_top_outlet), ordered by the human-
  // assigned top_outlet_rank. A top outlet with no articles yet (feed still
  // pending, like a freshly-onboarded publisher) simply produces no row --
  // the frontend renders nothing for it rather than an empty card.
  fastify.get('/api/countries/:iso/featured', async (req, reply) => {
    const iso = req.params.iso.toUpperCase();
    const { rows } = await pool.query(
      `SELECT * FROM (
         SELECT DISTINCT ON (p.id)
                a.id, a.headline, a.summary, a.image_url, a.original_url, a.author,
                a.category, a.published_at, p.id AS publisher_id, p.name AS publisher_name,
                p.homepage_url AS publisher_url, p.top_outlet_rank,
                ep.classification_tags AS editorial_tags, ep.confidence AS editorial_confidence
         FROM publishers p
         JOIN countries c ON c.id = p.country_id
         JOIN articles a ON a.publisher_id = p.id
         LEFT JOIN editorial_profiles ep ON ep.publisher_id = p.id
         WHERE c.iso_code = $1 AND p.is_top_outlet
         ORDER BY p.id, a.published_at DESC NULLS LAST
       ) latest_per_top_outlet
       ORDER BY top_outlet_rank NULLS LAST, publisher_name`,
      [iso]
    );
    return rows.map(withCleanHeadline);
  });

  // Video rail (phase 1): Live Now / {Country} Voices / National TV. One
  // query per category rather than three round-trips from the frontend,
  // since all three tabs load together the moment the rail's first tab is
  // opened. Live Now additionally pulls in `always_show_in_world` rows
  // regardless of country -- the handful of major global broadcasters every
  // country's Live Now tab shows alongside its own entries -- with the
  // selected country's own rows sorted first. Live Now excludes any channel
  // already listed as the selected country's National TV entry -- the
  // original rollout frequently inserted the same broadcaster into both
  // categories for a given country, so without this the two sections would
  // show the identical channel twice.
  //
  // `local_voices` (was `africa_voices` until the Voices rollout went
  // worldwide -- see migration 009) holds each country's own vetted local
  // creators/outlets, displayed in the UI as "{Country} Voices".
  //
  // `africa_voices` (migration 014) holds genuinely pan-African channels,
  // stored once with no country. It is returned for every African country
  // (same "region contains Africa" rule as the web app) and is empty
  // elsewhere; the UI shows it as its own "Africa Voices" tab next to
  // "{Country} Voices" rather than mixing the two lists.
  fastify.get('/api/countries/:iso/video-channels', async (req, reply) => {
    const iso = req.params.iso.toUpperCase();
    const countryRes = await pool.query('SELECT id, region FROM countries WHERE iso_code = $1', [iso]);
    if (countryRes.rows.length === 0) return reply.code(404).send({ error: 'country not found' });
    const countryId = countryRes.rows[0].id;
    const isAfrica = /Africa/.test(countryRes.rows[0].region || '');

    const [liveNow, localVoices, nationalTv, africaVoices] = await Promise.all([
      pool.query(
        `SELECT vc.id, vc.name, vc.description, vc.topic, vc.platform, vc.youtube_channel_id,
                vc.channel_url, vc.page_url, vc.logo_url, c.iso_code AS country_iso, c.name AS country_name,
                (vc.country_id = $1) AS is_selected_country
         FROM video_channels vc
         JOIN countries c ON c.id = vc.country_id
         WHERE vc.category = 'live_now' AND (vc.country_id = $1 OR vc.always_show_in_world)
           AND NOT EXISTS (
             SELECT 1 FROM video_channels nt
             WHERE nt.category = 'national_tv' AND nt.country_id = $1
               AND (
                 (vc.youtube_channel_id IS NOT NULL AND nt.youtube_channel_id = vc.youtube_channel_id)
                 OR (vc.youtube_channel_id IS NULL AND nt.name = vc.name)
               )
           )
         ORDER BY is_selected_country DESC, vc.rank NULLS LAST, vc.name`,
        [countryId]
      ),
      pool.query(
        `SELECT vc.id, vc.name, vc.description, vc.topic, vc.platform, vc.youtube_channel_id,
                vc.channel_url, vc.page_url, vc.logo_url
         FROM video_channels vc
         WHERE vc.category = 'local_voices' AND vc.country_id = $1
         ORDER BY vc.rank NULLS LAST, vc.name`,
        [countryId]
      ),
      pool.query(
        `SELECT vc.id, vc.name, vc.description, vc.topic, vc.platform, vc.youtube_channel_id,
                vc.channel_url, vc.page_url, vc.logo_url
         FROM video_channels vc
         WHERE vc.category = 'national_tv' AND vc.country_id = $1
         ORDER BY vc.rank NULLS LAST, vc.name`,
        [countryId]
      ),
      isAfrica
        ? pool.query(
          `SELECT vc.id, vc.name, vc.description, vc.topic, vc.platform, vc.youtube_channel_id,
                  vc.channel_url, vc.page_url, vc.logo_url
           FROM video_channels vc
           WHERE vc.category = 'africa_voices'
           ORDER BY vc.rank NULLS LAST, vc.name`
        )
        : { rows: [] },
    ]);

    const [liveNowRows, localVoicesRows, nationalTvRows, africaVoicesRows] = await Promise.all([
      withLatestVideos(liveNow.rows),
      withLatestVideos(localVoices.rows),
      withLatestVideos(nationalTv.rows),
      withLatestVideos(africaVoices.rows),
    ]);

    return { live_now: liveNowRows, local_voices: localVoicesRows, national_tv: nationalTvRows, africa_voices: africaVoicesRows };
  });

  fastify.get('/api/countries/:iso/articles', async (req, reply) => {
    const iso = req.params.iso.toUpperCase();
    const limit = Math.min(parseInt(req.query.limit, 10) || 30, 100);
    const offset = parseInt(req.query.offset, 10) || 0;
    const category = req.query.category || null;
    // Opt-in, not the endpoint's default -- this only changes behavior for
    // callers that ask for it (the "Dernières actualités" panel), so
    // anything else hitting this public endpoint keeps getting the raw,
    // undeduplicated feed unless it explicitly asks otherwise.
    const distinctPublisher = req.query.distinct_publisher === '1' || req.query.distinct_publisher === 'true';

    // editorial_tags/editorial_confidence ride along on every article row so
    // the publisher-name badge in CountryPanel needs zero extra requests --
    // only clicking through to the full Editorial Lens panel calls
    // GET /api/publishers/:id/editorial-profile below. A publisher with no
    // profile (the common case today) gets NULL on both, which the frontend
    // renders as no badge at all -- never a guess.
    //
    // 2026-12-02 (speed): the country id is resolved first (a scalar subquery, known before the scan) and the category
    // is only in the WHERE when asked for, so Postgres walks idx_articles_country_published_inc /
    // idx_articles_country_category_published_inc (migrations 024/025, same order as the ORDER BY) and stops at the
    // LIMIT. The old join on countries.iso_code read every article of the country and sorted them (France 15 s,
    // Nigeria 23 s on the OKE volume). Same rows, same order.
    const params = [iso];
    let where = 'a.country_id = (SELECT id FROM countries WHERE iso_code = $1)';
    if (category) {
      params.push(category);
      where += ` AND a.category = $${params.length}`;
    }
    params.push(limit, offset);
    const pLimit = `$${params.length - 1}`;
    const pOffset = `$${params.length}`;

    if (!distinctPublisher) {
      const { rows } = await pool.query(
        `SELECT ${ARTICLE_LIST_COLUMNS}
         FROM articles a
         JOIN publishers p ON p.id = a.publisher_id
         LEFT JOIN editorial_profiles ep ON ep.publisher_id = p.id
         WHERE ${where}
         ORDER BY a.published_at DESC NULLS LAST
         LIMIT ${pLimit} OFFSET ${pOffset}`,
        params
      );
      return rows.map(withCleanHeadline);
    }

    // One article per publisher, whole country (no category): walk the country's publishers through
    // idx_articles_country_publisher_published (migration 026) one index probe at a time (a "loose index scan" - most
    // countries have under 25 publishers), take each one's newest article with one more probe, and fetch only the
    // page's rows. Exact, and independent of how many publishers are active: the window below fell back to the full
    // scan for every country with fewer than limit + offset publishers in its newest articles (France: 7 publishers).
    if (!category) {
      const { rows } = await pool.query(
        `WITH RECURSIVE pubs AS (
           (SELECT a.publisher_id FROM articles a
            WHERE a.country_id = (SELECT id FROM countries WHERE iso_code = $1)
            ORDER BY a.publisher_id LIMIT 1)
           UNION ALL
           SELECT (SELECT a.publisher_id FROM articles a
                   WHERE a.country_id = (SELECT id FROM countries WHERE iso_code = $1) AND a.publisher_id > pubs.publisher_id
                   ORDER BY a.publisher_id LIMIT 1)
           FROM pubs WHERE pubs.publisher_id IS NOT NULL
         ), picks AS (
           SELECT n.id, n.published_at FROM pubs
           CROSS JOIN LATERAL (
             SELECT a.id, a.published_at FROM articles a
             WHERE a.country_id = (SELECT id FROM countries WHERE iso_code = $1) AND a.publisher_id = pubs.publisher_id
             ORDER BY a.published_at DESC NULLS LAST LIMIT 1
           ) n
           WHERE pubs.publisher_id IS NOT NULL
         ), page AS (
           SELECT id FROM picks ORDER BY published_at DESC NULLS LAST LIMIT ${pLimit} OFFSET ${pOffset}
         )
         SELECT ${ARTICLE_LIST_COLUMNS}
         FROM page
         JOIN articles a ON a.id = page.id
         JOIN publishers p ON p.id = a.publisher_id
         LEFT JOIN editorial_profiles ep ON ep.publisher_id = p.id
         ORDER BY a.published_at DESC NULLS LAST`,
        params
      );
      return rows.map(withCleanHeadline);
    }

    // One article per publisher within a category. Every publisher in the country's newest
    // DISTINCT_PUBLISHER_WINDOW articles has its own newest article among them, and any publisher outside the window
    // is older than all of them - so when the window yields enough publishers for limit + offset the answer is exact.
    // Only when it doesn't (a full window held fewer publishers than asked) does the old full-country query run.
    // The window reads only (id, publisher_id, published_at), which the 024/025 indexes carry (INCLUDE), so it is an
    // index-only scan; just the page's own rows are fetched from the table. (Reading 2000 full rows took 57 s cold.)
    const { rows } = await pool.query(
      `WITH recent AS (
         SELECT a.id, a.publisher_id, a.published_at FROM articles a
         WHERE ${where}
         ORDER BY a.published_at DESC NULLS LAST
         LIMIT ${DISTINCT_PUBLISHER_WINDOW}
       ), picks AS (
         SELECT DISTINCT ON (publisher_id) id, published_at FROM recent
         ORDER BY publisher_id, published_at DESC NULLS LAST
       ), page AS (
         SELECT id FROM picks ORDER BY published_at DESC NULLS LAST LIMIT ${pLimit} OFFSET ${pOffset}
       )
       SELECT ${ARTICLE_LIST_COLUMNS}, (SELECT count(*) FROM recent)::int AS window_rows
       FROM page
       JOIN articles a ON a.id = page.id
       JOIN publishers p ON p.id = a.publisher_id
       LEFT JOIN editorial_profiles ep ON ep.publisher_id = p.id
       ORDER BY a.published_at DESC NULLS LAST`,
      params
    );
    const windowFull = rows.length > 0 ? rows[0].window_rows >= DISTINCT_PUBLISHER_WINDOW : false;
    if (rows.length < limit && (windowFull || (rows.length === 0 && offset > 0))) {
      const { rows: all } = await pool.query(
        `SELECT * FROM (
           SELECT DISTINCT ON (a.publisher_id) ${ARTICLE_LIST_COLUMNS}
           FROM articles a
           JOIN publishers p ON p.id = a.publisher_id
           LEFT JOIN editorial_profiles ep ON ep.publisher_id = p.id
           WHERE ${where}
           ORDER BY a.publisher_id, a.published_at DESC NULLS LAST
         ) one_per_publisher
         ORDER BY published_at DESC NULLS LAST
         LIMIT ${pLimit} OFFSET ${pOffset}`,
        params
      );
      return all.map(withCleanHeadline);
    }
    return rows.map(({ window_rows, ...r }) => withCleanHeadline(r));
  });

  // Titrologie (Phase 5): groups the last 48h of coverage into stories, then
  // keeps only the stories where ≥2 outlets carrying ≥2 different editorial
  // classifications actually covered the same thing -- see
  // packages/shared/src/titrologie.js for the clustering logic and its
  // tuning notes. Only articles from publishers with an authored,
  // non-'unknown' profile participate, matching the badge's own visibility
  // rule -- an unassessed outlet can't be placed in any perspective column.
  // The 500 articles are dealt out one per outlet at a time: taking simply the
  // newest ones let a single busy outlet fill them all (G1 had 281 of 300 in
  // Brazil) and hid the others.
  fastify.get('/api/countries/:iso/titrologie', async (req, reply) => {
    const iso = req.params.iso.toUpperCase();
    const { rows } = await pool.query(
      `SELECT id, headline, original_url, published_at, publisher_id, publisher_name, classification_tags
       FROM (
         SELECT a.id, a.headline, a.original_url, a.published_at,
                p.id AS publisher_id, p.name AS publisher_name,
                ep.classification_tags,
                row_number() OVER (PARTITION BY p.id ORDER BY a.published_at DESC, a.id DESC) AS nth
         FROM articles a
         JOIN publishers p ON p.id = a.publisher_id
         JOIN countries c ON c.id = a.country_id
         JOIN editorial_profiles ep ON ep.publisher_id = p.id
         WHERE c.iso_code = $1
           AND a.published_at > now() - interval '48 hours'
           AND ep.confidence <> 'unknown'
           AND array_length(ep.classification_tags, 1) > 0
         ORDER BY nth, a.published_at DESC
         LIMIT 500
       ) fair
       ORDER BY published_at DESC`,
      [iso]
    );

    const clusters = clusterArticles(rows.map(withCleanHeadline))
      .sort((a, b) => new Date(b[0].published_at) - new Date(a[0].published_at))
      .slice(0, 6)
      .map((group) => ({
        headline: group[0].headline,
        articles: group
          .map((a) => ({
            headline: a.headline,
            original_url: a.original_url,
            published_at: a.published_at,
            publisher_name: a.publisher_name,
            tag: primaryTag(a.classification_tags),
          }))
          .sort((a, b) => new Date(b.published_at) - new Date(a.published_at)),
      }));

    return clusters;
  });

  // Read-only, public: the Editorial Lens panel's full detail view. Only
  // returns a row once a human has authored one via /admin/editorial --
  // 404 (not an empty object) when unassessed, so the frontend's "no badge
  // without a profile" rule has an unambiguous signal to key off.
  fastify.get('/api/publishers/:id/editorial-profile', async (req, reply) => {
    const { rows } = await pool.query(
      `SELECT p.id AS publisher_id, p.name AS publisher_name, c.name AS country_name,
              ep.ownership_type, ep.owner, ep.classification_tags, ep.political_party_association,
              ep.historical_context, ep.current_context, ep.confidence, ep.evidence_summary,
              ep.evidence_sources, ep.classification_date, ep.last_reviewed, ep.evidence_date
       FROM publishers p
       JOIN countries c ON c.id = p.country_id
       JOIN editorial_profiles ep ON ep.publisher_id = p.id
       WHERE p.id = $1`,
      [req.params.id]
    );
    if (rows.length === 0) return reply.code(404).send({ error: 'No editorial profile for this publisher' });
    return rows[0];
  });

  // Source profile pages (/source/<slug>, migration 016): one media organisation with its website
  // feeds, official social accounts, latest publicly measured audience figures, editorial profile and
  // recent articles. Suspended publishers are not shown (same rule as the country publisher list);
  // unavailable ones are, with their status, so a dead outlet's history stays reachable.
  fastify.get('/api/sources/:slug', async (req, reply) => {
    const slug = String(req.params.slug || '').toLowerCase();
    if (!/^[a-z0-9][a-z0-9-]{0,89}$/.test(slug)) return reply.code(404).send({ error: 'Unknown source' });
    const { rows } = await pool.query(
      `SELECT p.id, p.slug, p.name, p.homepage_url, p.logo_url, p.feed_status, p.language, p.source_type,
              p.creator_kind, p.description, p.city, p.created_at,
              c.name AS country_name, c.iso_code AS country_iso, c.region AS country_region,
              ep.classification_tags AS editorial_tags, ep.confidence AS editorial_confidence,
              ep.ownership_type, ep.owner, ep.review_required AS editorial_review_required
       FROM publishers p
       JOIN countries c ON c.id = p.country_id
       LEFT JOIN editorial_profiles ep ON ep.publisher_id = p.id
       WHERE p.slug = $1 AND p.feed_status <> 'suspended'`,
      [slug]
    );
    if (rows.length === 0) return reply.code(404).send({ error: 'Unknown source' });
    const source = rows[0];
    const [feeds, socials, articles, scoresRes, rankRes] = await Promise.all([
      pool.query(
        `SELECT feed_type, feed_url, enabled, last_success_at, consecutive_failures
         FROM feeds WHERE publisher_id = $1 ORDER BY enabled DESC, id`,
        [source.id]
      ),
      pool.query(
        `SELECT s.platform, s.url, s.handle, s.verification, s.status,
                (SELECT json_agg(json_build_object('metric', m.metric, 'value', m.value, 'source', m.source, 'measured_at', m.measured_at))
                   FROM (SELECT DISTINCT ON (metric) metric, value, source, measured_at
                           FROM audience_metrics WHERE social_account_id = s.id
                          ORDER BY metric, measured_at DESC) m) AS audience
         FROM social_accounts s
         WHERE s.publisher_id = $1 AND s.verification <> 'rejected'
         ORDER BY array_position(ARRAY['youtube','facebook','tiktok','x','instagram'], s.platform), s.id`,
        [source.id]
      ),
      pool.query(
        `SELECT a.id, a.headline, a.original_url, a.published_at, a.category
         FROM articles a
         WHERE a.publisher_id = $1 AND a.published_at IS NOT NULL AND a.published_at < now() + interval '1 day'
         ORDER BY a.published_at DESC
         LIMIT 20`,
        [source.id]
      ),
      pool.query(
        `SELECT DISTINCT ON (score_kind) score_kind AS kind, total_score, score_band, score_breakdown
           FROM source_scores
          WHERE publisher_id = $1
          ORDER BY score_kind, computed_at DESC`,
        [source.id]
      ),
      pool.query(
        `SELECT
           (SELECT COUNT(*)::int + 1
            FROM publishers p2
            INNER JOIN LATERAL (
              SELECT total_score FROM source_scores
               WHERE publisher_id = p2.id AND score_kind = 'overall'
               ORDER BY computed_at DESC LIMIT 1
            ) sc2 ON true
            WHERE p2.country_id = p.country_id
              AND p2.feed_status = 'active'
              AND p2.slug IS NOT NULL
              AND sc2.total_score > sc1.total_score
           ) AS rank_in_country,
           (SELECT COUNT(*)::int
            FROM publishers p3
            INNER JOIN LATERAL (
              SELECT 1 FROM source_scores WHERE publisher_id = p3.id AND score_kind = 'overall' LIMIT 1
            ) _ ON true
            WHERE p3.country_id = p.country_id
              AND p3.feed_status = 'active'
              AND p3.slug IS NOT NULL
           ) AS total_in_country
         FROM publishers p
         INNER JOIN LATERAL (
           SELECT total_score FROM source_scores
            WHERE publisher_id = p.id AND score_kind = 'overall'
            ORDER BY computed_at DESC LIMIT 1
         ) sc1 ON true
         WHERE p.id = $1`,
        [source.id]
      ),
    ]);
    return {
      ...source,
      feeds: feeds.rows,
      social_accounts: socials.rows.map((s) => ({ ...s, audience: s.audience || [] })),
      articles: articles.rows.map(withCleanHeadline),
      scores: scoresRes.rows,
      rank_in_country: rankRes.rows[0]?.rank_in_country ?? null,
      total_in_country: rankRes.rows[0]?.total_in_country ?? null,
    };
  });

  // Slugs for the sitemap and internal links: active (or pending) publishers only.
  fastify.get('/api/sources', async () => {
    const { rows } = await pool.query(
      `SELECT p.slug, p.name, c.iso_code AS country_iso,
              (SELECT max(a.published_at) FROM articles a
                WHERE a.publisher_id = p.id AND a.published_at < now() + interval '1 day') AS latest_at
       FROM publishers p JOIN countries c ON c.id = p.country_id
       WHERE p.slug IS NOT NULL AND p.feed_status IN ('active', 'pending')
       ORDER BY p.slug`
    );
    return rows;
  });


  // Global publisher search / directory — all active publishers with slugs,
  // optionally filtered by name (?q=) and paginated (?limit=, default 100, max 200).
  // Used by /publishers. No country constraint so callers get a cross-continent view.
  fastify.get('/api/publishers', async (req) => {
    const q     = String(req.query.q     || '').trim().slice(0, 100);
    const limit = Math.min(parseInt(String(req.query.limit || '100'), 10) || 100, 200);
    const { rows } = await pool.query(
      `SELECT p.id, p.slug, p.name, p.homepage_url, p.logo_url,
              c.iso_code AS country_iso, c.name AS country_name,
              c.flag_url AS country_flag_url, c.region AS country_region,
              sc.overall_score, sc.score_band,
              aud.top_subscribers
         FROM publishers p
         JOIN countries c ON c.id = p.country_id
         LEFT JOIN LATERAL (
           SELECT total_score AS overall_score, score_band
             FROM source_scores
            WHERE publisher_id = p.id AND score_kind = 'overall'
            ORDER BY computed_at DESC LIMIT 1
         ) sc ON true
         LEFT JOIN LATERAL (
           SELECT am.value::float8 AS top_subscribers
             FROM social_accounts sa
             JOIN LATERAL (
               SELECT value FROM audience_metrics
                WHERE social_account_id = sa.id AND metric = 'subscribers'
                ORDER BY measured_at DESC LIMIT 1
             ) am ON true
            WHERE sa.publisher_id = p.id AND sa.status <> 'dead'
            ORDER BY am.value DESC NULLS LAST LIMIT 1
         ) aud ON true
        WHERE p.feed_status = 'active'
          AND p.slug IS NOT NULL
          AND ($1 = '' OR p.name ILIKE '%' || $1 || '%')
        ORDER BY sc.overall_score DESC NULLS LAST, aud.top_subscribers DESC NULLS LAST, p.name
        LIMIT $2`,
      [q, limit]
    );
    return rows;
  });

  fastify.get('/api/articles/:id', async (req, reply) => {
    const { rows } = await pool.query(
      `SELECT a.*, p.name AS publisher_name, p.homepage_url AS publisher_url
       FROM articles a
       JOIN publishers p ON p.id = a.publisher_id
       WHERE a.id = $1`,
      [req.params.id]
    );
    if (rows.length === 0) return reply.code(404).send({ error: 'article not found' });
    return withCleanHeadline(rows[0]);
  });

  // Public channel directory for the /youtube discovery hub.
  // Returns africa_voices (pan-African) channels first, then local_voices from
  // African countries, ordered by subscriber count where known.
  fastify.get('/api/youtube/channels', async (req) => {
    const limit = Math.min(parseInt(req.query.limit, 10) || 48, 100);
    const { rows } = await pool.query(
      `SELECT vc.id, vc.name, vc.description, vc.topic, vc.platform, vc.youtube_channel_id,
              vc.channel_url, vc.page_url, vc.logo_url, vc.category,
              c.iso_code AS country_iso, c.name AS country_name, c.flag_url AS country_flag_url,
              am.value::float8 AS subscriber_count
       FROM video_channels vc
       LEFT JOIN countries c ON c.id = vc.country_id
       LEFT JOIN LATERAL (
         SELECT am2.value
           FROM social_accounts sa
           JOIN audience_metrics am2 ON am2.social_account_id = sa.id
          WHERE sa.platform = 'youtube'
            AND sa.platform_account_id = vc.youtube_channel_id
            AND am2.metric = 'subscribers'
          ORDER BY am2.measured_at DESC
          LIMIT 1
       ) am ON true
       WHERE vc.platform = 'youtube'
         AND vc.category IN ('africa_voices', 'local_voices')
         AND (c.id IS NULL OR c.region LIKE '%Africa%')
       ORDER BY
         CASE vc.category WHEN 'africa_voices' THEN 0 ELSE 1 END,
         am.value DESC NULLS LAST,
         vc.rank NULLS LAST,
         vc.name
       LIMIT $1`,
      [limit]
    );
    const withVideos = await withLatestVideos(rows);
    return withVideos;
  });
}

module.exports = routes;
