\set ON_ERROR_STOP on
BEGIN;
DO $do$
DECLARE pids integer[];
BEGIN
  SELECT array_agg(publisher_id) INTO pids FROM publisher_submissions WHERE verification_detail LIKE '%[restored to OKE 2027-01-02]%';
  DELETE FROM video_channels WHERE category = 'national_tv' AND youtube_channel_id IN ('UCXriNfPc0bkHIp0G9YTwYEw','UC8NdeZIM9fPdRw9Q5whGodw','UCtdbN7pn7AmKLADYBsaFb0A');
  IF pids IS NULL THEN RETURN; END IF;
  DELETE FROM articles WHERE publisher_id = ANY(pids);
  DELETE FROM audience_metrics WHERE social_account_id IN (SELECT id FROM social_accounts WHERE publisher_id = ANY(pids));
  DELETE FROM social_accounts WHERE publisher_id = ANY(pids);
  DELETE FROM youtube_videos WHERE publisher_id = ANY(pids);
  DELETE FROM youtube_channels WHERE publisher_id = ANY(pids);
  DELETE FROM contacts WHERE publisher_id = ANY(pids);
  DELETE FROM discovery_mining_log WHERE publisher_id = ANY(pids);
  UPDATE discovered_sources SET discovered_from_publisher_id = NULL WHERE discovered_from_publisher_id = ANY(pids);
  DELETE FROM source_scores WHERE publisher_id = ANY(pids);
  DELETE FROM editorial_profiles WHERE publisher_id = ANY(pids);
  DELETE FROM feeds WHERE publisher_id = ANY(pids);
  DELETE FROM publisher_submissions WHERE publisher_id = ANY(pids);
  DELETE FROM publishers WHERE id = ANY(pids);
  RAISE NOTICE 'UNDONE %', array_length(pids, 1);
END $do$;
COMMIT;
