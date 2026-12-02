-- Country article lists in the order the API asks for (2026-12-02). GET /api/countries/:iso/articles sorts by
-- published_at DESC NULLS LAST, but idx_articles_country_published is (country_id, published_at DESC) - NULLS FIRST -
-- so Postgres read every article of the country and sorted them: France 77,596 rows / 15 s, Nigeria 89,278 rows / 23 s
-- on the OKE volume. With this index (and the country id resolved first, apps/api/src/routes.js) the newest rows are
-- read straight off the index and the scan stops at the LIMIT.
--
-- One statement per file: CREATE INDEX CONCURRENTLY can't run inside a transaction block, and db/migrate.js sends each
-- file as one query (see 017). An interrupted build leaves an INVALID index that IF NOT EXISTS skips -- DROP INDEX
-- CONCURRENTLY it and re-run.
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_articles_country_published_nl ON articles (country_id, published_at DESC NULLS LAST);
