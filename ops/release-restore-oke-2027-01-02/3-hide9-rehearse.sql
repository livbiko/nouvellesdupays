-- Hide the 9 restored publishers that OKE cannot read (owner, 2027-01-02: "yes"). Same effect as the admin page's Suspend.
\set ON_ERROR_STOP on
SET lock_timeout = '10s';
BEGIN;
CREATE TEMP TABLE hide AS SELECT p.id, s.id AS sid FROM publishers p JOIN publisher_submissions s ON s.publisher_id = p.id
  WHERE p.slug IN ('en-segundos','alterpresse','the-indian-express','japan-today','bangla-tribune','972-magazine','roya-news','syria-tv','north-press-agency') AND p.feed_status = 'active' AND s.status = 'approved' AND s.verification_detail LIKE '%[restored to OKE 2027-01-02]%'
    AND NOT EXISTS (SELECT 1 FROM articles a WHERE a.publisher_id = p.id);
DO $do$ DECLARE n int; BEGIN SELECT count(*) INTO n FROM hide; IF n <> 9 THEN RAISE EXCEPTION 'Expected 9 active publishers without articles, found % - nothing changed', n; END IF; END $do$;
UPDATE publisher_submissions SET status = 'suspended', status_changed_at = now(), reviewer_note = 'Hidden 2027-01-02: feed refused (403) or unreadable from OKE' WHERE id IN (SELECT sid FROM hide);
UPDATE publishers SET feed_status = 'suspended' WHERE id IN (SELECT id FROM hide);
SELECT c.iso_code, p.name, p.feed_status FROM publishers p JOIN countries c ON c.id = p.country_id WHERE p.id IN (SELECT id FROM hide) ORDER BY 1, 2;
ROLLBACK;
