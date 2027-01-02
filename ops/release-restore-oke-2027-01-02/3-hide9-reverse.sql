\set ON_ERROR_STOP on
BEGIN;
UPDATE publishers p SET feed_status = 'active' FROM publisher_submissions s WHERE s.publisher_id = p.id AND p.slug IN ('en-segundos','alterpresse','the-indian-express','japan-today','bangla-tribune','972-magazine','roya-news','syria-tv','north-press-agency') AND p.feed_status = 'suspended' AND s.reviewer_note = 'Hidden 2027-01-02: feed refused (403) or unreadable from OKE';
UPDATE publisher_submissions SET status = 'approved', status_changed_at = now(), reviewer_note = NULL WHERE status = 'suspended' AND reviewer_note = 'Hidden 2027-01-02: feed refused (403) or unreadable from OKE';
COMMIT;
