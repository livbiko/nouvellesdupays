-- One article per publisher for a country (2026-12-02): GET /api/countries/:iso/articles?distinct_publisher=1 (the
-- country pages' "Dernières actualités", limit 15) walks the country's publishers through this index one probe at a
-- time and takes each publisher's newest article with one more probe (apps/api/src/routes.js). Without it the list
-- read every article of the country: most countries have fewer than 15 publishers (France 7, South Africa 4), so a
-- newest-N window could never fill the page and fell back to the full scan (France 39 s, Nigeria 15 s on OKE).
--
-- One statement per file: CREATE INDEX CONCURRENTLY can't run inside a transaction block, and db/migrate.js sends each
-- file as one query (see 017). An interrupted build leaves an INVALID index that IF NOT EXISTS skips -- DROP INDEX
-- CONCURRENTLY it and re-run.
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_articles_country_publisher_published ON articles (country_id, publisher_id, published_at DESC NULLS LAST);
