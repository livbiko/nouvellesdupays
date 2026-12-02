-- Category sections of the country pages (2026-12-02): /africa/<country> asks for each category's newest articles
-- (category=<cat>&limit=6&distinct_publisher=1). Same order as 024, with the category in the key, so a rare category
-- does not walk the whole country. One statement per file (see 017/024).
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_articles_country_category_published_inc ON articles (country_id, category, published_at DESC NULLS LAST) INCLUDE (publisher_id, id);
