-- Back to the 'unknown' placeholder (exact earlier rows: the export taken before the apply).
\set ON_ERROR_STOP on
BEGIN;
DO $do$
DECLARE n int;
BEGIN
  UPDATE editorial_profiles SET ownership_type='Inconnu', owner='Inconnu', classification_tags=ARRAY['unknown'], historical_context=NULL, current_context=NULL, confidence='unknown', evidence_summary=NULL, evidence_sources='[]', updated_at=now()
   WHERE publisher_id IN (1024,6750,609,1523,1515,1516,1522,6753,605,1531,526,529,530,1544,1518,1520,598,1534,1532,1536,577,579,7297,522,1566,1565,1567,1528,1530,550,552,549,975,1560) AND classification_date='2027-01-02' AND confidence <> 'unknown';
  GET DIAGNOSTICS n = ROW_COUNT;
  RAISE NOTICE 'UNDONE %', n;
END $do$;
COMMIT;
