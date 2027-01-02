\set ON_ERROR_STOP on
SET lock_timeout = '10s';
BEGIN;
DO $do$
DECLARE v_pid integer; v_sid integer; v_cid integer; n_add integer := 0; n_skip integer := 0;
BEGIN
  -- ET: The Reporter Ethiopia
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-reporter-ethiopia')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ET' AND (x.domain = 'thereporterethiopia.com' OR x.name = 'The Reporter Ethiopia'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.thereporterethiopia.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ET The Reporter Ethiopia';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ET';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Reporter Ethiopia', 'https://www.thereporterethiopia.com/', 'https://www.thereporterethiopia.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 4 in 3 days, newest 2026-11-02 [added by Claude 2026-11-03, Africa coverage 3]', 'thereporterethiopia.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Reporter Ethiopia', 'https://www.thereporterethiopia.com/', 'active', 'en', 'thereporterethiopia.com', 'NEWSPAPER', 'the-reporter-ethiopia', 'organisation', 'English-language weekly newspaper published in Addis Ababa.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.thereporterethiopia.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Media & Communications Center (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Hebdomadaire anglophone d’Addis-Abeba.', 'Économie, politique et société éthiopiennes en anglais.', 'low', 'Hebdomadaire privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.thereporterethiopia.com/", "note": "Site officiel : The Reporter Ethiopia", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ET The Reporter Ethiopia', SQLERRM;
  END;
  -- ET: Capital Ethiopia
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'capital-ethiopia')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ET' AND (x.domain = 'capitalethiopia.com' OR x.name = 'Capital Ethiopia'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://capitalethiopia.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ET Capital Ethiopia';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ET';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Capital Ethiopia', 'https://capitalethiopia.com/', 'https://capitalethiopia.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 4 items, 4 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'capitalethiopia.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Capital Ethiopia', 'https://capitalethiopia.com/', 'active', 'en', 'capitalethiopia.com', 'NEWSPAPER', 'capital-ethiopia', 'organisation', 'English-language business weekly published in Addis Ababa.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://capitalethiopia.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Hebdomadaire économique anglophone d’Addis-Abeba.', 'Économie, finances et commerce en Éthiopie et dans la Corne de l’Afrique.', 'low', 'Hebdomadaire économique privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://capitalethiopia.com/", "note": "Site officiel : Capital Ethiopia", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ET Capital Ethiopia', SQLERRM;
  END;
  -- DZ: Ennahar Online
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ennahar-online')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DZ' AND (x.domain = 'ennaharonline.com' OR x.name = 'Ennahar Online'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ennaharonline.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DZ Ennahar Online';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Ennahar Online', 'https://www.ennaharonline.com/', 'https://www.ennaharonline.com/feed/', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'ennaharonline.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Ennahar Online', 'https://www.ennaharonline.com/', 'active', 'ar', 'ennaharonline.com', 'ONLINE_NEWS', 'ennahar-online', 'organisation', 'Arabic-language Algerian news site of the Ennahar media group.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ennaharonline.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Groupe de presse privé', 'Groupe Ennahar (non vérifié)', ARRAY['editorially_mixed']::text[], NULL,
        'Site du groupe médiatique privé Ennahar (quotidien et chaîne de télévision).', 'Actualité nationale algérienne en arabe (gouvernement, société, faits divers).', 'low', 'Groupe privé souvent décrit comme proche du pouvoir ; ligne éditoriale non vérifiée pour ce profil.', '[{"url": "https://www.ennaharonline.com/", "note": "Site officiel : Ennahar Online", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DZ Ennahar Online', SQLERRM;
  END;
  -- LY: Libya Update
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'libya-update')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LY' AND (x.domain = 'libyaupdate.com' OR x.name = 'Libya Update'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://libyaupdate.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LY Libya Update';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Libya Update', 'https://libyaupdate.com/', 'https://libyaupdate.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 7 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'libyaupdate.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Libya Update', 'https://libyaupdate.com/', 'active', 'en', 'libyaupdate.com', 'ONLINE_NEWS', 'libya-update', 'organisation', 'English-language Libyan news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://libyaupdate.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d’information libyen en anglais.', 'Actualité libyenne en anglais, avec une large couverture des autorités et forces de l’Est (Haftar).', 'low', 'La couverture suggère une proximité avec les autorités de l’Est ; propriétaire et ligne non vérifiés pour ce profil.', '[{"url": "https://libyaupdate.com/", "note": "Site officiel : Libya Update", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LY Libya Update', SQLERRM;
  END;
  -- ZM: Zambia Monitor
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'zambia-monitor')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ZM' AND (x.domain = 'zambiamonitor.com' OR x.name = 'Zambia Monitor'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://zambiamonitor.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ZM Zambia Monitor';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ZM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Zambia Monitor', 'https://zambiamonitor.com/', 'https://zambiamonitor.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'zambiamonitor.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Zambia Monitor', 'https://zambiamonitor.com/', 'active', 'en', 'zambiamonitor.com', 'ONLINE_NEWS', 'zambia-monitor', 'organisation', 'Zambian online news site focused on business and economy.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://zambiamonitor.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d’information zambien en ligne.', 'Économie, finances et politique zambiennes en anglais.', 'low', 'Site privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://zambiamonitor.com/", "note": "Site officiel : Zambia Monitor", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ZM Zambia Monitor', SQLERRM;
  END;
  -- ZA: The Citizen
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-citizen-za')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ZA' AND (x.domain = 'citizen.co.za' OR x.name = 'The Citizen'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.citizen.co.za/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ZA The Citizen';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ZA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Citizen', 'https://www.citizen.co.za/', 'https://www.citizen.co.za/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 75 items, 75 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'citizen.co.za', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Citizen', 'https://www.citizen.co.za/', 'active', 'en', 'citizen.co.za', 'NEWSPAPER', 'the-citizen-za', 'organisation', 'South African daily newspaper and news site based in Johannesburg.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.citizen.co.za/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Caxton & CTP Publishers (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien sud-africain de Johannesburg.', 'Actualité nationale sud-africaine, politique, économie et sport en anglais.', 'medium', 'Quotidien privé ; propriétaire indiqué non vérifié pour ce profil.', '[{"url": "https://www.citizen.co.za/", "note": "Site officiel : The Citizen", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ZA The Citizen', SQLERRM;
  END;
  -- MA: LesEco.ma
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'leseco-ma')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MA' AND (x.domain = 'leseco.ma' OR x.name = 'LesEco.ma'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.leseco.ma/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MA LesEco.ma';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('LesEco.ma', 'https://www.leseco.ma/', 'https://www.leseco.ma/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'leseco.ma', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'LesEco.ma', 'https://www.leseco.ma/', 'active', 'fr', 'leseco.ma', 'NEWSPAPER', 'leseco-ma', 'organisation', 'Moroccan French-language business daily (Les Inspirations ÉCO).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.leseco.ma/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Quotidien économique marocain francophone.', 'Économie, entreprises et politique marocaines et internationales en français.', 'low', 'Quotidien économique privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.leseco.ma/", "note": "Site officiel : LesEco.ma", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MA LesEco.ma', SQLERRM;
  END;
  -- NA: Windhoek Observer
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'windhoek-observer')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NA' AND (x.domain = 'observer24.com.na' OR x.name = 'Windhoek Observer'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.observer24.com.na/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NA Windhoek Observer';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Windhoek Observer', 'https://www.observer24.com.na/', 'https://www.observer24.com.na/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'observer24.com.na', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Windhoek Observer', 'https://www.observer24.com.na/', 'active', 'en', 'observer24.com.na', 'NEWSPAPER', 'windhoek-observer', 'organisation', 'Namibian newspaper published in Windhoek.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.observer24.com.na/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal namibien de Windhoek.', 'Actualité nationale namibienne, économie et politique en anglais.', 'low', 'Journal privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.observer24.com.na/", "note": "Site officiel : Windhoek Observer", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NA Windhoek Observer', SQLERRM;
  END;
  -- MW: Malawi Voice
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'malawi-voice')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MW' AND (x.domain = 'malawivoice.com' OR x.name = 'Malawi Voice'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://malawivoice.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MW Malawi Voice';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Malawi Voice', 'https://malawivoice.com/', 'https://malawivoice.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'malawivoice.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Malawi Voice', 'https://malawivoice.com/', 'active', 'en', 'malawivoice.com', 'ONLINE_NEWS', 'malawi-voice', 'organisation', 'Malawian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://malawivoice.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d’information malawite en ligne.', 'Actualité politique, sportive et sociale malawite en anglais.', 'low', 'Réputation de site partisan ; ligne et propriétaire non vérifiés pour ce profil.', '[{"url": "https://malawivoice.com/", "note": "Site officiel : Malawi Voice", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MW Malawi Voice', SQLERRM;
  END;
  -- RW: Kigali Today
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kigali-today')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'RW' AND (x.domain = 'kigalitoday.com' OR x.name = 'Kigali Today'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.kigalitoday.com/spip.php?page=backend') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'RW Kigali Today';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'RW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kigali Today', 'https://www.kigalitoday.com/', 'https://www.kigalitoday.com/spip.php?page=backend', 'rss', v_cid, 'rw', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 200 items, 23 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'kigalitoday.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kigali Today', 'https://www.kigalitoday.com/', 'active', 'rw', 'kigalitoday.com', 'ONLINE_NEWS', 'kigali-today', 'organisation', 'Rwandan news site publishing mainly in Kinyarwanda.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.kigalitoday.com/spip.php?page=backend', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d’information rwandais, principalement en kinyarwanda.', 'Actualité nationale et régionale rwandaise en kinyarwanda.', 'low', 'Site privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.kigalitoday.com/", "note": "Site officiel : Kigali Today", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'RW Kigali Today', SQLERRM;
  END;
  -- SD: Al Sudani
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'al-sudani')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SD' AND (x.domain = 'alsudaninews.com' OR x.name = 'Al Sudani'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.alsudaninews.com/?feed=rss2') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SD Al Sudani';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SD';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Al Sudani', 'https://www.alsudaninews.com/', 'https://www.alsudaninews.com/?feed=rss2', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 4]', 'alsudaninews.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Al Sudani', 'https://www.alsudaninews.com/', 'active', 'ar', 'alsudaninews.com', 'NEWSPAPER', 'al-sudani', 'organisation', 'Sudanese Arabic-language daily newspaper (Al Sudani).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.alsudaninews.com/?feed=rss2', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien soudanais de langue arabe.', 'Actualité politique, diplomatique et économique soudanaise en arabe.', 'low', 'Quotidien privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.alsudaninews.com/", "note": "Site officiel : Al Sudani", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SD Al Sudani', SQLERRM;
  END;
  -- MU: Inside News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'inside-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MU' AND (x.domain = 'inside.news' OR x.name = 'Inside News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.inside.news/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MU Inside News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Inside News', 'https://www.inside.news/', 'https://www.inside.news/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 4]', 'inside.news', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Inside News', 'https://www.inside.news/', 'active', 'fr', 'inside.news', 'ONLINE_NEWS', 'inside-news', 'organisation', 'Mauritian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.inside.news/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d’information mauricien en ligne.', 'Actualité mauricienne et internationale, principalement en français.', 'low', 'Site privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.inside.news/", "note": "Site officiel : Inside News", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MU Inside News', SQLERRM;
  END;
  -- MU: News Moris
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'news-moris')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MU' AND (x.domain = 'newsmoris.com' OR x.name = 'News Moris'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://newsmoris.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MU News Moris';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('News Moris', 'https://newsmoris.com/', 'https://newsmoris.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 9 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 4]', 'newsmoris.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'News Moris', 'https://newsmoris.com/', 'active', 'en', 'newsmoris.com', 'ONLINE_NEWS', 'news-moris', 'organisation', 'Mauritian English-language online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://newsmoris.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d’information mauricien en ligne, en anglais.', 'Faits divers, société et politique mauriciennes en anglais.', 'low', 'Site privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://newsmoris.com/", "note": "Site officiel : News Moris", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MU News Moris', SQLERRM;
  END;
  -- TD: Le Pays Tchad
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'le-pays-tchad')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TD' AND (x.domain = 'lepaystchad.com' OR x.name = 'Le Pays Tchad'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lepaystchad.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TD Le Pays Tchad';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TD';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Le Pays Tchad', 'https://lepaystchad.com/', 'https://lepaystchad.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 4 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 4]', 'lepaystchad.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Le Pays Tchad', 'https://lepaystchad.com/', 'active', 'fr', 'lepaystchad.com', 'NEWSPAPER', 'le-pays-tchad', 'organisation', 'Chadian newspaper Le Pays, published in N’Djamena.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lepaystchad.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal tchadien Le Pays, publié à N’Djamena.', 'Actualité nationale tchadienne (santé, société, politique) en français.', 'low', 'Journal privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://lepaystchad.com/", "note": "Site officiel : Le Pays Tchad", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TD Le Pays Tchad', SQLERRM;
  END;
  -- SC: SBC Seychelles
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'sbc-seychelles')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SC' AND (x.domain = 'sbc.sc' OR x.name = 'SBC Seychelles'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.sbc.sc/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SC SBC Seychelles';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SC';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('SBC Seychelles', 'https://www.sbc.sc/', 'https://www.sbc.sc/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 4]', 'sbc.sc', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'SBC Seychelles', 'https://www.sbc.sc/', 'active', 'en', 'sbc.sc', 'TV', 'sbc-seychelles', 'organisation', 'Seychelles Broadcasting Corporation, the national broadcaster.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.sbc.sc/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'Seychelles Broadcasting Corporation (État seychellois)', ARRAY['public_state']::text[], NULL,
        'Seychelles Broadcasting Corporation, radiodiffuseur national des Seychelles.', 'Actualité nationale seychelloise en créole seychellois et en anglais.', 'medium', 'Radiodiffuseur public ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://www.sbc.sc/", "note": "Site officiel : SBC Seychelles", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SC SBC Seychelles', SQLERRM;
  END;
  -- DZ: Algérie Eco
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'algerie-eco')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DZ' AND (x.domain = 'algerie-eco.com' OR x.name = 'Algérie Eco'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.algerie-eco.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DZ Algérie Eco';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Algérie Eco', 'https://www.algerie-eco.com/', 'https://www.algerie-eco.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 5]', 'algerie-eco.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Algérie Eco', 'https://www.algerie-eco.com/', 'active', 'fr', 'algerie-eco.com', 'ONLINE_NEWS', 'algerie-eco', 'organisation', 'Algerian French-language economic news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.algerie-eco.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Site d’information économique algérien.', 'Économie, énergie et entreprises en Algérie, en français.', 'low', 'Site privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.algerie-eco.com/", "note": "Site officiel : Algérie Eco", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DZ Algérie Eco', SQLERRM;
  END;
  -- DZ: Algérie Patriotique
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'algerie-patriotique')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DZ' AND (x.domain = 'algeriepatriotique.com' OR x.name = 'Algérie Patriotique'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.algeriepatriotique.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DZ Algérie Patriotique';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Algérie Patriotique', 'https://www.algeriepatriotique.com/', 'https://www.algeriepatriotique.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 5]', 'algeriepatriotique.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Algérie Patriotique', 'https://www.algeriepatriotique.com/', 'active', 'fr', 'algeriepatriotique.com', 'ONLINE_NEWS', 'algerie-patriotique', 'organisation', 'Algerian French-language online news and opinion site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.algeriepatriotique.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié (fondation attribuée à Lotfi Nezzar, non vérifiée)', ARRAY['editorially_mixed']::text[], NULL,
        'Site d’information et d’opinion algérien ; sa fondation est attribuée à Lotfi Nezzar, fils du général Khaled Nezzar (non vérifié).', 'Politique nationale et diplomatie algériennes en français, ligne nationaliste marquée, très critique envers la France.', 'low', 'Ligne éditoriale nationaliste et polémique ; propriétaire et liens attribués non vérifiés pour ce profil.', '[{"url": "https://www.algeriepatriotique.com/", "note": "Site officiel : Algérie Patriotique", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DZ Algérie Patriotique', SQLERRM;
  END;
  -- LY: Al Marsad
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'al-marsad')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LY' AND (x.domain = 'almarsad.co' OR x.name = 'Al Marsad'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://almarsad.co/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LY Al Marsad';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Al Marsad', 'https://almarsad.co/', 'https://almarsad.co/feed/', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 5]', 'almarsad.co', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Al Marsad', 'https://almarsad.co/', 'active', 'ar', 'almarsad.co', 'ONLINE_NEWS', 'al-marsad', 'organisation', 'Libyan Arabic-language online newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://almarsad.co/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Journal libyen en ligne de langue arabe.', 'Actualité libyenne, régionale et culturelle en arabe.', 'low', 'Alignement politique et propriétaire non établis pour ce profil.', '[{"url": "https://almarsad.co/", "note": "Site officiel : Al Marsad", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LY Al Marsad', SQLERRM;
  END;
  -- LY: Ean Libya
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ean-libya')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LY' AND (x.domain = 'eanlibya.com' OR x.name = 'Ean Libya'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.eanlibya.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LY Ean Libya';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Ean Libya', 'https://www.eanlibya.com/', 'https://www.eanlibya.com/feed/', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 14 items, 14 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 5]', 'eanlibya.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Ean Libya', 'https://www.eanlibya.com/', 'active', 'ar', 'eanlibya.com', 'ONLINE_NEWS', 'ean-libya', 'organisation', 'Libyan Arabic-language news site (Ean Libya).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.eanlibya.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d’information libyen de langue arabe.', 'Actualité politique, économique et juridique libyenne en arabe.', 'low', 'Alignement politique et propriétaire non établis pour ce profil.', '[{"url": "https://www.eanlibya.com/", "note": "Site officiel : Ean Libya", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LY Ean Libya', SQLERRM;
  END;
  -- ET: The Reporter (Amharic)
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-reporter-amharic')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ET' AND (x.domain = 'ethiopianreporter.com' OR x.name = 'The Reporter (Amharic)'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ethiopianreporter.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ET The Reporter (Amharic)';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ET';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Reporter (Amharic)', 'https://www.ethiopianreporter.com/', 'https://www.ethiopianreporter.com/feed/', 'rss', v_cid, 'am', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-01 [added by Claude 2026-11-03, Africa coverage 5]', 'ethiopianreporter.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Reporter (Amharic)', 'https://www.ethiopianreporter.com/', 'active', 'am', 'ethiopianreporter.com', 'NEWSPAPER', 'the-reporter-amharic', 'organisation', 'Amharic-language edition of The Reporter, Addis Ababa.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ethiopianreporter.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Media & Communications Center (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Édition en amharique de The Reporter, journal d’Addis-Abeba (même éditeur que l’édition anglaise).', 'Actualité éthiopienne en amharique : politique, économie, société, sport.', 'low', 'Journal privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.ethiopianreporter.com/", "note": "Site officiel : The Reporter (Amharic)", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ET The Reporter (Amharic)', SQLERRM;
  END;
  -- KM: Masiwa
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'masiwa-comores')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KM' AND (x.domain = 'masiwa-comores.com' OR x.name = 'Masiwa'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://masiwa-comores.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KM Masiwa';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Masiwa', 'https://masiwa-comores.com/', 'https://masiwa-comores.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, 4 in 3 days, newest 2026-11-03 [added by Claude 2026-11-05, Africa top-up ST-KM-GQ-SZ-DJ]', 'masiwa-comores.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Masiwa', 'https://masiwa-comores.com/', 'active', 'fr', 'masiwa-comores.com', 'NEWSPAPER', 'masiwa-comores', 'organisation', 'Comorian national general-interest publication that describes itself as independent.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://masiwa-comores.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Publication comorienne généraliste se présentant comme nationale et indépendante.', 'Actualité comorienne (budget, sécurité à Anjouan, société, culture), en français.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://masiwa-comores.com/", "note": "Site officiel : Masiwa", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KM Masiwa', SQLERRM;
  END;
  -- SZ: Eswatini Positive News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'eswatini-positive-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SZ' AND (x.domain = 'eswatinipositivenews.online' OR x.name = 'Eswatini Positive News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://eswatinipositivenews.online/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SZ Eswatini Positive News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Eswatini Positive News', 'https://eswatinipositivenews.online/', 'https://eswatinipositivenews.online/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all 2026-11-05; old .com domain now a vape-shop login [added by Claude 2026-11-05, Africa top-up ST-KM-GQ-SZ-DJ]', 'eswatinipositivenews.online', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Eswatini Positive News', 'https://eswatinipositivenews.online/', 'active', 'en', 'eswatinipositivenews.online', 'ONLINE_NEWS', 'eswatini-positive-news', 'organisation', 'Eswatini publication dedicated to positive and good news.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://eswatinipositivenews.online/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Publication eswatinienne consacrée par principe aux « bonnes nouvelles ».', 'Économie, emploi, éducation, transports ; ligne éditoriale volontairement positive, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://eswatinipositivenews.online/", "note": "Site officiel : Eswatini Positive News", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SZ Eswatini Positive News', SQLERRM;
  END;
  -- DJ: Human Village
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'human-village')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DJ' AND (x.domain = 'human-village.org' OR x.name = 'Human Village'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.human-village.org/spip.php?page=backend') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DJ Human Village';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DJ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Human Village', 'https://www.human-village.org/', 'https://www.human-village.org/spip.php?page=backend', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, 4 in 3 days, newest 2026-11-04 (SPIP) [added by Claude 2026-11-05, Africa top-up ST-KM-GQ-SZ-DJ]', 'human-village.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Human Village', 'https://www.human-village.org/', 'active', 'fr', 'human-village.org', 'MAGAZINE', 'human-village', 'organisation', 'Djiboutian magazine on economy, solidarity and ecology, also covering politics.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.human-village.org/spip.php?page=backend', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Magazine privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Magazine djiboutien consacré à l''économie, la solidarité et l''écologie.', 'Éducation, politique régionale, migrations, société, en français.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.human-village.org/", "note": "Site officiel : Human Village", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DJ Human Village', SQLERRM;
  END;
  -- NA: Namibian Sun
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'namibian-sun')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NA' AND (x.domain = 'namibiansun.com' OR x.name = 'Namibian Sun'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.namibiansun.com/rssFeed/137') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NA Namibian Sun';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Namibian Sun', 'https://www.namibiansun.com/', 'https://www.namibiansun.com/rssFeed/137', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 50 items, 13 in 3 days, newest 2026-11-04 (general news section feed 137) [added by Claude 2026-11-04, Africa top-up NA]', 'namibiansun.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Namibian Sun', 'https://www.namibiansun.com/', 'active', 'en', 'namibiansun.com', 'NEWSPAPER', 'namibian-sun', 'organisation', 'Namibian daily newspaper published in Windhoek.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.namibiansun.com/rssFeed/137', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Namibia Media Holdings (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien namibien publié à Windhoek.', 'Actualité nationale namibienne en anglais (politique, économie, collectivités).', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.namibiansun.com/", "note": "Site officiel : Namibian Sun", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NA Namibian Sun', SQLERRM;
  END;
  -- SL: Global Times Newspaper
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'global-times-sl')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SL' AND (x.domain = 'globaltimes-sl.com' OR x.name = 'Global Times Newspaper'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://globaltimes-sl.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SL Global Times Newspaper';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Global Times Newspaper', 'https://globaltimes-sl.com/', 'https://globaltimes-sl.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, 4 in 3 days, newest 2026-11-04; headlines use Unicode bold-math characters; bursty posting [added by Claude 2026-11-05, Africa top-up SS-SL]', 'globaltimes-sl.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Global Times Newspaper', 'https://globaltimes-sl.com/', 'active', 'en', 'globaltimes-sl.com', 'NEWSPAPER', 'global-times-sl', 'organisation', 'Sierra Leonean newspaper published in Freetown.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://globaltimes-sl.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal sierra-léonais publié à Freetown.', 'Actualité nationale sierra-léonaise en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://globaltimes-sl.com/", "note": "Site officiel : Global Times Newspaper", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SL Global Times Newspaper', SQLERRM;
  END;
  -- FJ: Fiji One News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'fiji-one-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'FJ' AND (x.domain = 'fijionenews.com.fj' OR x.name = 'Fiji One News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.fijionenews.com.fj/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'FJ Fiji One News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'FJ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Fiji One News', 'https://www.fijionenews.com.fj/', 'https://www.fijionenews.com.fj/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'fijionenews.com.fj', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Fiji One News', 'https://www.fijionenews.com.fj/', 'active', 'en', 'fijionenews.com.fj', 'TV', 'fiji-one-news', 'organisation', 'News site of Fiji One television.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.fijionenews.com.fj/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information de la chaîne de télévision Fiji One.', 'Actualité fidjienne en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.fijionenews.com.fj/", "note": "Site officiel : Fiji One News", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'FJ Fiji One News', SQLERRM;
  END;
  -- FJ: Islands Business
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'islands-business')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'FJ' AND (x.domain = 'islandsbusiness.com' OR x.name = 'Islands Business'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://islandsbusiness.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'FJ Islands Business';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'FJ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Islands Business', 'https://islandsbusiness.com/', 'https://islandsbusiness.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 12 items, 12 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'islandsbusiness.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Islands Business', 'https://islandsbusiness.com/', 'active', 'en', 'islandsbusiness.com', 'ONLINE_NEWS', 'islands-business', 'organisation', 'Suva-based Pacific regional business and current-affairs magazine.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://islandsbusiness.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Magazine privé', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Magazine régional du Pacifique basé à Suva (Fidji).', 'Économie, politique régionale et climat dans les îles du Pacifique, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://islandsbusiness.com/", "note": "Site officiel : Islands Business", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'FJ Islands Business', SQLERRM;
  END;
  -- SB: Island Sun
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'island-sun')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SB' AND (x.domain = 'theislandsun.com.sb' OR x.name = 'Island Sun'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.theislandsun.com.sb/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SB Island Sun';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SB';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Island Sun', 'https://www.theislandsun.com.sb/', 'https://www.theislandsun.com.sb/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'theislandsun.com.sb', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Island Sun', 'https://www.theislandsun.com.sb/', 'active', 'en', 'theislandsun.com.sb', 'NEWSPAPER', 'island-sun', 'organisation', 'Solomon Islands newspaper published in Honiara.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.theislandsun.com.sb/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal des Îles Salomon publié à Honiara.', 'Actualité nationale salomonaise en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.theislandsun.com.sb/", "note": "Site officiel : Island Sun", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SB Island Sun', SQLERRM;
  END;
  -- SB: SIBC
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'sibc')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SB' AND (x.domain = 'sibconline.com.sb' OR x.name = 'SIBC'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.sibconline.com.sb/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SB SIBC';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SB';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('SIBC', 'https://www.sibconline.com.sb/', 'https://www.sibconline.com.sb/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 30 items, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'sibconline.com.sb', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'SIBC', 'https://www.sibconline.com.sb/', 'active', 'en', 'sibconline.com.sb', 'RADIO', 'sibc', 'organisation', 'Solomon Islands Broadcasting Corporation, the national broadcaster.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.sibconline.com.sb/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'Solomon Islands Broadcasting Corporation (État)', ARRAY['public_state']::text[], NULL,
        'Solomon Islands Broadcasting Corporation, radiodiffuseur national des Îles Salomon.', 'Actualité nationale et provinciale salomonaise en anglais.', 'medium', 'Radiodiffuseur public ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://www.sibconline.com.sb/", "note": "Site officiel : SIBC", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SB SIBC', SQLERRM;
  END;
  -- NI: Despacho 505
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'despacho-505')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NI' AND (x.domain = 'despacho505.com' OR x.name = 'Despacho 505'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.despacho505.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NI Despacho 505';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NI';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Despacho 505', 'https://www.despacho505.com/', 'https://www.despacho505.com/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'despacho505.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Despacho 505', 'https://www.despacho505.com/', 'active', 'es', 'despacho505.com', 'ONLINE_NEWS', 'despacho-505', 'organisation', 'Independent Nicaraguan news outlet working from exile.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.despacho505.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média nicaraguayen indépendant travaillant depuis l’exil.', 'Politique nicaraguayenne, droits humains et exil, en espagnol.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.despacho505.com/", "note": "Site officiel : Despacho 505", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NI Despacho 505', SQLERRM;
  END;
  -- NI: Divergentes
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'divergentes')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NI' AND (x.domain = 'divergentes.com' OR x.name = 'Divergentes'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.divergentes.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NI Divergentes';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NI';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Divergentes', 'https://www.divergentes.com/', 'https://www.divergentes.com/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 8 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'divergentes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Divergentes', 'https://www.divergentes.com/', 'active', 'es', 'divergentes.com', 'ONLINE_NEWS', 'divergentes', 'organisation', 'Independent Nicaraguan news outlet working from exile.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.divergentes.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média nicaraguayen indépendant travaillant depuis l’exil (Costa Rica).', 'Enquêtes et reportages sur le Nicaragua et sa diaspora, en espagnol.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.divergentes.com/", "note": "Site officiel : Divergentes", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NI Divergentes', SQLERRM;
  END;
  -- GT: La Hora
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'la-hora-gt')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GT' AND (x.domain = 'lahora.gt' OR x.name = 'La Hora'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lahora.gt/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GT La Hora';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('La Hora', 'https://lahora.gt/', 'https://lahora.gt/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'lahora.gt', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'La Hora', 'https://lahora.gt/', 'active', 'es', 'lahora.gt', 'NEWSPAPER', 'la-hora-gt', 'organisation', 'Guatemalan newspaper published in Guatemala City.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lahora.gt/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal guatémaltèque publié à Guatemala.', 'Actualité nationale guatémaltèque en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://lahora.gt/", "note": "Site officiel : La Hora", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GT La Hora', SQLERRM;
  END;
  -- HN: Hondudiario
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'hondudiario')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HN' AND (x.domain = 'hondudiario.com' OR x.name = 'Hondudiario'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://hondudiario.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HN Hondudiario';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HN';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Hondudiario', 'https://hondudiario.com/', 'https://hondudiario.com/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'hondudiario.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Hondudiario', 'https://hondudiario.com/', 'active', 'es', 'hondudiario.com', 'ONLINE_NEWS', 'hondudiario', 'organisation', 'Honduran online newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://hondudiario.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal hondurien en ligne.', 'Actualité nationale hondurienne en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://hondudiario.com/", "note": "Site officiel : Hondudiario", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HN Hondudiario', SQLERRM;
  END;
  -- HN: Contra Corriente
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'contra-corriente')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HN' AND (x.domain = 'contracorriente.red' OR x.name = 'Contra Corriente'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://contracorriente.red/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HN Contra Corriente';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HN';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Contra Corriente', 'https://contracorriente.red/', 'https://contracorriente.red/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 15 items, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'contracorriente.red', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Contra Corriente', 'https://contracorriente.red/', 'active', 'es', 'contracorriente.red', 'ONLINE_NEWS', 'contra-corriente', 'organisation', 'Honduran independent investigative news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://contracorriente.red/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média d''investigation hondurien indépendant.', 'Enquêtes, justice, droits humains et environnement au Honduras, en espagnol.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://contracorriente.red/", "note": "Site officiel : Contra Corriente", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HN Contra Corriente', SQLERRM;
  END;
  -- PA: En Segundos
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'en-segundos')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PA' AND (x.domain = 'ensegundos.com.pa' OR x.name = 'En Segundos'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ensegundos.com.pa/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PA En Segundos';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('En Segundos', 'https://www.ensegundos.com.pa/', 'https://www.ensegundos.com.pa/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'ensegundos.com.pa', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'En Segundos', 'https://www.ensegundos.com.pa/', 'active', 'es', 'ensegundos.com.pa', 'ONLINE_NEWS', 'en-segundos', 'organisation', 'Panamanian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ensegundos.com.pa/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information panaméen en ligne.', 'Actualité panaméenne et internationale en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.ensegundos.com.pa/", "note": "Site officiel : En Segundos", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PA En Segundos', SQLERRM;
  END;
  -- DO: El Nuevo Diario
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'el-nuevo-diario-do')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DO' AND (x.domain = 'elnuevodiario.com.do' OR x.name = 'El Nuevo Diario'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.elnuevodiario.com.do/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DO El Nuevo Diario';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('El Nuevo Diario', 'https://www.elnuevodiario.com.do/', 'https://www.elnuevodiario.com.do/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'elnuevodiario.com.do', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'El Nuevo Diario', 'https://www.elnuevodiario.com.do/', 'active', 'es', 'elnuevodiario.com.do', 'NEWSPAPER', 'el-nuevo-diario-do', 'organisation', 'Dominican daily newspaper published in Santo Domingo.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.elnuevodiario.com.do/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien dominicain publié à Saint-Domingue.', 'Actualité nationale dominicaine en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.elnuevodiario.com.do/", "note": "Site officiel : El Nuevo Diario", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DO El Nuevo Diario', SQLERRM;
  END;
  -- DO: elDinero
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'eldinero')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DO' AND (x.domain = 'eldinero.com.do' OR x.name = 'elDinero'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.eldinero.com.do/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DO elDinero';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('elDinero', 'https://www.eldinero.com.do/', 'https://www.eldinero.com.do/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 20 items, 20 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'eldinero.com.do', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'elDinero', 'https://www.eldinero.com.do/', 'active', 'es', 'eldinero.com.do', 'ONLINE_NEWS', 'eldinero', 'organisation', 'Dominican business and economics news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.eldinero.com.do/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Média dominicain d''information économique.', 'Économie, finances et entreprises en République dominicaine, en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.eldinero.com.do/", "note": "Site officiel : elDinero", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DO elDinero', SQLERRM;
  END;
  -- HT: AlterPresse
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'alterpresse')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HT' AND (x.domain = 'alterpresse.org' OR x.name = 'AlterPresse'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.alterpresse.org/spip.php?page=backend') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HT AlterPresse';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('AlterPresse', 'https://www.alterpresse.org/', 'https://www.alterpresse.org/spip.php?page=backend', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'alterpresse.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'AlterPresse', 'https://www.alterpresse.org/', 'active', 'fr', 'alterpresse.org', 'NEWS_AGENCY', 'alterpresse', 'organisation', 'Haitian news agency based in Port-au-Prince.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.alterpresse.org/spip.php?page=backend', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Agence d''information haïtienne basée à Port-au-Prince.', 'Actualité politique, sociale et sécuritaire haïtienne en français.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.alterpresse.org/", "note": "Site officiel : AlterPresse", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HT AlterPresse', SQLERRM;
  END;
  -- HT: Juno7
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'juno7')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HT' AND (x.domain = 'juno7.ht' OR x.name = 'Juno7'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.juno7.ht/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HT Juno7';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Juno7', 'https://www.juno7.ht/', 'https://www.juno7.ht/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'juno7.ht', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Juno7', 'https://www.juno7.ht/', 'active', 'fr', 'juno7.ht', 'ONLINE_NEWS', 'juno7', 'organisation', 'Haitian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.juno7.ht/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information haïtien en ligne.', 'Actualité haïtienne en français.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.juno7.ht/", "note": "Site officiel : Juno7", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HT Juno7', SQLERRM;
  END;
  -- HT: Rezo Nòdwès
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rezo-nodwes')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HT' AND (x.domain = 'rezonodwes.com' OR x.name = 'Rezo Nòdwès'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.rezonodwes.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HT Rezo Nòdwès';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Rezo Nòdwès', 'https://www.rezonodwes.com/', 'https://www.rezonodwes.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'rezonodwes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Rezo Nòdwès', 'https://www.rezonodwes.com/', 'active', 'fr', 'rezonodwes.com', 'ONLINE_NEWS', 'rezo-nodwes', 'organisation', 'Haitian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.rezonodwes.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information haïtien en ligne.', 'Actualité haïtienne et de la diaspora en français.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.rezonodwes.com/", "note": "Site officiel : Rezo Nòdwès", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HT Rezo Nòdwès', SQLERRM;
  END;
  -- JM: The Gleaner
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-gleaner')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'JM' AND (x.domain = 'jamaica-gleaner.com' OR x.name = 'The Gleaner'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://jamaica-gleaner.com/feed/rss.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'JM The Gleaner';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'JM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Gleaner', 'https://jamaica-gleaner.com/', 'https://jamaica-gleaner.com/feed/rss.xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'jamaica-gleaner.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Gleaner', 'https://jamaica-gleaner.com/', 'active', 'en', 'jamaica-gleaner.com', 'NEWSPAPER', 'the-gleaner', 'organisation', 'Jamaican daily newspaper published in Kingston.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://jamaica-gleaner.com/feed/rss.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien jamaïcain publié à Kingston.', 'Actualité nationale jamaïcaine en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://jamaica-gleaner.com/", "note": "Site officiel : The Gleaner", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'JM The Gleaner', SQLERRM;
  END;
  -- JM: Jamaica Information Service
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'jis-jamaica')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'JM' AND (x.domain = 'jis.gov.jm' OR x.name = 'Jamaica Information Service'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.jis.gov.jm/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'JM Jamaica Information Service';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'JM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Jamaica Information Service', 'https://www.jis.gov.jm/', 'https://www.jis.gov.jm/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Americas-Pacific 1]', 'jis.gov.jm', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Jamaica Information Service', 'https://www.jis.gov.jm/', 'active', 'en', 'jis.gov.jm', 'NEWS_AGENCY', 'jis-jamaica', 'organisation', 'Government information agency of Jamaica.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.jis.gov.jm/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence gouvernementale', 'Gouvernement de la Jamaïque', ARRAY['public_state']::text[], NULL,
        'Jamaica Information Service, agence d''information du gouvernement jamaïcain.', 'Communiqués et actualité gouvernementale jamaïcaine en anglais.', 'medium', 'Service d''information gouvernemental ; contenu institutionnel.', '[{"url": "https://www.jis.gov.jm/", "note": "Site officiel : Jamaica Information Service", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'JM Jamaica Information Service', SQLERRM;
  END;
  -- LA: Lao Economic Daily
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'lao-economic-daily')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LA' AND (x.domain = 'laoedaily.com.la' OR x.name = 'Lao Economic Daily'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.laoedaily.com.la/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LA Lao Economic Daily';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Lao Economic Daily', 'https://www.laoedaily.com.la/', 'https://www.laoedaily.com.la/feed/', 'rss', v_cid, 'lo', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'laoedaily.com.la', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Lao Economic Daily', 'https://www.laoedaily.com.la/', 'active', 'lo', 'laoedaily.com.la', 'NEWSPAPER', 'lao-economic-daily', 'organisation', 'Lao-language economic daily newspaper, Vientiane.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.laoedaily.com.la/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Quotidien économique laotien de langue lao, Vientiane.', 'Économie, commerce et actualité laotienne et régionale en lao.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.laoedaily.com.la/", "note": "Site officiel : Lao Economic Daily", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LA Lao Economic Daily', SQLERRM;
  END;
  -- BO: eju.tv
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'eju-tv')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BO' AND (x.domain = 'eju.tv' OR x.name = 'eju.tv'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://eju.tv/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BO eju.tv';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('eju.tv', 'https://eju.tv/', 'https://eju.tv/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 4 items, 4 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'eju.tv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'eju.tv', 'https://eju.tv/', 'active', 'es', 'eju.tv', 'ONLINE_NEWS', 'eju-tv', 'organisation', 'Bolivian online news site based in Santa Cruz.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://eju.tv/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information bolivien basé à Santa Cruz.', 'Actualité nationale bolivienne en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://eju.tv/", "note": "Site officiel : eju.tv", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BO eju.tv', SQLERRM;
  END;
  -- BO: La Patria
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'la-patria-bo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BO' AND (x.domain = 'lapatria.bo' OR x.name = 'La Patria'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.lapatria.bo/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BO La Patria';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('La Patria', 'https://www.lapatria.bo/', 'https://www.lapatria.bo/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'lapatria.bo', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'La Patria', 'https://www.lapatria.bo/', 'active', 'es', 'lapatria.bo', 'NEWSPAPER', 'la-patria-bo', 'organisation', 'Daily newspaper published in Oruro, Bolivia.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.lapatria.bo/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien publié à Oruro (Bolivie).', 'Actualité régionale (Oruro) et nationale bolivienne en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.lapatria.bo/", "note": "Site officiel : La Patria", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BO La Patria', SQLERRM;
  END;
  -- BO: INFODECOM
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'infodecom')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BO' AND (x.domain = 'infodecom.net' OR x.name = 'INFODECOM'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.infodecom.net/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BO INFODECOM';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('INFODECOM', 'https://www.infodecom.net/', 'https://www.infodecom.net/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 4 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'infodecom.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'INFODECOM', 'https://www.infodecom.net/', 'active', 'es', 'infodecom.net', 'ONLINE_NEWS', 'infodecom', 'organisation', 'Bolivian Catholic news and communication service.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.infodecom.net/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média religieux', 'Non vérifié (lié à l''Église catholique bolivienne)', ARRAY['specialist']::text[], NULL,
        'Service d''information catholique bolivien.', 'Actualité de l''Église et société bolivienne en espagnol.', 'low', 'Média d''inspiration catholique ; propriétaire exact non vérifié pour ce profil.', '[{"url": "https://www.infodecom.net/", "note": "Site officiel : INFODECOM", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BO INFODECOM', SQLERRM;
  END;
  -- MO: Hoje Macau
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'hoje-macau')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MO' AND (x.domain = 'hojemacau.com.mo' OR x.name = 'Hoje Macau'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://hojemacau.com.mo/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MO Hoje Macau';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Hoje Macau', 'https://hojemacau.com.mo/', 'https://hojemacau.com.mo/feed/', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'hojemacau.com.mo', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Hoje Macau', 'https://hojemacau.com.mo/', 'active', 'pt', 'hojemacau.com.mo', 'NEWSPAPER', 'hoje-macau', 'organisation', 'Portuguese-language daily newspaper in Macau.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://hojemacau.com.mo/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien de langue portugaise de Macao.', 'Actualité de Macao, de Chine et du monde lusophone en portugais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://hojemacau.com.mo/", "note": "Site officiel : Hoje Macau", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MO Hoje Macau', SQLERRM;
  END;
  -- CL: Radio Universidad de Chile
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-uchile')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CL' AND (x.domain = 'radio.uchile.cl' OR x.name = 'Radio Universidad de Chile'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://radio.uchile.cl/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CL Radio Universidad de Chile';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio Universidad de Chile', 'https://radio.uchile.cl/', 'https://radio.uchile.cl/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'radio.uchile.cl', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio Universidad de Chile', 'https://radio.uchile.cl/', 'active', 'es', 'radio.uchile.cl', 'RADIO', 'radio-uchile', 'organisation', 'Radio and news outlet of the University of Chile.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://radio.uchile.cl/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média universitaire public', 'Universidad de Chile', ARRAY['public_state']::text[], NULL,
        'Radio et site d''information de l''Université du Chili (université publique).', 'Politique, société, culture et économie chiliennes en espagnol.', 'medium', 'Média d''une université publique ; gouvernance éditoriale non vérifiée pour ce profil.', '[{"url": "https://radio.uchile.cl/", "note": "Site officiel : Radio Universidad de Chile", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CL Radio Universidad de Chile', SQLERRM;
  END;
  -- EC: La República EC
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'la-republica-ec')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'EC' AND (x.domain = 'larepublica.ec' OR x.name = 'La República EC'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.larepublica.ec/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'EC La República EC';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'EC';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('La República EC', 'https://www.larepublica.ec/', 'https://www.larepublica.ec/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'larepublica.ec', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'La República EC', 'https://www.larepublica.ec/', 'active', 'es', 'larepublica.ec', 'ONLINE_NEWS', 'la-republica-ec', 'organisation', 'Ecuadorian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.larepublica.ec/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information équatorien en ligne.', 'Politique, économie et actualité équatoriennes en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.larepublica.ec/", "note": "Site officiel : La República EC", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'EC La República EC', SQLERRM;
  END;
  -- PY: El Nacional
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'el-nacional-py')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PY' AND (x.domain = 'elnacional.com.py' OR x.name = 'El Nacional'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.elnacional.com.py/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PY El Nacional';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('El Nacional', 'https://www.elnacional.com.py/', 'https://www.elnacional.com.py/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 65 items, 56 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'elnacional.com.py', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'El Nacional', 'https://www.elnacional.com.py/', 'active', 'es', 'elnacional.com.py', 'NEWSPAPER', 'el-nacional-py', 'organisation', 'Paraguayan newspaper published in Asunción.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.elnacional.com.py/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal paraguayen publié à Asunción.', 'Actualité nationale paraguayenne en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.elnacional.com.py/", "note": "Site officiel : El Nacional", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PY El Nacional', SQLERRM;
  END;
  -- MY: New Straits Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'new-straits-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MY' AND (x.domain = 'nst.com.my' OR x.name = 'New Straits Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.nst.com.my/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MY New Straits Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('New Straits Times', 'https://www.nst.com.my/', 'https://www.nst.com.my/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-04 [added by Claude 2026-11-03, Asia-South America 1]', 'nst.com.my', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'New Straits Times', 'https://www.nst.com.my/', 'active', 'en', 'nst.com.my', 'NEWSPAPER', 'new-straits-times', 'organisation', 'English-language Malaysian daily newspaper, Kuala Lumpur.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.nst.com.my/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié (rattachement au groupe Media Prima non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien malaisien de langue anglaise, Kuala Lumpur.', 'Actualité nationale malaisienne en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.nst.com.my/", "note": "Site officiel : New Straits Times", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MY New Straits Times', SQLERRM;
  END;
  -- MY: The Sun
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-sun-my')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MY' AND (x.domain = 'thesun.my' OR x.name = 'The Sun'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://thesun.my/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MY The Sun';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Sun', 'https://thesun.my/', 'https://thesun.my/rss', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-03, Asia-South America 1]', 'thesun.my', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Sun', 'https://thesun.my/', 'active', 'en', 'thesun.my', 'NEWSPAPER', 'the-sun-my', 'organisation', 'English-language Malaysian newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://thesun.my/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal malaisien de langue anglaise.', 'Actualité malaisienne et internationale en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://thesun.my/", "note": "Site officiel : The Sun", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MY The Sun', SQLERRM;
  END;
  -- MY: Malaysiakini
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'malaysiakini')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MY' AND (x.domain = 'malaysiakini.com' OR x.name = 'Malaysiakini'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.malaysiakini.com/rss/en/news.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MY Malaysiakini';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Malaysiakini', 'https://www.malaysiakini.com/', 'https://www.malaysiakini.com/rss/en/news.rss', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 11 items, 11 in 3 days, newest 2026-11-04 [added by Claude 2026-11-03, Asia-South America 1]', 'malaysiakini.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Malaysiakini', 'https://www.malaysiakini.com/', 'active', 'en', 'malaysiakini.com', 'ONLINE_NEWS', 'malaysiakini', 'organisation', 'Independent Malaysian online news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.malaysiakini.com/rss/en/news.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média malaisien indépendant en ligne.', 'Politique, gouvernance et société malaisiennes en anglais.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.malaysiakini.com/", "note": "Site officiel : Malaysiakini", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MY Malaysiakini', SQLERRM;
  END;
  -- MY: MalaysiaNow
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'malaysianow')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MY' AND (x.domain = 'malaysianow.com' OR x.name = 'MalaysiaNow'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.malaysianow.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MY MalaysiaNow';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('MalaysiaNow', 'https://www.malaysianow.com/', 'https://www.malaysianow.com/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 2 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'malaysianow.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'MalaysiaNow', 'https://www.malaysianow.com/', 'active', 'en', 'malaysianow.com', 'ONLINE_NEWS', 'malaysianow', 'organisation', 'Malaysian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.malaysianow.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information malaisien en ligne.', 'Actualité et analyses malaisiennes en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.malaysianow.com/", "note": "Site officiel : MalaysiaNow", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MY MalaysiaNow', SQLERRM;
  END;
  -- MY: CodeBlue
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'codeblue')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MY' AND (x.domain = 'codeblue.galencentre.org' OR x.name = 'CodeBlue'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://codeblue.galencentre.org/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MY CodeBlue';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('CodeBlue', 'https://codeblue.galencentre.org/', 'https://codeblue.galencentre.org/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'codeblue.galencentre.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'CodeBlue', 'https://codeblue.galencentre.org/', 'active', 'en', 'codeblue.galencentre.org', 'ONLINE_NEWS', 'codeblue', 'organisation', 'Malaysian health news outlet published by the Galen Centre for Health and Social Policy.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://codeblue.galencentre.org/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média associatif', 'Galen Centre for Health and Social Policy (non vérifié)', ARRAY['specialist']::text[], NULL,
        'Média malaisien d''information santé, publié par le Galen Centre for Health and Social Policy.', 'Santé publique et politiques de santé en Malaisie, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://codeblue.galencentre.org/", "note": "Site officiel : CodeBlue", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MY CodeBlue', SQLERRM;
  END;
  -- TL: Tatoli (Tetum)
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'tatoli-tetum')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TL' AND (x.domain = 'tatoli.tl' OR x.name = 'Tatoli (Tetum)'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.tatoli.tl/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TL Tatoli (Tetum)';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Tatoli (Tetum)', 'https://www.tatoli.tl/', 'https://www.tatoli.tl/feed/', 'rss', v_cid, 'tet', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 9 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Asia-South America 1]', 'tatoli.tl', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Tatoli (Tetum)', 'https://www.tatoli.tl/', 'active', 'tet', 'tatoli.tl', 'NEWS_AGENCY', 'tatoli-tetum', 'organisation', 'Tetum-language edition of Tatoli, the national news agency of Timor-Leste.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.tatoli.tl/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse publique', 'État du Timor-Leste', ARRAY['public_state']::text[], NULL,
        'Édition en tétoum de Tatoli, agence de presse nationale du Timor-Leste (l''édition anglaise est déjà suivie).', 'Actualité institutionnelle et nationale timoraise en tétoum.', 'medium', 'Agence publique ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://www.tatoli.tl/", "note": "Site officiel : Tatoli (Tetum)", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TL Tatoli (Tetum)', SQLERRM;
  END;
  -- BT: The Bhutan Live
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-bhutan-live')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BT' AND (x.domain = 'thebhutanlive.com' OR x.name = 'The Bhutan Live'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.thebhutanlive.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BT The Bhutan Live';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Bhutan Live', 'https://www.thebhutanlive.com/', 'https://www.thebhutanlive.com/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, 5 in 3 days, newest 2026-11-05 (items dated ~00:00); strict XML + Node fetch OK [added by Claude 2026-11-05, BT-LU top-up]', 'thebhutanlive.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Bhutan Live', 'https://www.thebhutanlive.com/', 'active', 'en', 'thebhutanlive.com', 'ONLINE_NEWS', 'the-bhutan-live', 'organisation', 'Bhutanese English-language news website.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.thebhutanlive.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information bhoutanais en anglais.', 'Actualité nationale (Gelephu Mindfulness City, éducation, économie), en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.thebhutanlive.com/", "note": "Site officiel : The Bhutan Live", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BT The Bhutan Live', SQLERRM;
  END;
  -- LU: RTL Today
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rtl-today')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LU' AND (x.domain = 'today.rtl.lu' OR x.name = 'RTL Today'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://today.rtl.lu/rss/headlines') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LU RTL Today';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('RTL Today', 'https://today.rtl.lu/', 'https://today.rtl.lu/rss/headlines', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (headlines) 16 items, 15 in 3 days, newest 2026-11-05; strict XML + Node fetch OK [added by Claude 2026-11-05, BT-LU top-up]', 'today.rtl.lu', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'RTL Today', 'https://today.rtl.lu/', 'active', 'en', 'today.rtl.lu', 'TV', 'rtl-today', 'organisation', 'English-language news site of RTL Luxembourg.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://today.rtl.lu/rss/headlines', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Groupe audiovisuel privé', 'RTL Group (CLT-UFA)', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information en anglais de RTL Luxembourg.', 'Actualité luxembourgeoise et européenne, en anglais.', 'medium', 'Marque RTL Luxembourg, groupe RTL ; actionnariat détaillé non vérifié pour ce profil.', '[{"url": "https://today.rtl.lu/", "note": "Site officiel : RTL Today", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LU RTL Today', SQLERRM;
  END;
  -- LU: Luxembourg Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'luxembourg-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LU' AND (x.domain = 'luxtimes.lu' OR x.name = 'Luxembourg Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.luxtimes.lu/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LU Luxembourg Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Luxembourg Times', 'https://www.luxtimes.lu/', 'https://www.luxtimes.lu/rss', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 50 items, all in 3 days, newest 2026-11-05; strict XML + Node fetch OK [added by Claude 2026-11-05, BT-LU top-up]', 'luxtimes.lu', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Luxembourg Times', 'https://www.luxtimes.lu/', 'active', 'en', 'luxtimes.lu', 'NEWSPAPER', 'luxembourg-times', 'organisation', 'English-language sister title of the Luxemburger Wort (Mediahuis Luxembourg).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.luxtimes.lu/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Mediahuis Luxembourg', ARRAY['commercial_generalist']::text[], NULL,
        'Titre en anglais du groupe du Luxemburger Wort (Mediahuis Luxembourg).', 'Actualité luxembourgeoise (économie, politique, société), en anglais.', 'medium', 'Appartenance au groupe Mediahuis Luxembourg (éditeur du Luxemburger Wort) indiquée publiquement ; non vérifiée en détail pour ce profil.', '[{"url": "https://www.luxtimes.lu/", "note": "Site officiel : Luxembourg Times", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LU Luxembourg Times', SQLERRM;
  END;
  -- KH: CamboJA News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'camboja-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KH' AND (x.domain = 'cambojanews.com' OR x.name = 'CamboJA News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://cambojanews.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KH CamboJA News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KH';
      IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'camboja-news' OR domain = 'cambojanews.com')
         OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://cambojanews.com/feed/') THEN
        RAISE EXCEPTION 'CamboJA News already present - nothing changed';
      END IF;
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('CamboJA News', 'https://cambojanews.com/', 'https://cambojanews.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (Cambodia had no live source); RSS 11 items, newest 2026-11-02 [added by Claude 2026-11-02, CamboJA News]',
        'cambojanews.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'CamboJA News', 'https://cambojanews.com/', 'active', 'en', 'cambojanews.com', 'ONLINE_NEWS', 'camboja-news', 'organisation',
        'English-language news site of the Cambodian Journalists Alliance Association (CamboJA), Phnom Penh.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://cambojanews.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Association de journalistes (organisation de la société civile)', 'Cambodian Journalists Alliance Association (CamboJA)',
        ARRAY['independent']::text[], NULL,
        'Site d''information de l''Association de l''alliance des journalistes cambodgiens (CamboJA), basée à Phnom Penh.',
        'Actualité nationale cambodgienne en anglais : enquêtes, reportages spéciaux, résumé hebdomadaire.',
        'medium',
        'Le site s''identifie comme publié par la Cambodian Journalists Alliance Association et se présente comme une source d''information « indépendante » ; financement et gouvernance non vérifiés pour ce profil.',
        '[{"url":"https://cambojanews.com/about/","note":"Mentions éditeur : Cambodian Journalists Alliance Association","category":"self_description","accessed_at":"2026-11-02"},{"url":"https://www.camboja.net/","note":"Site de l''association CamboJA","category":"self_description","accessed_at":"2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KH CamboJA News', SQLERRM;
  END;
  -- BB: CBC Barbados
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'cbc-barbados')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BB' AND (x.domain = 'cbc.bb' OR x.name = 'CBC Barbados'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.cbc.bb/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BB CBC Barbados';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BB';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('CBC Barbados', 'https://www.cbc.bb/', 'https://www.cbc.bb/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country down to one live source); RSS 11 items, newest 2026-11-02 [added by Claude 2026-11-02, Caribbean sources]', 'cbc.bb', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'CBC Barbados', 'https://www.cbc.bb/', 'active', 'en', 'cbc.bb', 'TV', 'cbc-barbados', 'organisation', 'Caribbean Broadcasting Corporation, the national broadcaster of Barbados.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.cbc.bb/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public (société d''État de la Barbade)', 'Caribbean Broadcasting Corporation (Gouvernement de la Barbade)', ARRAY['public_state']::text[], NULL,
        'Caribbean Broadcasting Corporation, radiodiffuseur national de la Barbade.', 'Actualité nationale barbadienne (santé, économie, politique) en anglais.', 'medium', 'Radiodiffuseur national de la Barbade ; propriété publique. Statut exact et gouvernance non vérifiés pour ce profil.', '[{"url": "https://www.cbc.bb/", "note": "Site officiel : Caribbean Broadcasting Corporation", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BB CBC Barbados', SQLERRM;
  END;
  -- BS: ZNS Bahamas
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'zns-bahamas')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BS' AND (x.domain = 'znsbahamas.com' OR x.name = 'ZNS Bahamas'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://znsbahamas.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BS ZNS Bahamas';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('ZNS Bahamas', 'https://znsbahamas.com/', 'https://znsbahamas.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country down to one live source); RSS 11 items, newest 2026-11-02 [added by Claude 2026-11-02, Caribbean sources]', 'znsbahamas.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'ZNS Bahamas', 'https://znsbahamas.com/', 'active', 'en', 'znsbahamas.com', 'TV', 'zns-bahamas', 'organisation', 'Broadcasting Corporation of The Bahamas (ZNS), the national broadcaster.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://znsbahamas.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public (société d''État des Bahamas)', 'Broadcasting Corporation of The Bahamas (Gouvernement des Bahamas)', ARRAY['public_state']::text[], NULL,
        'ZNS, radiodiffuseur national des Bahamas (Broadcasting Corporation of The Bahamas).', 'Actualité gouvernementale et nationale bahaméenne en anglais (publie notamment les communiqués du Premier ministre).', 'medium', 'Radiodiffuseur national ; publie des communiqués officiels du gouvernement. Gouvernance non vérifiée pour ce profil.', '[{"url": "https://znsbahamas.com/", "note": "Site officiel : ZNS Bahamas", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BS ZNS Bahamas', SQLERRM;
  END;
  -- CI: Le Point Sur
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'le-point-sur')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CI' AND (x.domain = 'lepointsur.com' OR x.name = 'Le Point Sur'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.lepointsur.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CI Le Point Sur';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CI';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Le Point Sur', 'https://www.lepointsur.com/', 'https://www.lepointsur.com/feed', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, 17 in 3 days, newest 2026-11-04 [added by Claude 2026-11-05, CI Le Point Sur]', 'lepointsur.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Le Point Sur', 'https://www.lepointsur.com/', 'active', 'fr', 'lepointsur.com', 'ONLINE_NEWS', 'le-point-sur', 'organisation', 'Ivorian online general news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.lepointsur.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal numérique ivoirien d''informations générales.', 'Actualité ivoirienne (politique, justice, économie, société, culture, sport) en français.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.lepointsur.com/", "note": "Site officiel : Le Point Sur", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CI Le Point Sur', SQLERRM;
  END;
  -- BY: Zerkalo
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'zerkalo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BY' AND (x.domain = 'news.zerkalo.io' OR x.name = 'Zerkalo'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://news.zerkalo.io/rss/all.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BY Zerkalo';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Zerkalo', 'https://news.zerkalo.io/', 'https://news.zerkalo.io/rss/all.rss', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 101 items, 101 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'news.zerkalo.io', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Zerkalo', 'https://news.zerkalo.io/', 'active', 'ru', 'news.zerkalo.io', 'ONLINE_NEWS', 'zerkalo', 'organisation', 'Independent Belarusian news outlet working from exile, successor to TUT.by.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://news.zerkalo.io/rss/all.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média biélorusse indépendant travaillant depuis l''exil, issu de l''équipe de TUT.by.', 'Actualité biélorusse, société et politique, en russe.', 'low', 'Se présente comme média indépendant travaillant depuis l''exil ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://news.zerkalo.io/", "note": "Site officiel : Zerkalo", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BY Zerkalo', SQLERRM;
  END;
  -- BY: Reform.news
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'reform-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BY' AND (x.domain = 'reform.news' OR x.name = 'Reform.news'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://reform.news/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BY Reform.news';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Reform.news', 'https://reform.news/', 'https://reform.news/feed', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'reform.news', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Reform.news', 'https://reform.news/', 'active', 'ru', 'reform.news', 'ONLINE_NEWS', 'reform-news', 'organisation', 'Independent Belarusian news outlet working from exile.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://reform.news/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média biélorusse indépendant travaillant depuis l''exil.', 'Actualité biélorusse en russe.', 'low', 'Se présente comme média indépendant travaillant depuis l''exil ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://reform.news/", "note": "Site officiel : Reform.news", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BY Reform.news', SQLERRM;
  END;
  -- UA: Ukrinform
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ukrinform')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'UA' AND (x.domain = 'ukrinform.net' OR x.name = 'Ukrinform'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ukrinform.net/rss/block-lastnews') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'UA Ukrinform';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'UA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Ukrinform', 'https://www.ukrinform.net/', 'https://www.ukrinform.net/rss/block-lastnews', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'ukrinform.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Ukrinform', 'https://www.ukrinform.net/', 'active', 'en', 'ukrinform.net', 'NEWS_AGENCY', 'ukrinform', 'organisation', 'National news agency of Ukraine (English edition).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ukrinform.net/rss/block-lastnews', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse publique', 'État ukrainien', ARRAY['public_state']::text[], NULL,
        'Ukrinform, agence de presse nationale de l''Ukraine (édition anglaise).', 'Guerre, politique, économie et actualité ukrainiennes en anglais.', 'medium', 'Agence publique ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://www.ukrinform.net/", "note": "Site officiel : Ukrinform", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'UA Ukrinform', SQLERRM;
  END;
  -- UA: UNIAN
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'unian')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'UA' AND (x.domain = 'unian.net' OR x.name = 'UNIAN'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.unian.net/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'UA UNIAN';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'UA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('UNIAN', 'https://www.unian.net/', 'https://www.unian.net/rss', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'unian.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'UNIAN', 'https://www.unian.net/', 'active', 'ru', 'unian.net', 'NEWS_AGENCY', 'unian', 'organisation', 'Ukrainian independent news agency (Russian-language feed).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.unian.net/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse privée', 'Non vérifié (groupe 1+1 Media, non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Agence d''information ukrainienne UNIAN.', 'Actualité ukrainienne et internationale (fil en russe).', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.unian.net/", "note": "Site officiel : UNIAN", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'UA UNIAN', SQLERRM;
  END;
  -- AF: Amu TV
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'amu-tv')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AF' AND (x.domain = 'amu.tv' OR x.name = 'Amu TV'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://amu.tv/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AF Amu TV';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AF';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Amu TV', 'https://amu.tv/', 'https://amu.tv/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'amu.tv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Amu TV', 'https://amu.tv/', 'active', 'en', 'amu.tv', 'TV', 'amu-tv', 'organisation', 'Afghan news outlet working from exile.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://amu.tv/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média afghan travaillant depuis l''exil.', 'Actualité afghane sous le régime taliban, en anglais.', 'low', 'Se présente comme média indépendant travaillant depuis l''exil ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://amu.tv/", "note": "Site officiel : Amu TV", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AF Amu TV', SQLERRM;
  END;
  -- AF: Etilaat Roz
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'etilaat-roz')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AF' AND (x.domain = 'etilaatroz.com' OR x.name = 'Etilaat Roz'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.etilaatroz.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AF Etilaat Roz';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AF';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Etilaat Roz', 'https://www.etilaatroz.com/', 'https://www.etilaatroz.com/feed/', 'rss', v_cid, 'fa', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 20 items, 20 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'etilaatroz.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Etilaat Roz', 'https://www.etilaatroz.com/', 'active', 'fa', 'etilaatroz.com', 'NEWSPAPER', 'etilaat-roz', 'organisation', 'Afghan daily newspaper, now working from exile.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.etilaatroz.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Quotidien afghan, aujourd''hui publié depuis l''exil.', 'Actualité afghane et internationale en persan (dari).', 'low', 'Se présente comme média indépendant travaillant depuis l''exil ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.etilaatroz.com/", "note": "Site officiel : Etilaat Roz", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AF Etilaat Roz', SQLERRM;
  END;
  -- MV: Dhauru
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'dhauru')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MV' AND (x.domain = 'dhauru.com' OR x.name = 'Dhauru'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://dhauru.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MV Dhauru';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MV';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Dhauru', 'https://dhauru.com/', 'https://dhauru.com/feed', 'rss', v_cid, 'dv', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 51 items, 45 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'dhauru.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Dhauru', 'https://dhauru.com/', 'active', 'dv', 'dhauru.com', 'ONLINE_NEWS', 'dhauru', 'organisation', 'Maldivian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://dhauru.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information maldivien en ligne.', 'Actualité maldivienne en dhivehi (écrit en alphabet latin).', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://dhauru.com/", "note": "Site officiel : Dhauru", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MV Dhauru', SQLERRM;
  END;
  -- KG: Kabar
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kabar')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KG' AND (x.domain = 'kabar.kg' OR x.name = 'Kabar'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://kabar.kg/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KG Kabar';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kabar', 'https://kabar.kg/', 'https://kabar.kg/feed/', 'rss', v_cid, 'ky', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'kabar.kg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kabar', 'https://kabar.kg/', 'active', 'ky', 'kabar.kg', 'NEWS_AGENCY', 'kabar', 'organisation', 'National news agency of Kyrgyzstan.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://kabar.kg/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse publique', 'État kirghize', ARRAY['public_state']::text[], NULL,
        'Kabar, agence de presse nationale du Kirghizistan.', 'Actualité institutionnelle et nationale kirghize en kirghize.', 'medium', 'Agence publique ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://kabar.kg/", "note": "Site officiel : Kabar", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KG Kabar', SQLERRM;
  END;
  -- KG: Economist.kg
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'economist-kg')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KG' AND (x.domain = 'economist.kg' OR x.name = 'Economist.kg'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://economist.kg/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KG Economist.kg';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Economist.kg', 'https://economist.kg/', 'https://economist.kg/feed/', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'economist.kg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Economist.kg', 'https://economist.kg/', 'active', 'ru', 'economist.kg', 'ONLINE_NEWS', 'economist-kg', 'organisation', 'Kyrgyz business and economics news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://economist.kg/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Site d''information économique kirghize.', 'Économie, finances et énergie au Kirghizistan, en russe.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://economist.kg/", "note": "Site officiel : Economist.kg", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KG Economist.kg', SQLERRM;
  END;
  -- AZ: Minval
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'minval')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AZ' AND (x.domain = 'minval.az' OR x.name = 'Minval'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://minval.az/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AZ Minval';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Minval', 'https://minval.az/', 'https://minval.az/rss', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 23 items, 23 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'minval.az', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Minval', 'https://minval.az/', 'active', 'ru', 'minval.az', 'ONLINE_NEWS', 'minval', 'organisation', 'Azerbaijani Russian-language news and politics site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://minval.az/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d''information et d''analyse politique azerbaïdjanais de langue russe.', 'Politique azerbaïdjanaise, régionale et internationale en russe.', 'low', 'Alignement politique et propriétaire non établis pour ce profil.', '[{"url": "https://minval.az/", "note": "Site officiel : Minval", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AZ Minval', SQLERRM;
  END;
  -- NP: Nepali Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'nepali-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NP' AND (x.domain = 'nepalitimes.com' OR x.name = 'Nepali Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.nepalitimes.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NP Nepali Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NP';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Nepali Times', 'https://www.nepalitimes.com/', 'https://www.nepalitimes.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 30 items, 4 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'nepalitimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Nepali Times', 'https://www.nepalitimes.com/', 'active', 'en', 'nepalitimes.com', 'NEWSPAPER', 'nepali-times', 'organisation', 'English-language weekly newspaper, Kathmandu.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.nepalitimes.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Hebdomadaire népalais de langue anglaise, Katmandou.', 'Politique, société et environnement népalais en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.nepalitimes.com/", "note": "Site officiel : Nepali Times", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NP Nepali Times', SQLERRM;
  END;
  -- NP: Khabarhub
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'khabarhub')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NP' AND (x.domain = 'english.khabarhub.com' OR x.name = 'Khabarhub'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://english.khabarhub.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NP Khabarhub';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NP';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Khabarhub', 'https://english.khabarhub.com/', 'https://english.khabarhub.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 12 items, 12 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'english.khabarhub.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Khabarhub', 'https://english.khabarhub.com/', 'active', 'en', 'english.khabarhub.com', 'ONLINE_NEWS', 'khabarhub', 'organisation', 'Nepali online news site (English edition).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://english.khabarhub.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information népalais (édition anglaise).', 'Actualité népalaise en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://english.khabarhub.com/", "note": "Site officiel : Khabarhub", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NP Khabarhub', SQLERRM;
  END;
  -- KZ: Tengrinews
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'tengrinews')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KZ' AND (x.domain = 'tengrinews.kz' OR x.name = 'Tengrinews'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://tengrinews.kz/news.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KZ Tengrinews';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Tengrinews', 'https://tengrinews.kz/', 'https://tengrinews.kz/news.rss', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 105 items, 103 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'tengrinews.kz', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Tengrinews', 'https://tengrinews.kz/', 'active', 'ru', 'tengrinews.kz', 'ONLINE_NEWS', 'tengrinews', 'organisation', 'Major Kazakh news portal.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://tengrinews.kz/news.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Grand portail d''information kazakh.', 'Actualité kazakhe et internationale en russe.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://tengrinews.kz/", "note": "Site officiel : Tengrinews", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KZ Tengrinews', SQLERRM;
  END;
  -- KZ: Kursiv
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kursiv-kz')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KZ' AND (x.domain = 'kz.kursiv.media' OR x.name = 'Kursiv'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://kz.kursiv.media/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KZ Kursiv';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kursiv', 'https://kz.kursiv.media/', 'https://kz.kursiv.media/feed/', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'kz.kursiv.media', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kursiv', 'https://kz.kursiv.media/', 'active', 'ru', 'kz.kursiv.media', 'ONLINE_NEWS', 'kursiv-kz', 'organisation', 'Kazakh business news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://kz.kursiv.media/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Média kazakh d''information économique.', 'Économie, finances et entreprises au Kazakhstan, en russe.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://kz.kursiv.media/", "note": "Site officiel : Kursiv", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KZ Kursiv', SQLERRM;
  END;
  -- UZ: Kun.uz
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kun-uz')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'UZ' AND (x.domain = 'kun.uz' OR x.name = 'Kun.uz'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://kun.uz/news/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'UZ Kun.uz';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'UZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kun.uz', 'https://kun.uz/', 'https://kun.uz/news/rss', 'rss', v_cid, 'uz', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 15 items, 15 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'kun.uz', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kun.uz', 'https://kun.uz/', 'active', 'uz', 'kun.uz', 'ONLINE_NEWS', 'kun-uz', 'organisation', 'Major Uzbek news portal.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://kun.uz/news/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Grand portail d''information ouzbek.', 'Actualité ouzbèke et internationale en ouzbek.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://kun.uz/", "note": "Site officiel : Kun.uz", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'UZ Kun.uz', SQLERRM;
  END;
  -- UZ: Daryo
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'daryo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'UZ' AND (x.domain = 'daryo.uz' OR x.name = 'Daryo'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://daryo.uz/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'UZ Daryo';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'UZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Daryo', 'https://daryo.uz/', 'https://daryo.uz/feed', 'rss', v_cid, 'uz', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'daryo.uz', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Daryo', 'https://daryo.uz/', 'active', 'uz', 'daryo.uz', 'ONLINE_NEWS', 'daryo', 'organisation', 'Major Uzbek news portal.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://daryo.uz/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Grand portail d''information ouzbek.', 'Actualité ouzbèke et internationale en ouzbek.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://daryo.uz/", "note": "Site officiel : Daryo", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'UZ Daryo', SQLERRM;
  END;
  -- AM: Hetq
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'hetq')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AM' AND (x.domain = 'hetq.am' OR x.name = 'Hetq'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://hetq.am/en/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AM Hetq';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Hetq', 'https://hetq.am/', 'https://hetq.am/en/rss', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 51 items, 15 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'hetq.am', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Hetq', 'https://hetq.am/', 'active', 'en', 'hetq.am', 'ONLINE_NEWS', 'hetq', 'organisation', 'Armenian investigative news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://hetq.am/en/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média associatif', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média d''investigation arménien.', 'Enquêtes, corruption et société arméniennes en anglais.', 'low', 'Se présente comme média d''investigation indépendant ; financement non vérifié pour ce profil.', '[{"url": "https://hetq.am/", "note": "Site officiel : Hetq", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AM Hetq', SQLERRM;
  END;
  -- GE: JAMnews
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'jamnews')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GE' AND (x.domain = 'jam-news.net' OR x.name = 'JAMnews'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://jam-news.net/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GE JAMnews';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('JAMnews', 'https://jam-news.net/', 'https://jam-news.net/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'jam-news.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'JAMnews', 'https://jam-news.net/', 'active', 'en', 'jam-news.net', 'ONLINE_NEWS', 'jamnews', 'organisation', 'Caucasus regional news outlet based in Tbilisi.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://jam-news.net/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média régional du Caucase basé à Tbilissi.', 'Actualité de Géorgie, Arménie et Azerbaïdjan en anglais.', 'low', 'Se présente comme média indépendant ; financement non vérifié pour ce profil.', '[{"url": "https://jam-news.net/", "note": "Site officiel : JAMnews", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GE JAMnews', SQLERRM;
  END;
  -- CA: The Globe and Mail
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-globe-and-mail')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CA' AND (x.domain = 'theglobeandmail.com' OR x.name = 'The Globe and Mail'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.theglobeandmail.com/arc/outboundfeeds/rss/category/canada/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CA The Globe and Mail';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Globe and Mail', 'https://www.theglobeandmail.com/', 'https://www.theglobeandmail.com/arc/outboundfeeds/rss/category/canada/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 100 items, 41 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'theglobeandmail.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Globe and Mail', 'https://www.theglobeandmail.com/', 'active', 'en', 'theglobeandmail.com', 'NEWSPAPER', 'the-globe-and-mail', 'organisation', 'Canadian national daily newspaper, Toronto.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.theglobeandmail.com/arc/outboundfeeds/rss/category/canada/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Woodbridge Company (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national canadien, Toronto.', 'Actualité canadienne en anglais (fil Canada).', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.theglobeandmail.com/", "note": "Site officiel : The Globe and Mail", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CA The Globe and Mail', SQLERRM;
  END;
  -- CA: Le Devoir
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'le-devoir')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CA' AND (x.domain = 'ledevoir.com' OR x.name = 'Le Devoir'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ledevoir.com/rss/manchettes.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CA Le Devoir';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Le Devoir', 'https://www.ledevoir.com/', 'https://www.ledevoir.com/rss/manchettes.xml', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 36 items, 36 in 3 days, newest 2026-11-03 [added by Claude 2026-11-04, Eurasia-Canada 1]', 'ledevoir.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Le Devoir', 'https://www.ledevoir.com/', 'active', 'fr', 'ledevoir.com', 'NEWSPAPER', 'le-devoir', 'organisation', 'Montreal French-language daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ledevoir.com/rss/manchettes.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Quotidien montréalais de langue française.', 'Actualité québécoise, canadienne et internationale en français.', 'low', 'Se présente comme quotidien indépendant ; structure de propriété non vérifiée pour ce profil.', '[{"url": "https://www.ledevoir.com/", "note": "Site officiel : Le Devoir", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CA Le Devoir', SQLERRM;
  END;
  -- SA: Asharq Al-Awsat
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'asharq-al-awsat')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SA' AND (x.domain = 'aawsat.com' OR x.name = 'Asharq Al-Awsat'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://aawsat.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SA Asharq Al-Awsat';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Asharq Al-Awsat', 'https://aawsat.com/', 'https://aawsat.com/feed', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 300 items, 300 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'aawsat.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Asharq Al-Awsat', 'https://aawsat.com/', 'active', 'ar', 'aawsat.com', 'NEWSPAPER', 'asharq-al-awsat', 'organisation', 'Pan-Arab daily newspaper, Saudi-owned (SRMG), published from London.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://aawsat.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Saudi Research and Media Group (SRMG)', ARRAY['government_aligned']::text[], NULL,
        'Quotidien panarabe publié à Londres, propriété du groupe saoudien SRMG.', 'Actualité arabe et internationale en arabe, ligne proche des positions saoudiennes.', 'medium', 'Propriété du groupe SRMG, proche du pouvoir saoudien ; alignement à revoir.', '[{"url": "https://aawsat.com/", "note": "Site officiel : Asharq Al-Awsat", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SA Asharq Al-Awsat', SQLERRM;
  END;
  -- SA: Asharq Al-Awsat English
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'asharq-al-awsat-english')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SA' AND (x.domain = 'english.aawsat.com' OR x.name = 'Asharq Al-Awsat English'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://english.aawsat.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SA Asharq Al-Awsat English';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Asharq Al-Awsat English', 'https://english.aawsat.com/', 'https://english.aawsat.com/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 300 items, 191 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'english.aawsat.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Asharq Al-Awsat English', 'https://english.aawsat.com/', 'active', 'en', 'english.aawsat.com', 'NEWSPAPER', 'asharq-al-awsat-english', 'organisation', 'English-language site of Asharq Al-Awsat.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://english.aawsat.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Saudi Research and Media Group (SRMG)', ARRAY['government_aligned']::text[], NULL,
        'Site anglophone d''Asharq Al-Awsat (groupe saoudien SRMG).', 'Actualité arabe et internationale en anglais.', 'medium', 'Propriété du groupe SRMG, proche du pouvoir saoudien ; alignement à revoir.', '[{"url": "https://english.aawsat.com/", "note": "Site officiel : Asharq Al-Awsat English", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SA Asharq Al-Awsat English', SQLERRM;
  END;
  -- YE: Aden Al-Ghad
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'aden-al-ghad')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'YE' AND (x.domain = 'adengad.net' OR x.name = 'Aden Al-Ghad'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.adengad.net/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'YE Aden Al-Ghad';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'YE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Aden Al-Ghad', 'https://www.adengad.net/', 'https://www.adengad.net/feed', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 25 items, 25 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'adengad.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Aden Al-Ghad', 'https://www.adengad.net/', 'active', 'ar', 'adengad.net', 'NEWSPAPER', 'aden-al-ghad', 'organisation', 'Yemeni daily newspaper and news site based in Aden.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.adengad.net/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Quotidien et site d''information yéménite basé à Aden.', 'Actualité du sud du Yémen et nationale en arabe.', 'low', 'Alignement politique et propriétaire non établis pour ce profil.', '[{"url": "https://www.adengad.net/", "note": "Site officiel : Aden Al-Ghad", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'YE Aden Al-Ghad', SQLERRM;
  END;
  -- IL: Globes
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'globes')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IL' AND (x.domain = 'globes.co.il' OR x.name = 'Globes'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.globes.co.il/webservice/rss/rssfeeder.asmx/FeederNode?iID=1725') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IL Globes';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Globes', 'https://www.globes.co.il/', 'https://www.globes.co.il/webservice/rss/rssfeeder.asmx/FeederNode?iID=1725', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 93 items, 21 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'globes.co.il', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Globes', 'https://www.globes.co.il/', 'active', 'en', 'globes.co.il', 'NEWSPAPER', 'globes', 'organisation', 'Israeli business daily (English edition).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.globes.co.il/webservice/rss/rssfeeder.asmx/FeederNode?iID=1725', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Quotidien économique israélien (édition anglaise).', 'Économie, technologie et marchés israéliens en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.globes.co.il/", "note": "Site officiel : Globes", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IL Globes', SQLERRM;
  END;
  -- LU: Reporter.lu
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'reporter-lu')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LU' AND (x.domain = 'reporter.lu' OR x.name = 'Reporter.lu'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.reporter.lu/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LU Reporter.lu';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Reporter.lu', 'https://www.reporter.lu/', 'https://www.reporter.lu/feed', 'rss', v_cid, 'de', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 3 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'reporter.lu', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Reporter.lu', 'https://www.reporter.lu/', 'active', 'de', 'reporter.lu', 'ONLINE_NEWS', 'reporter-lu', 'organisation', 'Independent Luxembourg investigative news magazine.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.reporter.lu/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Magazine d''investigation luxembourgeois indépendant en ligne.', 'Enquêtes, politique et société luxembourgeoises en allemand et en français.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.reporter.lu/", "note": "Site officiel : Reporter.lu", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LU Reporter.lu', SQLERRM;
  END;
  -- DK: Berlingske
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'berlingske')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DK' AND (x.domain = 'berlingske.dk' OR x.name = 'Berlingske'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.berlingske.dk/content/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DK Berlingske';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Berlingske', 'https://www.berlingske.dk/', 'https://www.berlingske.dk/content/rss', 'rss', v_cid, 'da', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'berlingske.dk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Berlingske', 'https://www.berlingske.dk/', 'active', 'da', 'berlingske.dk', 'NEWSPAPER', 'berlingske', 'organisation', 'Danish national daily newspaper, Copenhagen.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.berlingske.dk/content/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national danois, Copenhague.', 'Actualité danoise et internationale en danois.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.berlingske.dk/", "note": "Site officiel : Berlingske", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DK Berlingske', SQLERRM;
  END;
  -- DK: Altinget
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'altinget')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DK' AND (x.domain = 'altinget.dk' OR x.name = 'Altinget'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.altinget.dk/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DK Altinget';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Altinget', 'https://www.altinget.dk/', 'https://www.altinget.dk/rss', 'rss', v_cid, 'da', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 16 items, 13 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'altinget.dk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Altinget', 'https://www.altinget.dk/', 'active', 'da', 'altinget.dk', 'ONLINE_NEWS', 'altinget', 'organisation', 'Danish political news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.altinget.dk/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Média danois d''information politique.', 'Politique danoise et débats de fond en danois.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.altinget.dk/", "note": "Site officiel : Altinget", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DK Altinget', SQLERRM;
  END;
  -- EE: Äripäev
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'aripaev')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'EE' AND (x.domain = 'aripaev.ee' OR x.name = 'Äripäev'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.aripaev.ee/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'EE Äripäev';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'EE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Äripäev', 'https://www.aripaev.ee/', 'https://www.aripaev.ee/rss', 'rss', v_cid, 'et', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 25 items, 25 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'aripaev.ee', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Äripäev', 'https://www.aripaev.ee/', 'active', 'et', 'aripaev.ee', 'NEWSPAPER', 'aripaev', 'organisation', 'Estonian business daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.aripaev.ee/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'AS Äripäev', ARRAY['specialist']::text[], NULL,
        'Quotidien économique estonien.', 'Économie, entreprises et énergie en Estonie, en estonien.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.aripaev.ee/", "note": "Site officiel : Äripäev", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'EE Äripäev', SQLERRM;
  END;
  -- MK: Plusinfo
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'plusinfo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MK' AND (x.domain = 'plusinfo.mk' OR x.name = 'Plusinfo'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.plusinfo.mk/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MK Plusinfo';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Plusinfo', 'https://www.plusinfo.mk/', 'https://www.plusinfo.mk/rss', 'rss', v_cid, 'mk', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'plusinfo.mk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Plusinfo', 'https://www.plusinfo.mk/', 'active', 'mk', 'plusinfo.mk', 'ONLINE_NEWS', 'plusinfo', 'organisation', 'Macedonian online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.plusinfo.mk/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information macédonien en ligne.', 'Actualité macédonienne en macédonien.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.plusinfo.mk/", "note": "Site officiel : Plusinfo", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MK Plusinfo', SQLERRM;
  END;
  -- MK: Radio MOF
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-mof')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MK' AND (x.domain = 'radiomof.mk' OR x.name = 'Radio MOF'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.radiomof.mk/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MK Radio MOF';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio MOF', 'https://www.radiomof.mk/', 'https://www.radiomof.mk/feed/', 'rss', v_cid, 'mk', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'radiomof.mk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio MOF', 'https://www.radiomof.mk/', 'active', 'mk', 'radiomof.mk', 'ONLINE_NEWS', 'radio-mof', 'organisation', 'Independent Macedonian online radio and news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.radiomof.mk/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Radio en ligne et média d''information macédonien indépendant.', 'Société, culture et politique macédoniennes en macédonien.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.radiomof.mk/", "note": "Site officiel : Radio MOF", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MK Radio MOF', SQLERRM;
  END;
  -- MT: The Shift
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-shift-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MT' AND (x.domain = 'theshiftnews.com' OR x.name = 'The Shift'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://theshiftnews.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MT The Shift';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Shift', 'https://theshiftnews.com/', 'https://theshiftnews.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'theshiftnews.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Shift', 'https://theshiftnews.com/', 'active', 'en', 'theshiftnews.com', 'ONLINE_NEWS', 'the-shift-news', 'organisation', 'Independent Maltese investigative news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://theshiftnews.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média d''investigation maltais indépendant.', 'Corruption, gouvernance et justice à Malte, en anglais.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://theshiftnews.com/", "note": "Site officiel : The Shift", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MT The Shift', SQLERRM;
  END;
  -- DE: Frankfurter Allgemeine Zeitung
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'faz')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DE' AND (x.domain = 'faz.net' OR x.name = 'Frankfurter Allgemeine Zeitung'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.faz.net/rss/aktuell/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DE Frankfurter Allgemeine Zeitung';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Frankfurter Allgemeine Zeitung', 'https://www.faz.net/', 'https://www.faz.net/rss/aktuell/', 'rss', v_cid, 'de', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 163 items, 103 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'faz.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Frankfurter Allgemeine Zeitung', 'https://www.faz.net/', 'active', 'de', 'faz.net', 'NEWSPAPER', 'faz', 'organisation', 'German national daily newspaper, Frankfurt.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.faz.net/rss/aktuell/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'FAZIT-Stiftung (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national allemand, Francfort.', 'Actualité allemande et internationale en allemand.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.faz.net/", "note": "Site officiel : Frankfurter Allgemeine Zeitung", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DE Frankfurter Allgemeine Zeitung', SQLERRM;
  END;
  -- AT: Die Presse
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'die-presse')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AT' AND (x.domain = 'diepresse.com' OR x.name = 'Die Presse'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.diepresse.com/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AT Die Presse';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Die Presse', 'https://www.diepresse.com/', 'https://www.diepresse.com/rss', 'rss', v_cid, 'de', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 78 items, 65 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'diepresse.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Die Presse', 'https://www.diepresse.com/', 'active', 'de', 'diepresse.com', 'NEWSPAPER', 'die-presse', 'organisation', 'Austrian national daily newspaper, Vienna.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.diepresse.com/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national autrichien, Vienne.', 'Actualité autrichienne et internationale en allemand.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.diepresse.com/", "note": "Site officiel : Die Presse", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AT Die Presse', SQLERRM;
  END;
  -- AT: Kurier
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kurier')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AT' AND (x.domain = 'kurier.at' OR x.name = 'Kurier'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://kurier.at/xml/rssd') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AT Kurier';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kurier', 'https://kurier.at/', 'https://kurier.at/xml/rssd', 'rss', v_cid, 'de', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 21 items, 21 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'kurier.at', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kurier', 'https://kurier.at/', 'active', 'de', 'kurier.at', 'NEWSPAPER', 'kurier', 'organisation', 'Austrian national daily newspaper, Vienna.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://kurier.at/xml/rssd', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national autrichien, Vienne.', 'Actualité autrichienne et internationale en allemand.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://kurier.at/", "note": "Site officiel : Kurier", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AT Kurier', SQLERRM;
  END;
  -- CH: RTS Info
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rts-info')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CH' AND (x.domain = 'rts.ch' OR x.name = 'RTS Info'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.rts.ch/info/?format=rss/news') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CH RTS Info';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('RTS Info', 'https://www.rts.ch/', 'https://www.rts.ch/info/?format=rss/news', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 26 items, 26 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'rts.ch', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'RTS Info', 'https://www.rts.ch/', 'active', 'fr', 'rts.ch', 'TV', 'rts-info', 'organisation', 'Radio Télévision Suisse, French-language public broadcaster.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.rts.ch/info/?format=rss/news', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'SRG SSR', ARRAY['public_state']::text[], NULL,
        'Radio Télévision Suisse (RTS), radiodiffuseur public de Suisse romande (SSR).', 'Actualité suisse et internationale en français.', 'medium', 'Radiodiffuseur public ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://www.rts.ch/", "note": "Site officiel : RTS Info", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CH RTS Info', SQLERRM;
  END;
  -- SE: Expressen
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'expressen')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SE' AND (x.domain = 'expressen.se' OR x.name = 'Expressen'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.expressen.se/rss/nyheter') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SE Expressen';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Expressen', 'https://www.expressen.se/', 'https://www.expressen.se/rss/nyheter', 'rss', v_cid, 'sv', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 20 items, 20 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'expressen.se', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Expressen', 'https://www.expressen.se/', 'active', 'sv', 'expressen.se', 'NEWSPAPER', 'expressen', 'organisation', 'Swedish national daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.expressen.se/rss/nyheter', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Bonnier (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national suédois.', 'Actualité suédoise et internationale en suédois.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.expressen.se/", "note": "Site officiel : Expressen", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SE Expressen', SQLERRM;
  END;
  -- IE: The Irish Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-irish-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IE' AND (x.domain = 'irishtimes.com' OR x.name = 'The Irish Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.irishtimes.com/arc/outboundfeeds/feed-irish-news/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IE The Irish Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Irish Times', 'https://www.irishtimes.com/', 'https://www.irishtimes.com/arc/outboundfeeds/feed-irish-news/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 100 items, 80 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'irishtimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Irish Times', 'https://www.irishtimes.com/', 'active', 'en', 'irishtimes.com', 'NEWSPAPER', 'the-irish-times', 'organisation', 'Irish national daily newspaper, Dublin.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.irishtimes.com/arc/outboundfeeds/feed-irish-news/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'The Irish Times Trust (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national irlandais, Dublin.', 'Actualité irlandaise en anglais (fil Irlande).', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.irishtimes.com/", "note": "Site officiel : The Irish Times", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IE The Irish Times', SQLERRM;
  END;
  -- CZ: Seznam Zprávy
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'seznam-zpravy')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CZ' AND (x.domain = 'seznamzpravy.cz' OR x.name = 'Seznam Zprávy'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.seznamzpravy.cz/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CZ Seznam Zprávy';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Seznam Zprávy', 'https://www.seznamzpravy.cz/', 'https://www.seznamzpravy.cz/rss', 'rss', v_cid, 'cs', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'seznamzpravy.cz', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Seznam Zprávy', 'https://www.seznamzpravy.cz/', 'active', 'cs', 'seznamzpravy.cz', 'ONLINE_NEWS', 'seznam-zpravy', 'organisation', 'Czech online news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.seznamzpravy.cz/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Seznam.cz (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Média d''information tchèque en ligne.', 'Actualité tchèque et internationale en tchèque.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.seznamzpravy.cz/", "note": "Site officiel : Seznam Zprávy", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CZ Seznam Zprávy', SQLERRM;
  END;
  -- CZ: Deník N
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'denik-n')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CZ' AND (x.domain = 'denikn.cz' OR x.name = 'Deník N'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.denikn.cz/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CZ Deník N';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Deník N', 'https://denikn.cz/', 'https://www.denikn.cz/feed/', 'rss', v_cid, 'cs', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 40 items, 40 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'denikn.cz', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Deník N', 'https://denikn.cz/', 'active', 'cs', 'denikn.cz', 'NEWSPAPER', 'denik-n', 'organisation', 'Independent Czech daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.denikn.cz/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Quotidien tchèque indépendant.', 'Politique, société et international en tchèque.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://denikn.cz/", "note": "Site officiel : Deník N", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CZ Deník N', SQLERRM;
  END;
  -- SK: Pravda
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'pravda-sk')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SK' AND (x.domain = 'pravda.sk' OR x.name = 'Pravda'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.pravda.sk/rss/xml/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SK Pravda';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Pravda', 'https://www.pravda.sk/', 'https://www.pravda.sk/rss/xml/', 'rss', v_cid, 'sk', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 21 items, 21 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'pravda.sk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Pravda', 'https://www.pravda.sk/', 'active', 'sk', 'pravda.sk', 'NEWSPAPER', 'pravda-sk', 'organisation', 'Slovak national daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.pravda.sk/rss/xml/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national slovaque.', 'Actualité slovaque et internationale en slovaque.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.pravda.sk/", "note": "Site officiel : Pravda", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SK Pravda', SQLERRM;
  END;
  -- SK: TERAZ (TASR)
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'teraz-tasr')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SK' AND (x.domain = 'teraz.sk' OR x.name = 'TERAZ (TASR)'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.teraz.sk/rss/vsetky-spravy.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SK TERAZ (TASR)';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('TERAZ (TASR)', 'https://www.teraz.sk/', 'https://www.teraz.sk/rss/vsetky-spravy.rss', 'rss', v_cid, 'sk', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 15 items, 15 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'teraz.sk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'TERAZ (TASR)', 'https://www.teraz.sk/', 'active', 'sk', 'teraz.sk', 'NEWS_AGENCY', 'teraz-tasr', 'organisation', 'News site of TASR, the Slovak national news agency.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.teraz.sk/rss/vsetky-spravy.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse publique', 'TASR (État slovaque)', ARRAY['public_state']::text[], NULL,
        'Site d''information de la TASR, agence de presse nationale slovaque.', 'Actualité institutionnelle et nationale slovaque en slovaque.', 'medium', 'Agence publique ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://www.teraz.sk/", "note": "Site officiel : TERAZ (TASR)", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SK TERAZ (TASR)', SQLERRM;
  END;
  -- CY: Philenews
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'philenews')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CY' AND (x.domain = 'philenews.com' OR x.name = 'Philenews'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.philenews.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CY Philenews';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Philenews', 'https://www.philenews.com/', 'https://www.philenews.com/feed/', 'rss', v_cid, 'el', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 20 items, 20 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'philenews.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Philenews', 'https://www.philenews.com/', 'active', 'el', 'philenews.com', 'NEWSPAPER', 'philenews', 'organisation', 'Greek-language site of Phileleftheros, Cypriot daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.philenews.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site en grec du quotidien chypriote Phileleftheros ; l''édition anglaise (in-cyprus) est déjà suivie.', 'Actualité chypriote en grec.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.philenews.com/", "note": "Site officiel : Philenews", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CY Philenews', SQLERRM;
  END;
  -- CY: Politis
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'politis-cy')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CY' AND (x.domain = 'politis.com.cy' OR x.name = 'Politis'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.politis.com.cy/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CY Politis';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Politis', 'https://www.politis.com.cy/', 'https://www.politis.com.cy/feed/', 'rss', v_cid, 'el', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 12 items, 12 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'politis.com.cy', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Politis', 'https://www.politis.com.cy/', 'active', 'el', 'politis.com.cy', 'NEWSPAPER', 'politis-cy', 'organisation', 'Cypriot daily newspaper, Nicosia.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.politis.com.cy/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien chypriote, Nicosie.', 'Actualité chypriote en grec.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.politis.com.cy/", "note": "Site officiel : Politis", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CY Politis', SQLERRM;
  END;
  -- LT: Verslo žinios
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'verslo-zinios')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LT' AND (x.domain = 'vz.lt' OR x.name = 'Verslo žinios'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.vz.lt/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LT Verslo žinios';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Verslo žinios', 'https://www.vz.lt/', 'https://www.vz.lt/rss', 'rss', v_cid, 'lt', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'vz.lt', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Verslo žinios', 'https://www.vz.lt/', 'active', 'lt', 'vz.lt', 'NEWSPAPER', 'verslo-zinios', 'organisation', 'Lithuanian business daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.vz.lt/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Quotidien économique lituanien.', 'Économie, entreprises et finances en Lituanie, en lituanien.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.vz.lt/", "note": "Site officiel : Verslo žinios", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LT Verslo žinios', SQLERRM;
  END;
  -- LV: Diena
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'diena')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LV' AND (x.domain = 'diena.lv' OR x.name = 'Diena'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.diena.lv/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LV Diena';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LV';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Diena', 'https://www.diena.lv/', 'https://www.diena.lv/rss', 'rss', v_cid, 'lv', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'diena.lv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Diena', 'https://www.diena.lv/', 'active', 'lv', 'diena.lv', 'NEWSPAPER', 'diena', 'organisation', 'Latvian daily newspaper, Riga.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.diena.lv/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien letton, Riga.', 'Actualité lettone et internationale en letton.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.diena.lv/", "note": "Site officiel : Diena", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LV Diena', SQLERRM;
  END;
  -- LV: LA.LV
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'la-lv')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LV' AND (x.domain = 'la.lv' OR x.name = 'LA.LV'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.la.lv/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LV LA.LV';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LV';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('LA.LV', 'https://www.la.lv/', 'https://www.la.lv/feed', 'rss', v_cid, 'lv', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 40 items, 40 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'la.lv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'LA.LV', 'https://www.la.lv/', 'active', 'lv', 'la.lv', 'NEWSPAPER', 'la-lv', 'organisation', 'Latvian news site (Latvijas Avīze).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.la.lv/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information letton (Latvijas Avīze).', 'Actualité lettone en letton.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.la.lv/", "note": "Site officiel : LA.LV", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LV LA.LV', SQLERRM;
  END;
  -- RS: B92
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'b92')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'RS' AND (x.domain = 'b92.net' OR x.name = 'B92'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.b92.net/info/rss/vesti.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'RS B92';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'RS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('B92', 'https://www.b92.net/', 'https://www.b92.net/info/rss/vesti.xml', 'rss', v_cid, 'sr', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 20 items, 20 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'b92.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'B92', 'https://www.b92.net/', 'active', 'sr', 'b92.net', 'TV', 'b92', 'organisation', 'News site of the Serbian broadcaster B92.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.b92.net/info/rss/vesti.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d’information du diffuseur serbe B92.', 'Actualité serbe et internationale en serbe.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.b92.net/", "note": "Site officiel : B92", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'RS B92', SQLERRM;
  END;
  -- RS: Vreme
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'vreme')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'RS' AND (x.domain = 'vreme.com' OR x.name = 'Vreme'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.vreme.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'RS Vreme';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'RS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Vreme', 'https://www.vreme.com/', 'https://www.vreme.com/feed/', 'rss', v_cid, 'sr', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 12 items, 12 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'vreme.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Vreme', 'https://www.vreme.com/', 'active', 'sr', 'vreme.com', 'NEWSPAPER', 'vreme', 'organisation', 'Independent Serbian weekly news magazine, Belgrade.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.vreme.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Hebdomadaire serbe indépendant, Belgrade.', 'Politique, justice et société serbes en serbe.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.vreme.com/", "note": "Site officiel : Vreme", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'RS Vreme', SQLERRM;
  END;
  -- XK: Prishtina Insight
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'prishtina-insight')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'XK' AND (x.domain = 'prishtinainsight.com' OR x.name = 'Prishtina Insight'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://prishtinainsight.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'XK Prishtina Insight';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'XK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Prishtina Insight', 'https://prishtinainsight.com/', 'https://prishtinainsight.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 5 items, 5 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'prishtinainsight.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Prishtina Insight', 'https://prishtinainsight.com/', 'active', 'en', 'prishtinainsight.com', 'ONLINE_NEWS', 'prishtina-insight', 'organisation', 'Kosovo English-language news outlet (BIRN Kosovo).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://prishtinainsight.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média kosovar de langue anglaise (BIRN Kosovo).', 'Politique, justice et société au Kosovo, en anglais.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://prishtinainsight.com/", "note": "Site officiel : Prishtina Insight", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'XK Prishtina Insight', SQLERRM;
  END;
  -- AL: ABC News Albania
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'abc-news-albania')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AL' AND (x.domain = 'abcnews.al' OR x.name = 'ABC News Albania'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://abcnews.al/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AL ABC News Albania';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('ABC News Albania', 'https://abcnews.al/', 'https://abcnews.al/feed/', 'rss', v_cid, 'sq', true,
        'Added on owner approval 2026-11-04 (country at 1-2 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, Europe-Middle East 1]', 'abcnews.al', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'ABC News Albania', 'https://abcnews.al/', 'active', 'sq', 'abcnews.al', 'TV', 'abc-news-albania', 'organisation', 'Albanian television news channel.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://abcnews.al/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Chaîne d''information télévisée albanaise.', 'Actualité albanaise en albanais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://abcnews.al/", "note": "Site officiel : ABC News Albania", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AL ABC News Albania', SQLERRM;
  END;
  -- PL: Notes from Poland
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'notes-from-poland')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PL' AND (x.domain = 'notesfrompoland.com' OR x.name = 'Notes from Poland'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://notesfrompoland.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PL Notes from Poland';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Notes from Poland', 'https://notesfrompoland.com/', 'https://notesfrompoland.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 12 items, 9 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'notesfrompoland.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Notes from Poland', 'https://notesfrompoland.com/', 'active', 'en', 'notesfrompoland.com', 'ONLINE_NEWS', 'notes-from-poland', 'organisation', 'English-language news site about Poland.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://notesfrompoland.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Site d''information en anglais sur la Pologne, fondé en 2018.', 'Actualité polonaise, politique et société, en anglais.', 'low', 'Se présente comme média indépendant financé par ses lecteurs ; propriétaire non vérifié pour ce profil.', '[{"url": "https://notesfrompoland.com/", "note": "Site officiel : Notes from Poland", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PL Notes from Poland', SQLERRM;
  END;
  -- NL: NRC
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'nrc')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NL' AND (x.domain = 'nrc.nl' OR x.name = 'NRC'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.nrc.nl/rss/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NL NRC';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('NRC', 'https://www.nrc.nl/', 'https://www.nrc.nl/rss/', 'rss', v_cid, 'nl', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 161 items, 94 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'nrc.nl', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'NRC', 'https://www.nrc.nl/', 'active', 'nl', 'nrc.nl', 'NEWSPAPER', 'nrc', 'organisation', 'Dutch national daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.nrc.nl/rss/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Mediahuis', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national néerlandais de référence.', 'Actualité néerlandaise et internationale, en néerlandais.', 'medium', 'Appartient au groupe belge Mediahuis depuis 2015 ; information publique, non vérifiée en détail pour ce profil.', '[{"url": "https://www.nrc.nl/", "note": "Site officiel : NRC", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NL NRC', SQLERRM;
  END;
  -- GR: ERT News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ert-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GR' AND (x.domain = 'ertnews.gr' OR x.name = 'ERT News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ertnews.gr/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GR ERT News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('ERT News', 'https://www.ertnews.gr/', 'https://www.ertnews.gr/feed/', 'rss', v_cid, 'el', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 35 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'ertnews.gr', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'ERT News', 'https://www.ertnews.gr/', 'active', 'el', 'ertnews.gr', 'TV', 'ert-news', 'organisation', 'News service of Greece''s public broadcaster ERT.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ertnews.gr/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'ERT S.A. (État grec)', ARRAY['public_state']::text[], NULL,
        'Service d''information du radiodiffuseur public grec (ERT).', 'Actualité grecque et internationale, en grec.', 'high', 'Radiodiffuseur public détenu par l''État grec ; information publique.', '[{"url": "https://www.ertnews.gr/", "note": "Site officiel : ERT News", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GR ERT News', SQLERRM;
  END;
  -- HU: Magyar Nemzet
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'magyar-nemzet')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HU' AND (x.domain = 'magyarnemzet.hu' OR x.name = 'Magyar Nemzet'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://magyarnemzet.hu/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HU Magyar Nemzet';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Magyar Nemzet', 'https://magyarnemzet.hu/', 'https://magyarnemzet.hu/feed/', 'rss', v_cid, 'hu', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 25 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'magyarnemzet.hu', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Magyar Nemzet', 'https://magyarnemzet.hu/', 'active', 'hu', 'magyarnemzet.hu', 'NEWSPAPER', 'magyar-nemzet', 'organisation', 'Hungarian national daily aligned with the government.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://magyarnemzet.hu/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Mediaworks (fondation KESMA)', ARRAY['government_aligned']::text[], NULL,
        'Quotidien national hongrois, principal titre proche du gouvernement.', 'Actualité hongroise et internationale, ligne progouvernementale, en hongrois.', 'medium', 'Édité par Mediaworks, rattaché à la fondation KESMA qui regroupe des médias proches du gouvernement ; ligne largement documentée.', '[{"url": "https://magyarnemzet.hu/", "note": "Site officiel : Magyar Nemzet", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HU Magyar Nemzet', SQLERRM;
  END;
  -- RO: G4Media
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'g4media')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'RO' AND (x.domain = 'g4media.ro' OR x.name = 'G4Media'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.g4media.ro/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'RO G4Media';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'RO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('G4Media', 'https://www.g4media.ro/', 'https://www.g4media.ro/feed', 'rss', v_cid, 'ro', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 30 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'g4media.ro', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'G4Media', 'https://www.g4media.ro/', 'active', 'ro', 'g4media.ro', 'ONLINE_NEWS', 'g4media', 'organisation', 'Romanian news site founded by journalists.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.g4media.ro/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Site d''information roumain fondé en 2018 par des journalistes.', 'Actualité roumaine, politique, justice, en roumain.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.g4media.ro/", "note": "Site officiel : G4Media", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'RO G4Media', SQLERRM;
  END;
  -- FI: MTV Uutiset
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'mtv-uutiset')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'FI' AND (x.domain = 'mtvuutiset.fi' OR x.name = 'MTV Uutiset'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.mtvuutiset.fi/api/feed/rss/uutiset_uusimmat') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'FI MTV Uutiset';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'FI';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('MTV Uutiset', 'https://www.mtvuutiset.fi/', 'https://www.mtvuutiset.fi/api/feed/rss/uutiset_uusimmat', 'rss', v_cid, 'fi', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (latest) 21 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'mtvuutiset.fi', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'MTV Uutiset', 'https://www.mtvuutiset.fi/', 'active', 'fi', 'mtvuutiset.fi', 'TV', 'mtv-uutiset', 'organisation', 'News service of the Finnish commercial broadcaster MTV.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.mtvuutiset.fi/api/feed/rss/uutiset_uusimmat', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Service d''information de la chaîne commerciale finlandaise MTV.', 'Actualité finlandaise et internationale, en finnois.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.mtvuutiset.fi/", "note": "Site officiel : MTV Uutiset", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'FI MTV Uutiset', SQLERRM;
  END;
  -- NO: Dagbladet
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'dagbladet')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NO' AND (x.domain = 'dagbladet.no' OR x.name = 'Dagbladet'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.dagbladet.no/?lab_viewport=rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NO Dagbladet';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Dagbladet', 'https://www.dagbladet.no/', 'https://www.dagbladet.no/?lab_viewport=rss', 'rss', v_cid, 'no', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 33 items, 31 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'dagbladet.no', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Dagbladet', 'https://www.dagbladet.no/', 'active', 'no', 'dagbladet.no', 'NEWSPAPER', 'dagbladet', 'organisation', 'Norwegian national tabloid daily based in Oslo.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.dagbladet.no/?lab_viewport=rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Aller Media', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national norvégien de format tabloïd, basé à Oslo.', 'Actualité norvégienne et internationale, en norvégien.', 'medium', 'Groupe Aller Media ; information publique, non vérifiée en détail pour ce profil.', '[{"url": "https://www.dagbladet.no/", "note": "Site officiel : Dagbladet", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NO Dagbladet', SQLERRM;
  END;
  -- DK: TV 2 Nyheder
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'tv2-nyheder')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DK' AND (x.domain = 'tv2.dk' OR x.name = 'TV 2 Nyheder'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://feeds.services.tv2.dk/api/feeds/nyheder/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DK TV 2 Nyheder';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('TV 2 Nyheder', 'https://nyheder.tv2.dk/', 'https://feeds.services.tv2.dk/api/feeds/nyheder/rss', 'rss', v_cid, 'da', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 51 items, 47 in 3 days (one pinned 2016 item, older than the age cutoff); strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'tv2.dk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'TV 2 Nyheder', 'https://nyheder.tv2.dk/', 'active', 'da', 'tv2.dk', 'TV', 'tv2-nyheder', 'organisation', 'News service of the Danish broadcaster TV 2.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://feeds.services.tv2.dk/api/feeds/nyheder/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision publique financée par la publicité', 'TV 2 Danmark A/S (État danois)', ARRAY['commercial_generalist']::text[], NULL,
        'Service d''information de la chaîne danoise TV 2.', 'Actualité danoise et internationale, en danois.', 'medium', 'Société anonyme détenue par l''État danois, financée principalement par la publicité et les abonnements ; information publique.', '[{"url": "https://nyheder.tv2.dk/", "note": "Site officiel : TV 2 Nyheder", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DK TV 2 Nyheder', SQLERRM;
  END;
  -- PT: Público
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'publico-pt')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PT' AND (x.domain = 'publico.pt' OR x.name = 'Público'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://feeds.feedburner.com/PublicoRSS') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PT Público';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Público', 'https://www.publico.pt/', 'https://feeds.feedburner.com/PublicoRSS', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (FeedBurner) 11 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Europe top-up]', 'publico.pt', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Público', 'https://www.publico.pt/', 'active', 'pt', 'publico.pt', 'NEWSPAPER', 'publico-pt', 'organisation', 'Portuguese national daily newspaper based in Lisbon.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://feeds.feedburner.com/PublicoRSS', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Groupe Sonae', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national portugais basé à Lisbonne.', 'Actualité portugaise et internationale, en portugais.', 'medium', 'Appartient au groupe Sonae ; information publique, non vérifiée en détail pour ce profil.', '[{"url": "https://www.publico.pt/", "note": "Site officiel : Público", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PT Público', SQLERRM;
  END;
  -- IQ: Baghdad Today
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'baghdad-today')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IQ' AND (x.domain = 'baghdadtoday.news' OR x.name = 'Baghdad Today'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://baghdadtoday.news/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IQ Baghdad Today';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IQ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Baghdad Today', 'https://baghdadtoday.news/', 'https://baghdadtoday.news/rss', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all 11-05; dates +0300 correct; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, IQ-ME-LA-PG top-up]', 'baghdadtoday.news', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Baghdad Today', 'https://baghdadtoday.news/', 'active', 'ar', 'baghdadtoday.news', 'NEWS_AGENCY', 'baghdad-today', 'organisation', 'Iraqi Arabic-language news agency based in Baghdad.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://baghdadtoday.news/rss', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Agence d''information irakienne en arabe, basée à Bagdad.', 'Actualité politique et sécuritaire irakienne, en arabe.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://baghdadtoday.news/", "note": "Site officiel : Baghdad Today", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IQ Baghdad Today', SQLERRM;
  END;
  -- IQ: 964
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = '964-media')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IQ' AND (x.domain = '964media.com' OR x.name = '964'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://964media.com/feed/?for=public&access=dcf191addb8e5554d7986d6603ab8a26583615a3') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IQ 964';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IQ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('964', 'https://964media.com/', 'https://964media.com/feed/?for=public&access=dcf191addb8e5554d7986d6603ab8a26583615a3', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, all 11-05; feed URL with public access token advertised in the page head; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, IQ-ME-LA-PG top-up]', '964media.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, '964', 'https://964media.com/', 'active', 'ar', '964media.com', 'ONLINE_NEWS', '964-media', 'organisation', 'Iraqi Arabic-language news network (Shabakat 964).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://964media.com/feed/?for=public&access=dcf191addb8e5554d7986d6603ab8a26583615a3', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Réseau d''information irakien en arabe (Shabakat 964).', 'Actualité irakienne, reportages de terrain, en arabe.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://964media.com/", "note": "Site officiel : 964", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IQ 964', SQLERRM;
  END;
  -- ME: Portal Analitika
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'portal-analitika')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ME' AND (x.domain = 'portalanalitika.me' OR x.name = 'Portal Analitika'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://rss.portalanalitika.me') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ME Portal Analitika';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ME';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Portal Analitika', 'https://www.portalanalitika.me/', 'https://rss.portalanalitika.me', 'rss', v_cid, 'sr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 66 items, all in 3 days; dates true UTC (checked live); strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, IQ-ME-LA-PG top-up]', 'portalanalitika.me', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Portal Analitika', 'https://www.portalanalitika.me/', 'active', 'sr', 'portalanalitika.me', 'ONLINE_NEWS', 'portal-analitika', 'organisation', 'Montenegrin news portal.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://rss.portalanalitika.me', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Portail d''information monténégrin.', 'Actualité politique et société monténégrines, en monténégrin.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.portalanalitika.me/", "note": "Site officiel : Portal Analitika", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ME Portal Analitika', SQLERRM;
  END;
  -- ME: Pobjeda
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'pobjeda')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ME' AND (x.domain = 'pobjeda.me' OR x.name = 'Pobjeda'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://rss.pobjeda.me') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ME Pobjeda';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ME';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Pobjeda', 'https://www.pobjeda.me/', 'https://rss.pobjeda.me', 'rss', v_cid, 'sr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 40 items, all in 3 days; labels Montenegro local time as +0000 -> label_time_zone Europe/Podgorica; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, IQ-ME-LA-PG top-up]', 'pobjeda.me', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Pobjeda', 'https://www.pobjeda.me/', 'active', 'sr', 'pobjeda.me', 'NEWSPAPER', 'pobjeda', 'organisation', 'Montenegrin national daily newspaper, founded in 1944.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://rss.pobjeda.me', 'rss', '{"label_time_zone": "Europe/Podgorica"}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national monténégrin, fondé en 1944.', 'Actualité monténégrine et régionale, en monténégrin.', 'low', 'Ancien quotidien d''État ; propriétaire actuel non vérifié pour ce profil.', '[{"url": "https://www.pobjeda.me/", "note": "Site officiel : Pobjeda", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ME Pobjeda', SQLERRM;
  END;
  -- LA: RFA Lao
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rfa-lao')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LA' AND (x.domain = 'rfa.org' OR x.name = 'RFA Lao'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.rfa.org/lao/RSS') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LA RFA Lao';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('RFA Lao', 'https://www.rfa.org/lao/', 'https://www.rfa.org/lao/RSS', 'rss', v_cid, 'lo', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 23 items, 3 in 3 days; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, IQ-ME-LA-PG top-up]', 'rfa.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'RFA Lao', 'https://www.rfa.org/lao/', 'active', 'lo', 'rfa.org', 'RADIO', 'rfa-lao', 'organisation', 'Radio Free Asia''s Lao-language service.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.rfa.org/lao/RSS', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'Radio Free Asia (financement du gouvernement des États-Unis, USAGM)', ARRAY['public_state']::text[], NULL,
        'Service en lao de Radio Free Asia.', 'Actualité du Laos en lao, indépendante des médias d''État lao.', 'high', 'Radio Free Asia est financée par le gouvernement américain via l''USAGM ; information publique.', '[{"url": "https://www.rfa.org/lao/", "note": "Site officiel : RFA Lao", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LA RFA Lao', SQLERRM;
  END;
  -- KH: Kampuchea Thmey Daily
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kampuchea-thmey')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KH' AND (x.domain = 'kampucheathmey.com' OR x.name = 'Kampuchea Thmey Daily'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.kampucheathmey.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KH Kampuchea Thmey Daily';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kampuchea Thmey Daily', 'https://www.kampucheathmey.com/', 'https://www.kampucheathmey.com/feed', 'rss', v_cid, 'km', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 8 items, all 2026-11-05; strict XML parse OK; Node fetch from worker image 200; robots crawl-delay 10 [added by Claude 2026-11-05, KH top-up]', 'kampucheathmey.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kampuchea Thmey Daily', 'https://www.kampucheathmey.com/', 'active', 'km', 'kampucheathmey.com', 'NEWSPAPER', 'kampuchea-thmey', 'organisation', 'Cambodian Khmer-language daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.kampucheathmey.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien cambodgien en langue khmère.', 'Actualité nationale et internationale (société, économie, éducation), en khmer.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.kampucheathmey.com/", "note": "Site officiel : Kampuchea Thmey Daily", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KH Kampuchea Thmey Daily', SQLERRM;
  END;
  -- US: The New York Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'new-york-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'US' AND (x.domain = 'nytimes.com' OR x.name = 'The New York Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://rss.nytimes.com/services/xml/rss/nyt/HomePage.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'US The New York Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'US';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The New York Times', 'https://www.nytimes.com/', 'https://rss.nytimes.com/services/xml/rss/nyt/HomePage.xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (home page) 22 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'nytimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The New York Times', 'https://www.nytimes.com/', 'active', 'en', 'nytimes.com', 'NEWSPAPER', 'new-york-times', 'organisation', 'American daily newspaper of record, based in New York.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://rss.nytimes.com/services/xml/rss/nyt/HomePage.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée (cotée)', 'The New York Times Company (famille Ochs-Sulzberger, contrôle)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien américain de référence, basé à New York.', 'Actualité américaine et internationale, en anglais.', 'high', 'Société cotée contrôlée par la famille Ochs-Sulzberger (actions de classe B) ; information publique.', '[{"url": "https://www.nytimes.com/", "note": "Site officiel : The New York Times", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'US The New York Times', SQLERRM;
  END;
  -- GB: The Telegraph
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-telegraph')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GB' AND (x.domain = 'telegraph.co.uk' OR x.name = 'The Telegraph'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.telegraph.co.uk/rss.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GB The Telegraph';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GB';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Telegraph', 'https://www.telegraph.co.uk/', 'https://www.telegraph.co.uk/rss.xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 120 items, 14 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'telegraph.co.uk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Telegraph', 'https://www.telegraph.co.uk/', 'active', 'en', 'telegraph.co.uk', 'NEWSPAPER', 'the-telegraph', 'organisation', 'British daily newspaper with a centre-right editorial line.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.telegraph.co.uk/rss.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié (propriété en cours de cession depuis 2023)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien britannique, ligne éditoriale de centre droit.', 'Actualité britannique et internationale, opinion conservatrice, en anglais.', 'low', 'Ligne éditoriale de centre droit largement documentée ; propriétaire actuel non vérifié pour ce profil (vente engagée depuis 2023).', '[{"url": "https://www.telegraph.co.uk/", "note": "Site officiel : The Telegraph", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GB The Telegraph', SQLERRM;
  END;
  -- IN: The Indian Express
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-indian-express')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IN' AND (x.domain = 'indianexpress.com' OR x.name = 'The Indian Express'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://indianexpress.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IN The Indian Express';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IN';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Indian Express', 'https://indianexpress.com/', 'https://indianexpress.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 200 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'indianexpress.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Indian Express', 'https://indianexpress.com/', 'active', 'en', 'indianexpress.com', 'NEWSPAPER', 'the-indian-express', 'organisation', 'Indian English-language daily known for investigative reporting.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://indianexpress.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Indian Express Group', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien indien de langue anglaise, connu pour ses enquêtes.', 'Actualité nationale, politique, opinion, en anglais.', 'medium', 'Groupe Indian Express (famille Goenka) ; information publique, non vérifiée en détail pour ce profil.', '[{"url": "https://indianexpress.com/", "note": "Site officiel : The Indian Express", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IN The Indian Express', SQLERRM;
  END;
  -- DE: Süddeutsche Zeitung
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'sueddeutsche-zeitung')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DE' AND (x.domain = 'sueddeutsche.de' OR x.name = 'Süddeutsche Zeitung'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://rss.sueddeutsche.de/rss/Topthemen') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DE Süddeutsche Zeitung';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Süddeutsche Zeitung', 'https://www.sueddeutsche.de/', 'https://rss.sueddeutsche.de/rss/Topthemen', 'rss', v_cid, 'de', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (Topthemen) 15 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'sueddeutsche.de', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Süddeutsche Zeitung', 'https://www.sueddeutsche.de/', 'active', 'de', 'sueddeutsche.de', 'NEWSPAPER', 'sueddeutsche-zeitung', 'organisation', 'German national daily based in Munich.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://rss.sueddeutsche.de/rss/Topthemen', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Südwestdeutsche Medien Holding (SWMH)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national allemand basé à Munich.', 'Actualité allemande et internationale, en allemand.', 'medium', 'Éditeur Süddeutscher Verlag, groupe SWMH ; information publique.', '[{"url": "https://www.sueddeutsche.de/", "note": "Site officiel : Süddeutsche Zeitung", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DE Süddeutsche Zeitung', SQLERRM;
  END;
  -- IT: Il Fatto Quotidiano
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'il-fatto-quotidiano')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IT' AND (x.domain = 'ilfattoquotidiano.it' OR x.name = 'Il Fatto Quotidiano'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ilfattoquotidiano.it/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IT Il Fatto Quotidiano';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Il Fatto Quotidiano', 'https://www.ilfattoquotidiano.it/', 'https://www.ilfattoquotidiano.it/feed/', 'rss', v_cid, 'it', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 25 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'ilfattoquotidiano.it', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Il Fatto Quotidiano', 'https://www.ilfattoquotidiano.it/', 'active', 'it', 'ilfattoquotidiano.it', 'NEWSPAPER', 'il-fatto-quotidiano', 'organisation', 'Italian daily that takes no public press subsidies.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ilfattoquotidiano.it/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Società Editoriale Il Fatto', ARRAY['independent']::text[], NULL,
        'Quotidien italien qui ne reçoit pas de subventions publiques à la presse.', 'Actualité italienne, politique, justice, en italien.', 'low', 'Se présente comme indépendant et sans financement public ; actionnariat non vérifié en détail pour ce profil.', '[{"url": "https://www.ilfattoquotidiano.it/", "note": "Site officiel : Il Fatto Quotidiano", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IT Il Fatto Quotidiano', SQLERRM;
  END;
  -- JP: Japan Today
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'japan-today')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'JP' AND (x.domain = 'japantoday.com' OR x.name = 'Japan Today'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://japantoday.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'JP Japan Today';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'JP';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Japan Today', 'https://japantoday.com/', 'https://japantoday.com/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 31 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'japantoday.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Japan Today', 'https://japantoday.com/', 'active', 'en', 'japantoday.com', 'ONLINE_NEWS', 'japan-today', 'organisation', 'English-language news site about Japan, based in Tokyo.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://japantoday.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information en anglais sur le Japon, basé à Tokyo.', 'Actualité japonaise et internationale, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://japantoday.com/", "note": "Site officiel : Japan Today", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'JP Japan Today', SQLERRM;
  END;
  -- KR: Chosun Ilbo
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'chosun-ilbo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KR' AND (x.domain = 'chosun.com' OR x.name = 'Chosun Ilbo'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.chosun.com/arc/outboundfeeds/rss/?outputType=xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KR Chosun Ilbo';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Chosun Ilbo', 'https://www.chosun.com/', 'https://www.chosun.com/arc/outboundfeeds/rss/?outputType=xml', 'rss', v_cid, 'ko', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, 97 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'chosun.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Chosun Ilbo', 'https://www.chosun.com/', 'active', 'ko', 'chosun.com', 'NEWSPAPER', 'chosun-ilbo', 'organisation', 'South Korea''s largest daily newspaper, with a conservative editorial line.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.chosun.com/arc/outboundfeeds/rss/?outputType=xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Chosun Media', ARRAY['commercial_generalist']::text[], NULL,
        'Premier quotidien sud-coréen, ligne éditoriale conservatrice.', 'Actualité nationale et internationale, en coréen.', 'medium', 'Ligne conservatrice largement documentée ; actionnariat non vérifié en détail pour ce profil.', '[{"url": "https://www.chosun.com/", "note": "Site officiel : Chosun Ilbo", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KR Chosun Ilbo', SQLERRM;
  END;
  -- CA: Radio-Canada
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-canada')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CA' AND (x.domain = 'radio-canada.ca' OR x.name = 'Radio-Canada'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://ici.radio-canada.ca/rss/4159') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CA Radio-Canada';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio-Canada', 'https://ici.radio-canada.ca/', 'https://ici.radio-canada.ca/rss/4159', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (À la une) 27 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'radio-canada.ca', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio-Canada', 'https://ici.radio-canada.ca/', 'active', 'fr', 'radio-canada.ca', 'TV', 'radio-canada', 'organisation', 'French-language service of Canada''s public broadcaster (CBC/Radio-Canada).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://ici.radio-canada.ca/rss/4159', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'Société Radio-Canada (État canadien)', ARRAY['public_state']::text[], NULL,
        'Service francophone du diffuseur public canadien (CBC/Radio-Canada).', 'Actualité canadienne, québécoise et internationale, en français.', 'high', 'Société d''État fédérale régie par la Loi sur la radiodiffusion ; information publique.', '[{"url": "https://ici.radio-canada.ca/", "note": "Site officiel : Radio-Canada", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CA Radio-Canada', SQLERRM;
  END;
  -- CH: Le Temps
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'le-temps')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CH' AND (x.domain = 'letemps.ch' OR x.name = 'Le Temps'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.letemps.ch/articles.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CH Le Temps';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Le Temps', 'https://www.letemps.ch/', 'https://www.letemps.ch/articles.rss', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 21 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, large-country top-up]', 'letemps.ch', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Le Temps', 'https://www.letemps.ch/', 'active', 'fr', 'letemps.ch', 'NEWSPAPER', 'le-temps', 'organisation', 'Swiss French-language daily owned by a non-profit foundation.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.letemps.ch/articles.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse détenue par une fondation', 'Fondation Aventinus', ARRAY['independent']::text[], NULL,
        'Quotidien suisse romand détenu par une fondation à but non lucratif (Fondation Aventinus).', 'Actualité suisse et internationale, en français.', 'medium', 'Racheté en 2021 par la Fondation Aventinus (à but non lucratif) ; information publique.', '[{"url": "https://www.letemps.ch/", "note": "Site officiel : Le Temps", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CH Le Temps', SQLERRM;
  END;
  -- BG: Dnevnik
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'dnevnik-bg')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BG' AND (x.domain = 'dnevnik.bg' OR x.name = 'Dnevnik'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.dnevnik.bg/rss/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BG Dnevnik';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Dnevnik', 'https://www.dnevnik.bg/', 'https://www.dnevnik.bg/rss/', 'rss', v_cid, 'bg', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 30 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', 'dnevnik.bg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Dnevnik', 'https://www.dnevnik.bg/', 'active', 'bg', 'dnevnik.bg', 'ONLINE_NEWS', 'dnevnik-bg', 'organisation', 'Bulgarian news site, formerly a daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.dnevnik.bg/rss/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Economedia', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information bulgare, ancien quotidien.', 'Actualité bulgare et internationale, en bulgare.', 'medium', 'Groupe Economedia (également éditeur de Capital) ; information publique.', '[{"url": "https://www.dnevnik.bg/", "note": "Site officiel : Dnevnik", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BG Dnevnik', SQLERRM;
  END;
  -- BG: Capital
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'capital-bg')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BG' AND (x.domain = 'capital.bg' OR x.name = 'Capital'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.capital.bg/rss/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BG Capital';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Capital', 'https://www.capital.bg/', 'https://www.capital.bg/rss/', 'rss', v_cid, 'bg', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 30 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', 'capital.bg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Capital', 'https://www.capital.bg/', 'active', 'bg', 'capital.bg', 'MAGAZINE', 'capital-bg', 'organisation', 'Bulgarian weekly on business and politics.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.capital.bg/rss/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Economedia', ARRAY['commercial_generalist']::text[], NULL,
        'Hebdomadaire bulgare économique et politique.', 'Économie, politique et enquêtes, en bulgare.', 'medium', 'Groupe Economedia (également éditeur de Dnevnik) ; information publique.', '[{"url": "https://www.capital.bg/", "note": "Site officiel : Capital", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BG Capital', SQLERRM;
  END;
  -- SG: The Business Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-business-times-sg')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SG' AND (x.domain = 'businesstimes.com.sg' OR x.name = 'The Business Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.businesstimes.com.sg/rss/top-stories') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SG The Business Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Business Times', 'https://www.businesstimes.com.sg/', 'https://www.businesstimes.com.sg/rss/top-stories', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 14 items (top stories); strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', 'businesstimes.com.sg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Business Times', 'https://www.businesstimes.com.sg/', 'active', 'en', 'businesstimes.com.sg', 'FINANCIAL', 'the-business-times-sg', 'organisation', 'Singapore''s business daily.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.businesstimes.com.sg/rss/top-stories', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'SPH Media Trust', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien économique de Singapour.', 'Économie, finance et entreprises à Singapour et en Asie, en anglais.', 'medium', 'SPH Media, également éditeur du Straits Times ; information publique.', '[{"url": "https://www.businesstimes.com.sg/", "note": "Site officiel : The Business Times", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SG The Business Times', SQLERRM;
  END;
  -- SG: The Independent SG
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-independent-sg')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SG' AND (x.domain = 'theindependent.sg' OR x.name = 'The Independent SG'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://theindependent.sg/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SG The Independent SG';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Independent SG', 'https://theindependent.sg/', 'https://theindependent.sg/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 50 items, 29 in 3 days (feed title reads Sportsry, items are Singapore news); strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', 'theindependent.sg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Independent SG', 'https://theindependent.sg/', 'active', 'en', 'theindependent.sg', 'ONLINE_NEWS', 'the-independent-sg', 'organisation', 'Independent Singaporean news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://theindependent.sg/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Site d''information singapourien indépendant, souvent critique.', 'Politique et société singapouriennes, en anglais.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://theindependent.sg/", "note": "Site officiel : The Independent SG", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SG The Independent SG', SQLERRM;
  END;
  -- TW: The Reporter
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-reporter-tw')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TW' AND (x.domain = 'twreporter.org' OR x.name = 'The Reporter'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.twreporter.org/a/rss2.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TW The Reporter';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Reporter', 'https://www.twreporter.org/', 'https://www.twreporter.org/a/rss2.xml', 'rss', v_cid, 'zh', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, 4 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', 'twreporter.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Reporter', 'https://www.twreporter.org/', 'active', 'zh', 'twreporter.org', 'INVESTIGATIVE', 'the-reporter-tw', 'organisation', 'Taiwanese non-profit investigative news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.twreporter.org/a/rss2.xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Fondation à but non lucratif', 'The Reporter Cultural Foundation', ARRAY['independent']::text[], NULL,
        'Média d''investigation taïwanais à but non lucratif (報導者).', 'Enquêtes et reportages de fond, en chinois.', 'medium', 'Média financé par des dons, géré par une fondation ; information publique.', '[{"url": "https://www.twreporter.org/", "note": "Site officiel : The Reporter", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TW The Reporter', SQLERRM;
  END;
  -- IR: IranWire
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'iranwire')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IR' AND (x.domain = 'iranwire.com' OR x.name = 'IranWire'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://iranwire.com/en/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IR IranWire';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('IranWire', 'https://iranwire.com/en/', 'https://iranwire.com/en/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 459 items, 58 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', 'iranwire.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'IranWire', 'https://iranwire.com/en/', 'active', 'en', 'iranwire.com', 'ONLINE_NEWS', 'iranwire', 'organisation', 'Independent news site on Iran, run by journalists in the diaspora.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://iranwire.com/en/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Site d''information indépendant sur l''Iran, animé par des journalistes de la diaspora.', 'Actualité iranienne, droits humains, en anglais.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://iranwire.com/en/", "note": "Site officiel : IranWire", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IR IranWire', SQLERRM;
  END;
  -- IR: BBC Persian
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'bbc-persian')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IR' AND (x.domain = 'bbc.com' OR x.name = 'BBC Persian'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://feeds.bbci.co.uk/persian/rss.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IR BBC Persian';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('BBC Persian', 'https://www.bbc.com/persian', 'https://feeds.bbci.co.uk/persian/rss.xml', 'rss', v_cid, 'fa', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 33 items, 26 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', 'bbc.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'BBC Persian', 'https://www.bbc.com/persian', 'active', 'fa', 'bbc.com', 'TV', 'bbc-persian', 'organisation', 'BBC World Service''s Persian-language service.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://feeds.bbci.co.uk/persian/rss.xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'BBC (Royaume-Uni)', ARRAY['public_state']::text[], NULL,
        'Service en persan de la BBC World Service.', 'Actualité de l''Iran et internationale, en persan.', 'high', 'Service de la BBC World Service, financé par le Royaume-Uni ; information publique.', '[{"url": "https://www.bbc.com/persian", "note": "Site officiel : BBC Persian", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IR BBC Persian', SQLERRM;
  END;
  -- BD: Bangla Tribune
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'bangla-tribune')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BD' AND (x.domain = 'banglatribune.com' OR x.name = 'Bangla Tribune'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.banglatribune.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BD Bangla Tribune';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BD';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Bangla Tribune', 'https://www.banglatribune.com/', 'https://www.banglatribune.com/feed/', 'rss', v_cid, 'bn', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, all in 3 days; robots.txt answers 403 (unreadable, treated as allowed); strict XML + Node fetch OK; dates correct (+0600) [added by Claude 2026-11-05, larger-country top-up 2]', 'banglatribune.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Bangla Tribune', 'https://www.banglatribune.com/', 'active', 'bn', 'banglatribune.com', 'ONLINE_NEWS', 'bangla-tribune', 'organisation', 'Bengali-language news site in Bangladesh.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.banglatribune.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information bangladais en bengali.', 'Actualité bangladaise, en bengali.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.banglatribune.com/", "note": "Site officiel : Bangla Tribune", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BD Bangla Tribune', SQLERRM;
  END;
  -- NZ: 1News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = '1news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NZ' AND (x.domain = '1news.co.nz' OR x.name = '1News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.1news.co.nz/arc/outboundfeeds/rss/?outputType=xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NZ 1News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('1News', 'https://www.1news.co.nz/', 'https://www.1news.co.nz/arc/outboundfeeds/rss/?outputType=xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, 97 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', '1news.co.nz', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, '1News', 'https://www.1news.co.nz/', 'active', 'en', '1news.co.nz', 'TV', '1news', 'organisation', 'News service of TVNZ, New Zealand''s public broadcaster.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.1news.co.nz/arc/outboundfeeds/rss/?outputType=xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'TVNZ (État néo-zélandais)', ARRAY['public_state']::text[], NULL,
        'Service d''information de TVNZ, télévision publique néo-zélandaise.', 'Actualité néo-zélandaise et internationale, en anglais.', 'high', 'TVNZ est une société d''État ; information publique.', '[{"url": "https://www.1news.co.nz/", "note": "Site officiel : 1News", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NZ 1News', SQLERRM;
  END;
  -- IL: +972 Magazine
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = '972-magazine')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'IL' AND (x.domain = '972mag.com' OR x.name = '+972 Magazine'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.972mag.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'IL +972 Magazine';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'IL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('+972 Magazine', 'https://www.972mag.com/', 'https://www.972mag.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, 3 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 2]', '972mag.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, '+972 Magazine', 'https://www.972mag.com/', 'active', 'en', '972mag.com', 'MAGAZINE', '972-magazine', 'organisation', 'Independent online magazine run by Israeli and Palestinian journalists.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.972mag.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Magazine en ligne indépendant animé par des journalistes israéliens et palestiniens, ligne de gauche.', 'Politique israélo-palestinienne, reportages, en anglais.', 'low', 'Se présente comme média indépendant à but non lucratif ; financement non vérifié pour ce profil.', '[{"url": "https://www.972mag.com/", "note": "Site officiel : +972 Magazine", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'IL +972 Magazine', SQLERRM;
  END;
  -- HK: RTHK
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rthk')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HK' AND (x.domain = 'rthk.hk' OR x.name = 'RTHK'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://rthk9.rthk.hk/rthk/news/rss/e_expressnews_elocal.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HK RTHK';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('RTHK', 'https://news.rthk.hk/rthk/en/', 'https://rthk9.rthk.hk/rthk/news/rss/e_expressnews_elocal.xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items (English local news), all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 3]', 'rthk.hk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'RTHK', 'https://news.rthk.hk/rthk/en/', 'active', 'en', 'rthk.hk', 'RADIO', 'rthk', 'organisation', 'Hong Kong''s public broadcaster, English local news.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://rthk9.rthk.hk/rthk/news/rss/e_expressnews_elocal.xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'Gouvernement de Hong Kong (département gouvernemental)', ARRAY['public_state']::text[], NULL,
        'Radiodiffuseur public de Hong Kong (Radio Television Hong Kong), actualité locale en anglais.', 'Actualité hongkongaise, en anglais.', 'high', 'RTHK est un département du gouvernement de Hong Kong ; information publique.', '[{"url": "https://news.rthk.hk/rthk/en/", "note": "Site officiel : RTHK", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HK RTHK', SQLERRM;
  END;
  -- HK: Ming Pao
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ming-pao')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'HK' AND (x.domain = 'mingpao.com' OR x.name = 'Ming Pao'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://news.mingpao.com/rss/ins/s00001.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'HK Ming Pao';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'HK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Ming Pao', 'https://news.mingpao.com/', 'https://news.mingpao.com/rss/ins/s00001.xml', 'rss', v_cid, 'zh', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 55 items (Hong Kong news), all in 3 days; robots.txt answers 403 (unreadable, treated as allowed); strict XML + Node fetch OK; dates correct [added by Claude 2026-11-05, larger-country top-up 3]', 'mingpao.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Ming Pao', 'https://news.mingpao.com/', 'active', 'zh', 'mingpao.com', 'NEWSPAPER', 'ming-pao', 'organisation', 'Hong Kong Chinese-language daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://news.mingpao.com/rss/ins/s00001.xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Media Chinese International', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien hongkongais de langue chinoise (明報).', 'Actualité hongkongaise et chinoise, en chinois.', 'medium', 'Groupe Media Chinese International ; information publique, non vérifiée en détail pour ce profil.', '[{"url": "https://news.mingpao.com/", "note": "Site officiel : Ming Pao", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'HK Ming Pao', SQLERRM;
  END;
  -- BY: Charter97
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'charter97')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BY' AND (x.domain = 'charter97.org' OR x.name = 'Charter97'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://charter97.org/rss.php') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BY Charter97';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Charter97', 'https://charter97.org/', 'https://charter97.org/rss.php', 'rss', v_cid, 'ru', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 50 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 3]', 'charter97.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Charter97', 'https://charter97.org/', 'active', 'ru', 'charter97.org', 'ONLINE_NEWS', 'charter97', 'organisation', 'Belarusian opposition news site, working from exile.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://charter97.org/rss.php', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['opposition_aligned']::text[], NULL,
        'Site d''information de l''opposition biélorusse, en exil.', 'Actualité biélorusse et régionale, ligne d''opposition, en russe.', 'low', 'Site associé au mouvement d''opposition Charte 97, travaillant depuis l''exil ; financement non vérifié pour ce profil.', '[{"url": "https://charter97.org/", "note": "Site officiel : Charter97", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BY Charter97', SQLERRM;
  END;
  -- BY: Radio Svaboda
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-svaboda')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BY' AND (x.domain = 'svaboda.org' OR x.name = 'Radio Svaboda'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.svaboda.org/api/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BY Radio Svaboda';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio Svaboda', 'https://www.svaboda.org/', 'https://www.svaboda.org/api/', 'rss', v_cid, 'be', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 3]', 'svaboda.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio Svaboda', 'https://www.svaboda.org/', 'active', 'be', 'svaboda.org', 'RADIO', 'radio-svaboda', 'organisation', 'Belarusian service of Radio Free Europe/Radio Liberty.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.svaboda.org/api/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'RFE/RL (financement du gouvernement des États-Unis, USAGM)', ARRAY['public_state']::text[], NULL,
        'Service biélorusse de Radio Free Europe/Radio Liberty.', 'Actualité biélorusse, en biélorusse.', 'high', 'RFE/RL est financée par le gouvernement américain via l''USAGM ; information publique.', '[{"url": "https://www.svaboda.org/", "note": "Site officiel : Radio Svaboda", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BY Radio Svaboda', SQLERRM;
  END;
  -- LT: LRT English
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'lrt-english')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LT' AND (x.domain = 'lrt.lt' OR x.name = 'LRT English'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.lrt.lt/en/news-in-english?rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LT LRT English';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LT';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('LRT English', 'https://www.lrt.lt/en/news-in-english', 'https://www.lrt.lt/en/news-in-english?rss', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, 26 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 3]', 'lrt.lt', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'LRT English', 'https://www.lrt.lt/en/news-in-english', 'active', 'en', 'lrt.lt', 'TV', 'lrt-english', 'organisation', 'English news service of LRT, Lithuania''s public broadcaster.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.lrt.lt/en/news-in-english?rss', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public', 'LRT (État lituanien)', ARRAY['public_state']::text[], NULL,
        'Service d''information en anglais de LRT, radiodiffuseur public lituanien.', 'Actualité lituanienne et balte, en anglais.', 'high', 'Radiodiffuseur public lituanien ; information publique.', '[{"url": "https://www.lrt.lt/en/news-in-english", "note": "Site officiel : LRT English", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LT LRT English', SQLERRM;
  END;
  -- AE: The National
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-national-ae')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AE' AND (x.domain = 'thenationalnews.com' OR x.name = 'The National'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.thenationalnews.com/arc/outboundfeeds/rss/?outputType=xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AE The National';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The National', 'https://www.thenationalnews.com/', 'https://www.thenationalnews.com/arc/outboundfeeds/rss/?outputType=xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, larger-country top-up 3]', 'thenationalnews.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The National', 'https://www.thenationalnews.com/', 'active', 'en', 'thenationalnews.com', 'NEWSPAPER', 'the-national-ae', 'organisation', 'English-language newspaper based in Abu Dhabi.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.thenationalnews.com/arc/outboundfeeds/rss/?outputType=xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'International Media Investments (Abou Dhabi)', ARRAY['government_aligned']::text[], NULL,
        'Quotidien anglophone basé à Abou Dhabi, propriété d''intérêts liés au gouvernement.', 'Actualité émiratie, régionale et internationale, en anglais.', 'medium', 'Détenu par International Media Investments, lié à la famille dirigeante d''Abou Dhabi ; information publique.', '[{"url": "https://www.thenationalnews.com/", "note": "Site officiel : The National", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AE The National', SQLERRM;
  END;
  -- MX: El Financiero
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'el-financiero-mx')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MX' AND (x.domain = 'elfinanciero.com.mx' OR x.name = 'El Financiero'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.elfinanciero.com.mx/arc/outboundfeeds/rss/?outputType=xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MX El Financiero';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MX';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('El Financiero', 'https://www.elfinanciero.com.mx/', 'https://www.elfinanciero.com.mx/arc/outboundfeeds/rss/?outputType=xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'elfinanciero.com.mx', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'El Financiero', 'https://www.elfinanciero.com.mx/', 'active', 'es', 'elfinanciero.com.mx', 'NEWSPAPER', 'el-financiero-mx', 'organisation', 'Mexican business and economic daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.elfinanciero.com.mx/arc/outboundfeeds/rss/?outputType=xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien économique et financier mexicain.', 'Économie, finances et politique mexicaines en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.elfinanciero.com.mx/", "note": "Site officiel : El Financiero", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MX El Financiero', SQLERRM;
  END;
  -- MX: Reforma
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'reforma-mx')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MX' AND (x.domain = 'reforma.com' OR x.name = 'Reforma'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.reforma.com/rss/portada.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MX Reforma';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MX';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Reforma', 'https://www.reforma.com/', 'https://www.reforma.com/rss/portada.xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 6 items (front page), 6 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'reforma.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Reforma', 'https://www.reforma.com/', 'active', 'es', 'reforma.com', 'NEWSPAPER', 'reforma-mx', 'organisation', 'Mexico City daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.reforma.com/rss/portada.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Grupo Reforma (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national publié à Mexico.', 'Actualité politique et nationale mexicaine en espagnol (une du jour).', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.reforma.com/", "note": "Site officiel : Reforma", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MX Reforma', SQLERRM;
  END;
  -- BR: Folha de S.Paulo
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'folha-de-s-paulo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BR' AND (x.domain = 'folha.uol.com.br' OR x.name = 'Folha de S.Paulo'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://feeds.folha.uol.com.br/emcimadahora/rss091.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BR Folha de S.Paulo';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Folha de S.Paulo', 'https://www.folha.uol.com.br/', 'https://feeds.folha.uol.com.br/emcimadahora/rss091.xml', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'folha.uol.com.br', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Folha de S.Paulo', 'https://www.folha.uol.com.br/', 'active', 'pt', 'folha.uol.com.br', 'NEWSPAPER', 'folha-de-s-paulo', 'organisation', 'Brazilian national daily newspaper published in São Paulo.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://feeds.folha.uol.com.br/emcimadahora/rss091.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Grupo Folha (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national brésilien publié à São Paulo.', 'Actualité brésilienne et internationale en portugais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.folha.uol.com.br/", "note": "Site officiel : Folha de S.Paulo", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BR Folha de S.Paulo', SQLERRM;
  END;
  -- BR: Estadão
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'estadao')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BR' AND (x.domain = 'estadao.com.br' OR x.name = 'Estadão'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.estadao.com.br/arc/outboundfeeds/feeds/rss/sections/brasil/?body=%7B%22layout%22:%22google-news%22%7D') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BR Estadão';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Estadão', 'https://www.estadao.com.br/', 'https://www.estadao.com.br/arc/outboundfeeds/feeds/rss/sections/brasil/?body=%7B%22layout%22:%22google-news%22%7D', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 20 items, 19 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'estadao.com.br', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Estadão', 'https://www.estadao.com.br/', 'active', 'pt', 'estadao.com.br', 'NEWSPAPER', 'estadao', 'organisation', 'O Estado de S. Paulo, Brazilian national daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.estadao.com.br/arc/outboundfeeds/feeds/rss/sections/brasil/?body=%7B%22layout%22:%22google-news%22%7D', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'O Estado de S. Paulo, quotidien national brésilien.', 'Actualité nationale brésilienne en portugais (rubrique Brasil).', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.estadao.com.br/", "note": "Site officiel : Estadão", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BR Estadão', SQLERRM;
  END;
  -- BR: Agência Brasil
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'agencia-brasil')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BR' AND (x.domain = 'agenciabrasil.ebc.com.br' OR x.name = 'Agência Brasil'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://agenciabrasil.ebc.com.br/rss/ultimasnoticias/feed.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BR Agência Brasil';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Agência Brasil', 'https://agenciabrasil.ebc.com.br/', 'https://agenciabrasil.ebc.com.br/rss/ultimasnoticias/feed.xml', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'agenciabrasil.ebc.com.br', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Agência Brasil', 'https://agenciabrasil.ebc.com.br/', 'active', 'pt', 'agenciabrasil.ebc.com.br', 'NEWS_AGENCY', 'agencia-brasil', 'organisation', 'Public news agency of Empresa Brasil de Comunicação (EBC).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://agenciabrasil.ebc.com.br/rss/ultimasnoticias/feed.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse publique', 'Empresa Brasil de Comunicação (EBC), entreprise publique', ARRAY['public_state']::text[], NULL,
        'Agence de presse publique de l''Empresa Brasil de Comunicação (EBC).', 'Actualité institutionnelle et nationale brésilienne en portugais.', 'medium', 'Agence publique ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://agenciabrasil.ebc.com.br/", "note": "Site officiel : Agência Brasil", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BR Agência Brasil', SQLERRM;
  END;
  -- AR: Infobae
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'infobae')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AR' AND (x.domain = 'infobae.com' OR x.name = 'Infobae'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.infobae.com/arc/outboundfeeds/rss/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AR Infobae';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Infobae', 'https://www.infobae.com/', 'https://www.infobae.com/arc/outboundfeeds/rss/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'infobae.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Infobae', 'https://www.infobae.com/', 'active', 'es', 'infobae.com', 'ONLINE_NEWS', 'infobae', 'organisation', 'Argentine online news outlet based in Buenos Aires.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.infobae.com/arc/outboundfeeds/rss/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Média d''information argentin en ligne basé à Buenos Aires.', 'Actualité argentine, latino-américaine et internationale en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.infobae.com/", "note": "Site officiel : Infobae", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AR Infobae', SQLERRM;
  END;
  -- AR: Ámbito Financiero
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ambito-financiero')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AR' AND (x.domain = 'ambito.com' OR x.name = 'Ámbito Financiero'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ambito.com/rss/pages/home.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AR Ámbito Financiero';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Ámbito Financiero', 'https://www.ambito.com/', 'https://www.ambito.com/rss/pages/home.xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 21 items, 21 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'ambito.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Ámbito Financiero', 'https://www.ambito.com/', 'active', 'es', 'ambito.com', 'NEWSPAPER', 'ambito-financiero', 'organisation', 'Argentine business and financial daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.ambito.com/rss/pages/home.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien économique et financier argentin.', 'Économie, marchés et politique argentines en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.ambito.com/", "note": "Site officiel : Ámbito Financiero", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AR Ámbito Financiero', SQLERRM;
  END;
  -- CO: El Colombiano
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'el-colombiano')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CO' AND (x.domain = 'elcolombiano.com' OR x.name = 'El Colombiano'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.elcolombiano.com/rss/portada.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CO El Colombiano';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('El Colombiano', 'https://www.elcolombiano.com/', 'https://www.elcolombiano.com/rss/portada.xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'elcolombiano.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'El Colombiano', 'https://www.elcolombiano.com/', 'active', 'es', 'elcolombiano.com', 'NEWSPAPER', 'el-colombiano', 'organisation', 'Daily newspaper published in Medellín, Colombia.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.elcolombiano.com/rss/portada.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien publié à Medellín (Colombie).', 'Actualité d''Antioquia et nationale colombienne en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.elcolombiano.com/", "note": "Site officiel : El Colombiano", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CO El Colombiano', SQLERRM;
  END;
  -- CO: La Silla Vacía
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'la-silla-vacia')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CO' AND (x.domain = 'lasillavacia.com' OR x.name = 'La Silla Vacía'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lasillavacia.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CO La Silla Vacía';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('La Silla Vacía', 'https://www.lasillavacia.com/', 'https://lasillavacia.com/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'lasillavacia.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'La Silla Vacía', 'https://www.lasillavacia.com/', 'active', 'es', 'lasillavacia.com', 'ONLINE_NEWS', 'la-silla-vacia', 'organisation', 'Independent Colombian online outlet covering politics and power.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lasillavacia.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média colombien indépendant en ligne consacré à la politique et au pouvoir.', 'Politique, justice et pouvoir en Colombie, en espagnol.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.lasillavacia.com/", "note": "Site officiel : La Silla Vacía", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CO La Silla Vacía', SQLERRM;
  END;
  -- PE: Andina
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'andina-pe')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PE' AND (x.domain = 'andina.pe' OR x.name = 'Andina'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://andina.pe/agencia/rss.aspx') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PE Andina';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Andina', 'https://andina.pe/', 'https://andina.pe/agencia/rss.aspx', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 20 items, 20 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'andina.pe', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Andina', 'https://andina.pe/', 'active', 'es', 'andina.pe', 'NEWS_AGENCY', 'andina-pe', 'organisation', 'Peruvian state news agency (Agencia Peruana de Noticias Andina).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://andina.pe/agencia/rss.aspx', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse d''État', 'État péruvien (Editora Perú, non vérifié)', ARRAY['public_state']::text[], NULL,
        'Agence de presse d''État péruvienne (Agencia Peruana de Noticias Andina).', 'Actualité gouvernementale et nationale péruvienne en espagnol.', 'medium', 'Agence d''État ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://andina.pe/", "note": "Site officiel : Andina", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PE Andina', SQLERRM;
  END;
  -- PE: Diario Correo
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'diario-correo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PE' AND (x.domain = 'diariocorreo.pe' OR x.name = 'Diario Correo'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://diariocorreo.pe/arc/outboundfeeds/rss/?outputType=xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PE Diario Correo';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Diario Correo', 'https://diariocorreo.pe/', 'https://diariocorreo.pe/arc/outboundfeeds/rss/?outputType=xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'diariocorreo.pe', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Diario Correo', 'https://diariocorreo.pe/', 'active', 'es', 'diariocorreo.pe', 'NEWSPAPER', 'diario-correo', 'organisation', 'Peruvian national daily newspaper with regional editions.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://diariocorreo.pe/arc/outboundfeeds/rss/?outputType=xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien national péruvien avec éditions régionales.', 'Actualité nationale et régionale péruvienne en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://diariocorreo.pe/", "note": "Site officiel : Diario Correo", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PE Diario Correo', SQLERRM;
  END;
  -- PH: The Manila Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'manila-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PH' AND (x.domain = 'manilatimes.net' OR x.name = 'The Manila Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.manilatimes.net/news/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PH The Manila Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Manila Times', 'https://www.manilatimes.net/', 'https://www.manilatimes.net/news/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'manilatimes.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Manila Times', 'https://www.manilatimes.net/', 'active', 'en', 'manilatimes.net', 'NEWSPAPER', 'manila-times', 'organisation', 'English-language Philippine daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.manilatimes.net/news/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien philippin de langue anglaise.', 'Actualité nationale philippine en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.manilatimes.net/", "note": "Site officiel : The Manila Times", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PH The Manila Times', SQLERRM;
  END;
  -- PH: BusinessWorld
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'businessworld-ph')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PH' AND (x.domain = 'bworldonline.com' OR x.name = 'BusinessWorld'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.bworldonline.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PH BusinessWorld';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('BusinessWorld', 'https://www.bworldonline.com/', 'https://www.bworldonline.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'bworldonline.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'BusinessWorld', 'https://www.bworldonline.com/', 'active', 'en', 'bworldonline.com', 'NEWSPAPER', 'businessworld-ph', 'organisation', 'Philippine business daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.bworldonline.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien économique philippin.', 'Économie, entreprises et politique philippines en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.bworldonline.com/", "note": "Site officiel : BusinessWorld", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PH BusinessWorld', SQLERRM;
  END;
  -- TH: Thaiger
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'thaiger')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TH' AND (x.domain = 'thethaiger.com' OR x.name = 'Thaiger'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://thethaiger.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TH Thaiger';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Thaiger', 'https://thethaiger.com/', 'https://thethaiger.com/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'thethaiger.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Thaiger', 'https://thethaiger.com/', 'active', 'en', 'thethaiger.com', 'ONLINE_NEWS', 'thaiger', 'organisation', 'English-language Thai online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://thethaiger.com/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information thaïlandais en ligne de langue anglaise.', 'Actualité thaïlandaise en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://thethaiger.com/", "note": "Site officiel : Thaiger", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TH Thaiger', SQLERRM;
  END;
  -- VN: Dân Trí
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'dan-tri')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'VN' AND (x.domain = 'dantri.com.vn' OR x.name = 'Dân Trí'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://dantri.com.vn/rss/home.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'VN Dân Trí';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'VN';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Dân Trí', 'https://dantri.com.vn/', 'https://dantri.com.vn/rss/home.rss', 'rss', v_cid, 'vi', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 101 items, 101 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'dantri.com.vn', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Dân Trí', 'https://dantri.com.vn/', 'active', 'vi', 'dantri.com.vn', 'ONLINE_NEWS', 'dan-tri', 'organisation', 'Vietnamese-language online newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://dantri.com.vn/rss/home.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne (organe de tutelle non vérifié)', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Journal en ligne vietnamien de langue vietnamienne.', 'Actualité nationale vietnamienne en vietnamien.', 'low', 'Presse vietnamienne sous licence d''un organe de tutelle ; tutelle non vérifiée pour ce profil.', '[{"url": "https://dantri.com.vn/", "note": "Site officiel : Dân Trí", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'VN Dân Trí', SQLERRM;
  END;
  -- TR: Cumhuriyet
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'cumhuriyet')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TR' AND (x.domain = 'cumhuriyet.com.tr' OR x.name = 'Cumhuriyet'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.cumhuriyet.com.tr/rss/son_dakika.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TR Cumhuriyet';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Cumhuriyet', 'https://www.cumhuriyet.com.tr/', 'https://www.cumhuriyet.com.tr/rss/son_dakika.xml', 'rss', v_cid, 'tr', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 101 items, 101 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'cumhuriyet.com.tr', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Cumhuriyet', 'https://www.cumhuriyet.com.tr/', 'active', 'tr', 'cumhuriyet.com.tr', 'NEWSPAPER', 'cumhuriyet', 'organisation', 'Turkish national daily newspaper, founded 1924.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.cumhuriyet.com.tr/rss/son_dakika.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['opposition_aligned']::text[], NULL,
        'Quotidien national turc fondé en 1924, de tradition laïque.', 'Politique et actualité turques en turc.', 'medium', 'Couramment décrit comme critique du gouvernement turc ; ligne et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.cumhuriyet.com.tr/", "note": "Site officiel : Cumhuriyet", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TR Cumhuriyet', SQLERRM;
  END;
  -- TR: Sözcü
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'sozcu')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TR' AND (x.domain = 'sozcu.com.tr' OR x.name = 'Sözcü'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.sozcu.com.tr/feeds-rss-category-sozcu') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TR Sözcü';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Sözcü', 'https://www.sozcu.com.tr/', 'https://www.sozcu.com.tr/feeds-rss-category-sozcu', 'rss', v_cid, 'tr', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 51 items, 51 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'sozcu.com.tr', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Sözcü', 'https://www.sozcu.com.tr/', 'active', 'tr', 'sozcu.com.tr', 'NEWSPAPER', 'sozcu', 'organisation', 'Turkish national daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.sozcu.com.tr/feeds-rss-category-sozcu', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['opposition_aligned']::text[], NULL,
        'Quotidien national turc.', 'Politique et actualité turques en turc.', 'medium', 'Couramment décrit comme critique du gouvernement turc ; ligne et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.sozcu.com.tr/", "note": "Site officiel : Sözcü", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TR Sözcü', SQLERRM;
  END;
  -- ID: CNBC Indonesia
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'cnbc-indonesia')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ID' AND (x.domain = 'cnbcindonesia.com' OR x.name = 'CNBC Indonesia'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.cnbcindonesia.com/news/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ID CNBC Indonesia';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ID';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('CNBC Indonesia', 'https://www.cnbcindonesia.com/', 'https://www.cnbcindonesia.com/news/rss', 'rss', v_cid, 'id', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'cnbcindonesia.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'CNBC Indonesia', 'https://www.cnbcindonesia.com/', 'active', 'id', 'cnbcindonesia.com', 'ONLINE_NEWS', 'cnbc-indonesia', 'organisation', 'Indonesian business and news outlet (CNBC licensee).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.cnbcindonesia.com/news/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média privé sous licence de marque', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Média indonésien d''information économique et générale (licence CNBC).', 'Actualité économique et nationale indonésienne en indonésien.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.cnbcindonesia.com/", "note": "Site officiel : CNBC Indonesia", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ID CNBC Indonesia', SQLERRM;
  END;
  -- ID: JPNN
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'jpnn')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ID' AND (x.domain = 'jpnn.com' OR x.name = 'JPNN'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.jpnn.com/index.php?mib=rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ID JPNN';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ID';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('JPNN', 'https://www.jpnn.com/', 'https://www.jpnn.com/index.php?mib=rss', 'rss', v_cid, 'id', true,
        'Added on owner approval 2026-11-04 (country below 5 live publishers); RSS 101 items, 101 in 3 days, newest 2026-11-04 [added by Claude 2026-11-04, LatAm-Asia 2]', 'jpnn.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'JPNN', 'https://www.jpnn.com/', 'active', 'id', 'jpnn.com', 'ONLINE_NEWS', 'jpnn', 'organisation', 'Indonesian national online news site (Jawa Pos National Network).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.jpnn.com/index.php?mib=rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information national indonésien (Jawa Pos National Network).', 'Actualité nationale indonésienne en indonésien.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.jpnn.com/", "note": "Site officiel : JPNN", "category": "self_description", "accessed_at": "2026-11-04"}]'::jsonb,
        '2026-11-04', '2026-11-04', '2026-11-04', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ID JPNN', SQLERRM;
  END;
  -- CR: La Nación
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'la-nacion-cr')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CR' AND (x.domain = 'nacion.com' OR x.name = 'La Nación'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.nacion.com/arc/outboundfeeds/rss/?outputType=xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CR La Nación';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('La Nación', 'https://www.nacion.com/', 'https://www.nacion.com/arc/outboundfeeds/rss/?outputType=xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Latin America top-up]', 'nacion.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'La Nación', 'https://www.nacion.com/', 'active', 'es', 'nacion.com', 'NEWSPAPER', 'la-nacion-cr', 'organisation', 'Costa Rica''s main daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.nacion.com/arc/outboundfeeds/rss/?outputType=xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Grupo Nación', ARRAY['commercial_generalist']::text[], NULL,
        'Principal quotidien du Costa Rica.', 'Actualité costaricienne et internationale, en espagnol.', 'medium', 'Édité par Grupo Nación ; information publique.', '[{"url": "https://www.nacion.com/", "note": "Site officiel : La Nación", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CR La Nación', SQLERRM;
  END;
  -- CR: The Tico Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'tico-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CR' AND (x.domain = 'ticotimes.net' OR x.name = 'The Tico Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://ticotimes.net/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CR The Tico Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Tico Times', 'https://ticotimes.net/', 'https://ticotimes.net/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Latin America top-up]', 'ticotimes.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Tico Times', 'https://ticotimes.net/', 'active', 'en', 'ticotimes.net', 'ONLINE_NEWS', 'tico-times', 'organisation', 'English-language news site about Costa Rica.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://ticotimes.net/feed', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information en anglais sur le Costa Rica.', 'Actualité costaricienne, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://ticotimes.net/", "note": "Site officiel : The Tico Times", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CR The Tico Times', SQLERRM;
  END;
  -- CU: elTOQUE
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'eltoque')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CU' AND (x.domain = 'eltoque.com' OR x.name = 'elTOQUE'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://eltoque.com/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CU elTOQUE';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('elTOQUE', 'https://eltoque.com/', 'https://eltoque.com/feed', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Latin America top-up]', 'eltoque.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'elTOQUE', 'https://eltoque.com/', 'active', 'es', 'eltoque.com', 'ONLINE_NEWS', 'eltoque', 'organisation', 'Independent Cuban digital media outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://eltoque.com/feed', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média numérique cubain indépendant.', 'Actualité, économie et société cubaines, en espagnol.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://eltoque.com/", "note": "Site officiel : elTOQUE", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CU elTOQUE', SQLERRM;
  END;
  -- PY: La Nación
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'la-nacion-py')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PY' AND (x.domain = 'lanacion.com.py' OR x.name = 'La Nación'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.lanacion.com.py/arc/outboundfeeds/rss/?outputType=xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PY La Nación';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('La Nación', 'https://www.nacion.com/', 'https://www.nacion.com/arc/outboundfeeds/rss/?outputType=xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Latin America top-up]', 'nacion.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'La Nación', 'https://www.nacion.com/', 'active', 'es', 'nacion.com', 'NEWSPAPER', 'la-nacion-cr', 'organisation', 'Costa Rica''s main daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.nacion.com/arc/outboundfeeds/rss/?outputType=xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Grupo Nación', ARRAY['commercial_generalist']::text[], NULL,
        'Principal quotidien du Costa Rica.', 'Actualité costaricienne et internationale, en espagnol.', 'medium', 'Édité par Grupo Nación ; information publique.', '[{"url": "https://www.nacion.com/", "note": "Site officiel : La Nación", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PY La Nación', SQLERRM;
  END;
  -- PA: Newsroom Panama
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'newsroom-panama')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PA' AND (x.domain = 'newsroompanama.com' OR x.name = 'Newsroom Panama'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://newsroompanama.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PA Newsroom Panama';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Newsroom Panama', 'https://newsroompanama.com/', 'https://newsroompanama.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Latin America top-up]', 'newsroompanama.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Newsroom Panama', 'https://newsroompanama.com/', 'active', 'en', 'newsroompanama.com', 'ONLINE_NEWS', 'newsroom-panama', 'organisation', 'English-language news site about Panama.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://newsroompanama.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information en anglais sur le Panama.', 'Actualité panaméenne, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://newsroompanama.com/", "note": "Site officiel : Newsroom Panama", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PA Newsroom Panama', SQLERRM;
  END;
  -- UY: Semanario Brecha
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'brecha')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'UY' AND (x.domain = 'brecha.com.uy' OR x.name = 'Semanario Brecha'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://brecha.com.uy/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'UY Semanario Brecha';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'UY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Semanario Brecha', 'https://brecha.com.uy/', 'https://brecha.com.uy/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 100 items, weekly (newest 10-30 at check); strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, Latin America top-up]', 'brecha.com.uy', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Semanario Brecha', 'https://brecha.com.uy/', 'active', 'es', 'brecha.com.uy', 'MAGAZINE', 'brecha', 'organisation', 'Uruguayan left-wing weekly, run as a cooperative.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://brecha.com.uy/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Coopérative de presse', 'Cooperativa de trabajadores de Brecha', ARRAY['independent']::text[], NULL,
        'Hebdomadaire uruguayen de gauche, géré en coopérative.', 'Politique, société et culture uruguayennes, en espagnol.', 'low', 'Hebdomadaire fondé en 1985, géré en coopérative ; information publique, non vérifiée en détail pour ce profil.', '[{"url": "https://brecha.com.uy/", "note": "Site officiel : Semanario Brecha", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'UY Semanario Brecha', SQLERRM;
  END;
  -- LK: Newswire
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'newswire-lk')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LK' AND (x.domain = 'newswire.lk' OR x.name = 'Newswire'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.newswire.lk/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LK Newswire';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Newswire', 'https://www.newswire.lk/', 'https://www.newswire.lk/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, all in 3 days, newest 2026-11-05; strict XML + Node fetch OK [added by Claude 2026-11-05, LK-PS-JO top-up]', 'newswire.lk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Newswire', 'https://www.newswire.lk/', 'active', 'en', 'newswire.lk', 'ONLINE_NEWS', 'newswire-lk', 'organisation', 'Sri Lankan English-language news website.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.newswire.lk/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information srilankais en anglais.', 'Actualité nationale (transports, politique, économie), en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.newswire.lk/", "note": "Site officiel : Newswire", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LK Newswire', SQLERRM;
  END;
  -- PS: Quds News Network
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'quds-news-network')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PS' AND (x.domain = 'qudsn.co' OR x.name = 'Quds News Network'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://qudsn.co/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PS Quds News Network';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Quds News Network', 'https://qudsn.co/', 'https://qudsn.co/feed', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 51 items, all in 3 days, newest 2026-11-05; strict XML + Node fetch OK; robots allows (search=yes, ai-train=no) [added by Claude 2026-11-05, LK-PS-JO top-up]', 'qudsn.co', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Quds News Network', 'https://qudsn.co/', 'active', 'ar', 'qudsn.co', 'ONLINE_NEWS', 'quds-news-network', 'organisation', 'Palestinian Arabic-language news network that describes itself as independent.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://qudsn.co/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Réseau palestinien d’information en ligne se présentant comme indépendant.', 'Couverture de la Cisjordanie, Jérusalem et Gaza (colonisation, arrestations, politique), en arabe.', 'low', 'Se présente comme indépendant ; des responsables israéliens et certains analystes le décrivent comme proche du Hamas (non vérifié pour ce profil) ; classement à faible confiance, à réviser.', '[{"url": "https://qudsn.co/", "note": "Site officiel : Quds News Network", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PS Quds News Network', SQLERRM;
  END;
  -- JO: 7iber
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = '7iber')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'JO' AND (x.domain = '7iber.com' OR x.name = '7iber'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.7iber.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'JO 7iber';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'JO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('7iber', 'https://www.7iber.com/', 'https://www.7iber.com/feed/', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 50 items, 3 in 3 days, newest 2026-11-04; strict XML + Node fetch OK; robots allows (search=yes, ai-train=no) [added by Claude 2026-11-05, LK-PS-JO top-up]', '7iber.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, '7iber', 'https://www.7iber.com/', 'active', 'ar', '7iber.com', 'MAGAZINE', '7iber', 'organisation', 'Independent Jordanian online magazine (Arabic) known for in-depth reporting and analysis.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.7iber.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média indépendant en ligne', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Magazine jordanien indépendant en ligne, connu pour ses enquêtes et analyses.', 'Enquêtes, politique régionale, droits, société, en arabe ; publication peu fréquente.', 'low', 'Se présente comme média indépendant ; financement et propriétaire non vérifiés pour ce profil.', '[{"url": "https://www.7iber.com/", "note": "Site officiel : 7iber", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'JO 7iber', SQLERRM;
  END;
  -- LI: lie:zeit
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'lie-zeit')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LI' AND (x.domain = 'lie-zeit.li' OR x.name = 'lie:zeit'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.lie-zeit.li/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LI lie:zeit';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LI';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('lie:zeit', 'https://www.lie-zeit.li/', 'https://www.lie-zeit.li/feed/', 'rss', v_cid, 'de', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, microstates top-up]', 'lie-zeit.li', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'lie:zeit', 'https://www.lie-zeit.li/', 'active', 'de', 'lie-zeit.li', 'MAGAZINE', 'lie-zeit', 'organisation', 'Liechtenstein monthly magazine with a news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.lie-zeit.li/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse magazine privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Magazine mensuel du Liechtenstein, avec un site d''actualité.', 'Politique, économie et société du Liechtenstein, en allemand.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.lie-zeit.li/", "note": "Site officiel : lie:zeit", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LI lie:zeit', SQLERRM;
  END;
  -- WS: Samoa Global News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'samoa-global-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'WS' AND (x.domain = 'samoaglobalnews.com' OR x.name = 'Samoa Global News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://samoaglobalnews.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'WS Samoa Global News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'WS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Samoa Global News', 'https://samoaglobalnews.com/', 'https://samoaglobalnews.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, microstates top-up]', 'samoaglobalnews.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Samoa Global News', 'https://samoaglobalnews.com/', 'active', 'en', 'samoaglobalnews.com', 'ONLINE_NEWS', 'samoa-global-news', 'organisation', 'Samoan online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://samoaglobalnews.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information samoan.', 'Actualité des Samoa, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://samoaglobalnews.com/", "note": "Site officiel : Samoa Global News", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'WS Samoa Global News', SQLERRM;
  END;
  -- TO: Talanoa 'o Tonga
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'talanoa-o-tonga')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TO' AND (x.domain = 'talanoaotonga.to' OR x.name = 'Talanoa ''o Tonga'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://talanoaotonga.to/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TO Talanoa ''o Tonga';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Talanoa ''o Tonga', 'https://talanoaotonga.to/', 'https://talanoaotonga.to/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, newest 11-01 (slow); strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, microstates top-up]', 'talanoaotonga.to', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Talanoa ''o Tonga', 'https://talanoaotonga.to/', 'active', 'en', 'talanoaotonga.to', 'ONLINE_NEWS', 'talanoa-o-tonga', 'organisation', 'Tongan online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://talanoaotonga.to/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information tongien.', 'Actualité des Tonga, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://talanoaotonga.to/", "note": "Site officiel : Talanoa ''o Tonga", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TO Talanoa ''o Tonga', SQLERRM;
  END;
  -- SA: Okaz
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'okaz')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SA' AND (x.domain = 'okaz.com.sa' OR x.name = 'Okaz'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.okaz.com.sa/rssFeed/0') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SA Okaz';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Okaz', 'https://www.okaz.com.sa/', 'https://www.okaz.com.sa/rssFeed/0', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'okaz.com.sa', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Okaz', 'https://www.okaz.com.sa/', 'active', 'ar', 'okaz.com.sa', 'NEWSPAPER', 'okaz', 'organisation', 'Saudi Arabic-language daily newspaper published in Jeddah.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.okaz.com.sa/rssFeed/0', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Okaz Organization for Press and Publication (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien saoudien de langue arabe publié à Djeddah.', 'Actualité saoudienne, régionale et internationale en arabe.', 'low', 'Quotidien privé dans un environnement médiatique saoudien étroitement encadré ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.okaz.com.sa/", "note": "Site officiel : Okaz", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SA Okaz', SQLERRM;
  END;
  -- JO: Roya News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'roya-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'JO' AND (x.domain = 'royanews.tv' OR x.name = 'Roya News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.royanews.tv/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'JO Roya News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'JO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Roya News', 'https://www.royanews.tv/', 'https://www.royanews.tv/rss', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); Atom 25 entries, newest 2026-11-04 [added by Claude 2026-11-03, Middle East 1]', 'royanews.tv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Roya News', 'https://www.royanews.tv/', 'active', 'ar', 'royanews.tv', 'TV', 'roya-news', 'organisation', 'News site of Roya TV, a private Jordanian television channel.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.royanews.tv/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision privée', 'Roya Media Group (non vérifié)', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information de la chaîne de télévision privée jordanienne Roya.', 'Actualité jordanienne, régionale et internationale en arabe.', 'low', 'Chaîne privée ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.royanews.tv/", "note": "Site officiel : Roya News", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'JO Roya News', SQLERRM;
  END;
  -- BH: Al Bilad
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'al-bilad-bahrain')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BH' AND (x.domain = 'albiladpress.com' OR x.name = 'Al Bilad'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.albiladpress.com/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BH Al Bilad';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Al Bilad', 'https://www.albiladpress.com/', 'https://www.albiladpress.com/rss', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-04 [added by Claude 2026-11-03, Middle East 1]', 'albiladpress.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Al Bilad', 'https://www.albiladpress.com/', 'active', 'ar', 'albiladpress.com', 'NEWSPAPER', 'al-bilad-bahrain', 'organisation', 'Bahraini Arabic-language daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.albiladpress.com/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien bahreïni de langue arabe.', 'Actualité bahreïnie et du Golfe en arabe.', 'low', 'Quotidien privé dans un environnement médiatique étroitement encadré ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.albiladpress.com/", "note": "Site officiel : Al Bilad", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BH Al Bilad', SQLERRM;
  END;
  -- KW: Arab Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'arab-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KW' AND (x.domain = 'arabtimesonline.com' OR x.name = 'Arab Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.arabtimesonline.com/rssFeed/0/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KW Arab Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Arab Times', 'https://www.arabtimesonline.com/', 'https://www.arabtimesonline.com/rssFeed/0/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 100 items, 100 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'arabtimesonline.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Arab Times', 'https://www.arabtimesonline.com/', 'active', 'en', 'arabtimesonline.com', 'NEWSPAPER', 'arab-times', 'organisation', 'Kuwaiti English-language daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.arabtimesonline.com/rssFeed/0/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien koweïtien de langue anglaise.', 'Actualité koweïtienne et du Golfe en anglais, avec une large place pour les communautés expatriées.', 'low', 'Quotidien privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.arabtimesonline.com/", "note": "Site officiel : Arab Times", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KW Arab Times', SQLERRM;
  END;
  -- KW: Al Rai
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'al-rai')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KW' AND (x.domain = 'alraimedia.com' OR x.name = 'Al Rai'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.alraimedia.com/rssFeed/0/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KW Al Rai';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Al Rai', 'https://www.alraimedia.com/', 'https://www.alraimedia.com/rssFeed/0/', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-04 [added by Claude 2026-11-03, Middle East 1]', 'alraimedia.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Al Rai', 'https://www.alraimedia.com/', 'active', 'ar', 'alraimedia.com', 'NEWSPAPER', 'al-rai', 'organisation', 'Kuwaiti Arabic-language daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.alraimedia.com/rssFeed/0/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien koweïtien de langue arabe.', 'Actualité koweïtienne, régionale et internationale en arabe.', 'low', 'Quotidien privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.alraimedia.com/", "note": "Site officiel : Al Rai", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KW Al Rai', SQLERRM;
  END;
  -- QA: Gulf Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'gulf-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'QA' AND (x.domain = 'gulf-times.com' OR x.name = 'Gulf Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.gulf-times.com/rssFeed/8') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'QA Gulf Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'QA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Gulf Times', 'https://www.gulf-times.com/', 'https://www.gulf-times.com/rssFeed/8', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS Qatar section, 100 items, newest 2026-11-04 [added by Claude 2026-11-03, Middle East 1]', 'gulf-times.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Gulf Times', 'https://www.gulf-times.com/', 'active', 'en', 'gulf-times.com', 'NEWSPAPER', 'gulf-times', 'organisation', 'Qatari English-language daily newspaper (Qatar section feed).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.gulf-times.com/rssFeed/8', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien qatari de langue anglaise ; flux de la rubrique Qatar.', 'Actualité nationale qatarie en anglais.', 'low', 'Quotidien privé dans un environnement médiatique encadré ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.gulf-times.com/", "note": "Site officiel : Gulf Times", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'QA Gulf Times', SQLERRM;
  END;
  -- PS: Al-Quds
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'al-quds')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'PS' AND (x.domain = 'alquds.com' OR x.name = 'Al-Quds'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.alquds.com/ar/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'PS Al-Quds';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'PS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Al-Quds', 'https://www.alquds.com/', 'https://www.alquds.com/ar/rss', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'alquds.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Al-Quds', 'https://www.alquds.com/', 'active', 'ar', 'alquds.com', 'NEWSPAPER', 'al-quds', 'organisation', 'Palestinian Arabic-language daily newspaper published in Jerusalem.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.alquds.com/ar/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien palestinien de langue arabe publié à Jérusalem.', 'Actualité palestinienne, régionale et internationale en arabe.', 'low', 'Quotidien privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.alquds.com/", "note": "Site officiel : Al-Quds", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'PS Al-Quds', SQLERRM;
  END;
  -- SY: Enab Baladi
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'enab-baladi')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SY' AND (x.domain = 'enabbaladi.net' OR x.name = 'Enab Baladi'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.enabbaladi.net/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SY Enab Baladi';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Enab Baladi', 'https://www.enabbaladi.net/', 'https://www.enabbaladi.net/feed/', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 19 items, 19 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'enabbaladi.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Enab Baladi', 'https://www.enabbaladi.net/', 'active', 'ar', 'enabbaladi.net', 'ONLINE_NEWS', 'enab-baladi', 'organisation', 'Syrian independent news outlet founded in 2011.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.enabbaladi.net/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média indépendant', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Média syrien fondé en 2011 à Daraya pendant le soulèvement.', 'Actualité politique, humanitaire et sociale syrienne en arabe.', 'low', 'Se présente comme média indépendant ; financement et gouvernance non vérifiés pour ce profil.', '[{"url": "https://www.enabbaladi.net/", "note": "Site officiel : Enab Baladi", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SY Enab Baladi', SQLERRM;
  END;
  -- SY: Syria TV
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'syria-tv')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SY' AND (x.domain = 'syria.tv' OR x.name = 'Syria TV'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.syria.tv/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SY Syria TV';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Syria TV', 'https://www.syria.tv/', 'https://www.syria.tv/rss', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 110 items, 110 in 3 days, newest 2026-11-04 [added by Claude 2026-11-03, Middle East 1]', 'syria.tv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Syria TV', 'https://www.syria.tv/', 'active', 'ar', 'syria.tv', 'TV', 'syria-tv', 'organisation', 'Syrian television channel and news site founded by opposition figures.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.syria.tv/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision privée', 'Non vérifié (financement qatari rapporté, non vérifié)', ARRAY['editorially_mixed']::text[], NULL,
        'Chaîne de télévision syrienne lancée par des figures de l''opposition ; financement qatari rapporté (non vérifié).', 'Actualité syrienne en arabe : gouvernance, sécurité, société.', 'low', 'Origine liée à l''opposition ; financement et ligne actuelle non vérifiés pour ce profil.', '[{"url": "https://www.syria.tv/", "note": "Site officiel : Syria TV", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SY Syria TV', SQLERRM;
  END;
  -- SY: North Press Agency
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'north-press-agency')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SY' AND (x.domain = 'npasyria.com' OR x.name = 'North Press Agency'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://npasyria.com/en/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SY North Press Agency';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('North Press Agency', 'https://npasyria.com/en/', 'https://npasyria.com/en/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'npasyria.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'North Press Agency', 'https://npasyria.com/en/', 'active', 'en', 'npasyria.com', 'NEWS_AGENCY', 'north-press-agency', 'organisation', 'News agency based in Qamishli, north-east Syria.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://npasyria.com/en/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse privée', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Agence de presse basée à Qamichli, dans le nord-est de la Syrie.', 'Actualité du nord-est syrien et de la Syrie en anglais.', 'low', 'Basée dans la zone sous administration autonome du nord-est ; propriétaire et ligne non vérifiés pour ce profil.', '[{"url": "https://npasyria.com/en/", "note": "Site officiel : North Press Agency", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SY North Press Agency', SQLERRM;
  END;
  -- SY: Al-Watan Syria
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'al-watan-syria')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SY' AND (x.domain = 'alwatan.sy' OR x.name = 'Al-Watan Syria'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.alwatan.sy/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SY Al-Watan Syria';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Al-Watan Syria', 'https://www.alwatan.sy/', 'https://www.alwatan.sy/feed', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 30 items, 30 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'alwatan.sy', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Al-Watan Syria', 'https://www.alwatan.sy/', 'active', 'ar', 'alwatan.sy', 'NEWSPAPER', 'al-watan-syria', 'organisation', 'Syrian Arabic-language daily newspaper published in Damascus.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.alwatan.sy/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['editorially_mixed']::text[], NULL,
        'Quotidien privé de Damas, historiquement proche du pouvoir sous l''ancien régime.', 'Actualité syrienne en arabe : services publics, économie, régions.', 'low', 'Historiquement pro-gouvernemental ; propriétaire et ligne actuels non vérifiés pour ce profil.', '[{"url": "https://www.alwatan.sy/", "note": "Site officiel : Al-Watan Syria", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SY Al-Watan Syria', SQLERRM;
  END;
  -- YE: Yemen Shabab
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'yemen-shabab')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'YE' AND (x.domain = 'yemenshabab.net' OR x.name = 'Yemen Shabab'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://yemenshabab.net/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'YE Yemen Shabab';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'YE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Yemen Shabab', 'https://yemenshabab.net/', 'https://yemenshabab.net/rss', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 150 items, 32 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'yemenshabab.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Yemen Shabab', 'https://yemenshabab.net/', 'active', 'ar', 'yemenshabab.net', 'TV', 'yemen-shabab', 'organisation', 'Yemeni television channel and news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://yemenshabab.net/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision privée', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Chaîne de télévision yéménite, rapportée proche du parti Islah (non vérifié).', 'Actualité yéménite en arabe : guerre, sécurité, gouvernement.', 'low', 'Proximité rapportée avec le parti Islah ; propriétaire et ligne non vérifiés pour ce profil.', '[{"url": "https://yemenshabab.net/", "note": "Site officiel : Yemen Shabab", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'YE Yemen Shabab', SQLERRM;
  END;
  -- YE: Yemen Online
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'yemen-online')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'YE' AND (x.domain = 'yemenonline.info' OR x.name = 'Yemen Online'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.yemenonline.info/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'YE Yemen Online';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'YE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Yemen Online', 'https://www.yemenonline.info/', 'https://www.yemenonline.info/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 3 live publishers); RSS 21 items, 21 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Middle East 1]', 'yemenonline.info', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Yemen Online', 'https://www.yemenonline.info/', 'active', 'en', 'yemenonline.info', 'ONLINE_NEWS', 'yemen-online', 'organisation', 'Yemeni English-language online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.yemenonline.info/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d''information yéménite en anglais.', 'Actualité yéménite et régionale en anglais.', 'low', 'Propriétaire et ligne non vérifiés pour ce profil.', '[{"url": "https://www.yemenonline.info/", "note": "Site officiel : Yemen Online", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'YE Yemen Online', SQLERRM;
  END;
  -- MU: Mauritius Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'mauritius-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MU' AND (x.domain = 'mauritiustimes.com' OR x.name = 'Mauritius Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.mauritiustimes.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MU Mauritius Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Mauritius Times', 'https://www.mauritiustimes.com/', 'https://www.mauritiustimes.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, weekly edition posted 11-03; feed redirects to follow.it (publisher choice); labels +0200, possibly 2 h off; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, MU-MG top-up]', 'mauritiustimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Mauritius Times', 'https://www.mauritiustimes.com/', 'active', 'en', 'mauritiustimes.com', 'NEWSPAPER', 'mauritius-times', 'organisation', 'Mauritian weekly newspaper founded in 1954.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.mauritiustimes.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Hebdomadaire mauricien fondé en 1954.', 'Politique, société et histoire mauriciennes, en anglais et en français.', 'low', 'Hebdomadaire fondé en 1954 ; propriétaire actuel non vérifié pour ce profil.', '[{"url": "https://www.mauritiustimes.com/", "note": "Site officiel : Mauritius Times", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MU Mauritius Times', SQLERRM;
  END;
  -- EC: Primicias
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'primicias')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'EC' AND (x.domain = 'primicias.ec' OR x.name = 'Primicias'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.primicias.ec/sitemap-google-news.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'EC Primicias';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'EC';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Primicias', 'https://www.primicias.ec/', 'https://www.primicias.ec/sitemap-google-news.xml', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); sitemap-news 174 items, 166 in 3 days; Google News sitemap parsed with the worker parseSitemapNews from the worker image; robots allows; dates carry correct zone offsets [added by Claude 2026-11-05, news-sitemap top-up]', 'primicias.ec', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Primicias', 'https://www.primicias.ec/', 'active', 'es', 'primicias.ec', 'ONLINE_NEWS', 'primicias', 'organisation', 'Ecuadorian digital news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.primicias.ec/sitemap-google-news.xml', 'sitemap-news', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Média numérique équatorien d''information.', 'Actualité équatorienne et internationale, en espagnol.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.primicias.ec/", "note": "Site officiel : Primicias", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'EC Primicias', SQLERRM;
  END;
  -- MV: Edition.mv
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'edition-mv')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MV' AND (x.domain = 'edition.mv' OR x.name = 'Edition.mv'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://edition.mv/news-sitemap.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MV Edition.mv';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MV';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Edition.mv', 'https://edition.mv/', 'https://edition.mv/news-sitemap.xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); sitemap-news 62 items, all in 3 days; Google News sitemap parsed with the worker parseSitemapNews from the worker image; robots allows; dates carry correct zone offsets [added by Claude 2026-11-05, news-sitemap top-up]', 'edition.mv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Edition.mv', 'https://edition.mv/', 'active', 'en', 'edition.mv', 'ONLINE_NEWS', 'edition-mv', 'organisation', 'English-language Maldivian news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://edition.mv/news-sitemap.xml', 'sitemap-news', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information maldivien en anglais.', 'Actualité des Maldives, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://edition.mv/", "note": "Site officiel : Edition.mv", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MV Edition.mv', SQLERRM;
  END;
  -- AE: WAM (Emirates News Agency)
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'wam')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AE' AND (x.domain = 'wam.ae' OR x.name = 'WAM (Emirates News Agency)'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.wam.ae/en/sitemap/news.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AE WAM (Emirates News Agency)';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('WAM (Emirates News Agency)', 'https://www.wam.ae/en', 'https://www.wam.ae/en/sitemap/news.xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); sitemap-news 208 items, all in 3 days; Google News sitemap parsed with the worker parseSitemapNews from the worker image; robots allows; dates carry correct zone offsets [added by Claude 2026-11-05, news-sitemap top-up]', 'wam.ae', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'WAM (Emirates News Agency)', 'https://www.wam.ae/en', 'active', 'en', 'wam.ae', 'NEWS_AGENCY', 'wam', 'organisation', 'The United Arab Emirates'' state news agency.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.wam.ae/en/sitemap/news.xml', 'sitemap-news', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse d''État', 'Gouvernement des Émirats arabes unis (National Media Office)', ARRAY['public_state']::text[], NULL,
        'Agence de presse officielle des Émirats arabes unis.', 'Communiqués et actualités officiels des Émirats, en anglais.', 'high', 'Agence de presse officielle de l''État ; information publique.', '[{"url": "https://www.wam.ae/en", "note": "Site officiel : WAM (Emirates News Agency)", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AE WAM (Emirates News Agency)', SQLERRM;
  END;
  -- BZ: The San Pedro Sun
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'san-pedro-sun')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BZ' AND (x.domain = 'sanpedrosun.com' OR x.name = 'The San Pedro Sun'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.sanpedrosun.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BZ The San Pedro Sun';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The San Pedro Sun', 'https://www.sanpedrosun.com/', 'https://www.sanpedrosun.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 12 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'sanpedrosun.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The San Pedro Sun', 'https://www.sanpedrosun.com/', 'active', 'en', 'sanpedrosun.com', 'NEWSPAPER', 'san-pedro-sun', 'organisation', 'Weekly newspaper from San Pedro, Ambergris Caye, Belize.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.sanpedrosun.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Hebdomadaire de San Pedro (Ambergris Caye, Belize).', 'Actualité locale et nationale du Belize, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.sanpedrosun.com/", "note": "Site officiel : The San Pedro Sun", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BZ The San Pedro Sun', SQLERRM;
  END;
  -- BZ: 7 News Belize
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = '7-news-belize')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BZ' AND (x.domain = '7newsbelize.com' OR x.name = '7 News Belize'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.7newsbelize.com/rss.php') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BZ 7 News Belize';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BZ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('7 News Belize', 'https://www.7newsbelize.com/', 'https://www.7newsbelize.com/rss.php', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 13 items, all in 3 days; date-only stamps (00:00 +0000) -> label_time_zone America/Belize; strict XML + Node fetch OK; robots allows [added by Claude 2026-11-05, remaining-at-3 top-up]', '7newsbelize.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, '7 News Belize', 'https://www.7newsbelize.com/', 'active', 'en', '7newsbelize.com', 'TV', '7-news-belize', 'organisation', 'Belize''s evening television newscast.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.7newsbelize.com/rss.php', 'rss', '{"label_time_zone": "America/Belize"}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Télévision privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal télévisé du soir du Belize (chaîne 7).', 'Actualité bélizienne, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.7newsbelize.com/", "note": "Site officiel : 7 News Belize", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BZ 7 News Belize', SQLERRM;
  END;
  -- GY: iNews Guyana
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'inews-guyana')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GY' AND (x.domain = 'inewsguyana.com' OR x.name = 'iNews Guyana'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.inewsguyana.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GY iNews Guyana';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GY';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('iNews Guyana', 'https://www.inewsguyana.com/', 'https://www.inewsguyana.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'inewsguyana.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'iNews Guyana', 'https://www.inewsguyana.com/', 'active', 'en', 'inewsguyana.com', 'ONLINE_NEWS', 'inews-guyana', 'organisation', 'Guyanese online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.inewsguyana.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information guyanien.', 'Actualité du Guyana, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.inewsguyana.com/", "note": "Site officiel : iNews Guyana", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GY iNews Guyana', SQLERRM;
  END;
  -- SR: Starnieuws
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'starnieuws')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SR' AND (x.domain = 'starnieuws.com' OR x.name = 'Starnieuws'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.starnieuws.com/rss/starnieuws.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SR Starnieuws';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Starnieuws', 'https://www.starnieuws.com/', 'https://www.starnieuws.com/rss/starnieuws.rss', 'rss', v_cid, 'nl', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 14 items, all in 3 days; labels are UTC (checked); strict XML + Node fetch OK; robots allows [added by Claude 2026-11-05, remaining-at-3 top-up]', 'starnieuws.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Starnieuws', 'https://www.starnieuws.com/', 'active', 'nl', 'starnieuws.com', 'ONLINE_NEWS', 'starnieuws', 'organisation', 'Surinamese online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.starnieuws.com/rss/starnieuws.rss', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information surinamien.', 'Actualité du Suriname, en néerlandais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.starnieuws.com/", "note": "Site officiel : Starnieuws", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SR Starnieuws', SQLERRM;
  END;
  -- SR: Suriname Herald
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'suriname-herald')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SR' AND (x.domain = 'srherald.com' OR x.name = 'Suriname Herald'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.srherald.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SR Suriname Herald';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Suriname Herald', 'https://www.srherald.com/', 'https://www.srherald.com/feed/', 'rss', v_cid, 'nl', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'srherald.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Suriname Herald', 'https://www.srherald.com/', 'active', 'nl', 'srherald.com', 'ONLINE_NEWS', 'suriname-herald', 'organisation', 'Surinamese online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.srherald.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information surinamien.', 'Actualité du Suriname, en néerlandais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.srherald.com/", "note": "Site officiel : Suriname Herald", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SR Suriname Herald', SQLERRM;
  END;
  -- TJ: Radio Ozodi
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-ozodi')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TJ' AND (x.domain = 'ozodi.org' OR x.name = 'Radio Ozodi'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.ozodi.org/api/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TJ Radio Ozodi';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TJ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio Ozodi', 'https://www.ozodi.org/', 'https://www.ozodi.org/api/', 'rss', v_cid, 'tg', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, 16 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'ozodi.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio Ozodi', 'https://www.ozodi.org/', 'active', 'tg', 'ozodi.org', 'RADIO', 'radio-ozodi', 'organisation', 'Tajik service of Radio Free Europe/Radio Liberty.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.ozodi.org/api/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'RFE/RL (financement du gouvernement des États-Unis, USAGM)', ARRAY['public_state']::text[], NULL,
        'Service tadjik de Radio Free Europe/Radio Liberty.', 'Actualité du Tadjikistan, en tadjik.', 'high', 'RFE/RL est financée par le gouvernement américain via l''USAGM ; information publique.', '[{"url": "https://www.ozodi.org/", "note": "Site officiel : Radio Ozodi", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TJ Radio Ozodi', SQLERRM;
  END;
  -- TM: Radio Azatlyk
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-azatlyk')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TM' AND (x.domain = 'azathabar.com' OR x.name = 'Radio Azatlyk'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.azathabar.com/api/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TM Radio Azatlyk';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio Azatlyk', 'https://www.azathabar.com/', 'https://www.azathabar.com/api/', 'rss', v_cid, 'tk', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'azathabar.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio Azatlyk', 'https://www.azathabar.com/', 'active', 'tk', 'azathabar.com', 'RADIO', 'radio-azatlyk', 'organisation', 'Turkmen service of Radio Free Europe/Radio Liberty.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.azathabar.com/api/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'RFE/RL (financement du gouvernement des États-Unis, USAGM)', ARRAY['public_state']::text[], NULL,
        'Service turkmène de Radio Free Europe/Radio Liberty.', 'Actualité du Turkménistan, en turkmène.', 'high', 'RFE/RL est financée par le gouvernement américain via l''USAGM ; information publique.', '[{"url": "https://www.azathabar.com/", "note": "Site officiel : Radio Azatlyk", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TM Radio Azatlyk', SQLERRM;
  END;
  -- MM: RFA Burmese
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rfa-burmese')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MM' AND (x.domain = 'rfa.org' OR x.name = 'RFA Burmese'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.rfa.org/burmese/RSS') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MM RFA Burmese';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('RFA Burmese', 'https://www.rfa.org/burmese/', 'https://www.rfa.org/burmese/RSS', 'rss', v_cid, 'my', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 30 items, 11 in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'rfa.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'RFA Burmese', 'https://www.rfa.org/burmese/', 'active', 'my', 'rfa.org', 'RADIO', 'rfa-burmese', 'organisation', 'Radio Free Asia''s Burmese-language service.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.rfa.org/burmese/RSS', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'Radio Free Asia (financement du gouvernement des États-Unis, USAGM)', ARRAY['public_state']::text[], NULL,
        'Service birman de Radio Free Asia.', 'Actualité de la Birmanie, en birman.', 'high', 'Radio Free Asia est financée par le gouvernement américain via l''USAGM ; information publique.', '[{"url": "https://www.rfa.org/burmese/", "note": "Site officiel : RFA Burmese", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MM RFA Burmese', SQLERRM;
  END;
  -- MM: Global New Light of Myanmar
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'global-new-light-of-myanmar')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MM' AND (x.domain = 'gnlm.com.mm' OR x.name = 'Global New Light of Myanmar'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.gnlm.com.mm/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MM Global New Light of Myanmar';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Global New Light of Myanmar', 'https://www.gnlm.com.mm/', 'https://www.gnlm.com.mm/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'gnlm.com.mm', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Global New Light of Myanmar', 'https://www.gnlm.com.mm/', 'active', 'en', 'gnlm.com.mm', 'NEWSPAPER', 'global-new-light-of-myanmar', 'organisation', 'Myanmar''s state-run English-language newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.gnlm.com.mm/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse d''État', 'Ministère de l''Information (Birmanie)', ARRAY['public_state']::text[], NULL,
        'Quotidien d''État birman en anglais, voix officielle du régime militaire.', 'Communiqués et actualités officiels de l''État birman, en anglais.', 'high', 'Journal d''État publié sous l''autorité du ministère de l''Information ; information publique.', '[{"url": "https://www.gnlm.com.mm/", "note": "Site officiel : Global New Light of Myanmar", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MM Global New Light of Myanmar', SQLERRM;
  END;
  -- MK: Nova Makedonija
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'nova-makedonija')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MK' AND (x.domain = 'novamakedonija.com.mk' OR x.name = 'Nova Makedonija'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.novamakedonija.com.mk/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MK Nova Makedonija';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MK';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Nova Makedonija', 'https://www.novamakedonija.com.mk/', 'https://www.novamakedonija.com.mk/feed/', 'rss', v_cid, 'mk', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all in 3 days; strict XML + Node fetch from worker image OK; robots allows; dates carry correct zone labels [added by Claude 2026-11-05, remaining-at-3 top-up]', 'novamakedonija.com.mk', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Nova Makedonija', 'https://www.novamakedonija.com.mk/', 'active', 'mk', 'novamakedonija.com.mk', 'NEWSPAPER', 'nova-makedonija', 'organisation', 'North Macedonian daily newspaper, founded in 1944.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.novamakedonija.com.mk/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien macédonien fondé en 1944.', 'Actualité de la Macédoine du Nord, en macédonien.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.novamakedonija.com.mk/", "note": "Site officiel : Nova Makedonija", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MK Nova Makedonija', SQLERRM;
  END;
  -- SB: Solomon Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'solomon-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SB' AND (x.domain = 'solomontimes.com' OR x.name = 'Solomon Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.solomontimes.com/rss/latest-news.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SB Solomon Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SB';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Solomon Times', 'https://www.solomontimes.com/', 'https://www.solomontimes.com/rss/latest-news.xml', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, 15 in 3 days; labels are UTC (checked against article page); strict XML + Node fetch OK; robots allows [added by Claude 2026-11-05, remaining-at-3 top-up]', 'solomontimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Solomon Times', 'https://www.solomontimes.com/', 'active', 'en', 'solomontimes.com', 'ONLINE_NEWS', 'solomon-times', 'organisation', 'Solomon Islands online news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.solomontimes.com/rss/latest-news.xml', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information des Îles Salomon.', 'Actualité des Îles Salomon, en anglais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://www.solomontimes.com/", "note": "Site officiel : Solomon Times", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SB Solomon Times', SQLERRM;
  END;
  -- ER: BBC Tigrinya
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'bbc-tigrinya')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ER' AND (x.domain = 'bbc.com' OR x.name = 'BBC Tigrinya'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://feeds.bbci.co.uk/tigrinya/rss.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ER BBC Tigrinya';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ER';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('BBC Tigrinya', 'https://www.bbc.com/tigrinya', 'https://feeds.bbci.co.uk/tigrinya/rss.xml', 'rss', v_cid, 'ti', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 60 items, 13 in 3 days, 22 of 60 mention Eritrea (rest Tigray/Ethiopia/world); live page undated -> fetch_time; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, SC-ER top-up]', 'bbc.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'BBC Tigrinya', 'https://www.bbc.com/tigrinya', 'active', 'ti', 'bbc.com', 'TV', 'bbc-tigrinya', 'organisation', 'BBC World Service''s Tigrinya-language service, covering Eritrea and Tigray.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://feeds.bbci.co.uk/tigrinya/rss.xml', 'rss', '{"undated": "fetch_time"}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'BBC (Royaume-Uni)', ARRAY['public_state']::text[], NULL,
        'Service en tigrigna de la BBC World Service, couvrant l''Érythrée et le Tigré.', 'Actualité de l''Érythrée, du Tigré et internationale, en tigrigna.', 'high', 'Service de la BBC World Service, financé par le Royaume-Uni ; information publique.', '[{"url": "https://www.bbc.com/tigrinya", "note": "Site officiel : BBC Tigrinya", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ER BBC Tigrinya', SQLERRM;
  END;
  -- OM: Al Roya
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'al-roya-om')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'OM' AND (x.domain = 'alroya.om' OR x.name = 'Al Roya'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://alroya.om/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'OM Al Roya';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'OM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Al Roya', 'https://alroya.om/', 'https://alroya.om/rss', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 161 items, 161 in 3 days, newest 2026-11-04 [added by Claude 2026-11-05, Small countries OM-TO]', 'alroya.om', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Al Roya', 'https://alroya.om/', 'active', 'ar', 'alroya.om', 'NEWSPAPER', 'al-roya-om', 'organisation', 'Omani Arabic-language daily newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://alroya.om/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien omanais de langue arabe.', 'Actualité nationale omanaise, économie et opinion, en arabe.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://alroya.om/", "note": "Site officiel : Al Roya", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'OM Al Roya', SQLERRM;
  END;
  -- TO: Kaniva Tonga
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kaniva-tonga')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TO' AND (x.domain = 'kanivatonga.co.nz' OR x.name = 'Kaniva Tonga'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.kanivatonga.co.nz/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TO Kaniva Tonga';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kaniva Tonga', 'https://www.kanivatonga.co.nz/', 'https://www.kanivatonga.co.nz/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 4 items, 2 in 3 days, newest 2026-11-04; diaspora outlet based in Auckland [added by Claude 2026-11-05, Small countries OM-TO]', 'kanivatonga.co.nz', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kaniva Tonga', 'https://www.kanivatonga.co.nz/', 'active', 'en', 'kanivatonga.co.nz', 'ONLINE_NEWS', 'kaniva-tonga', 'organisation', 'Tongan community news site based in Auckland, New Zealand.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.kanivatonga.co.nz/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Site d''information de la communauté tongienne, basé à Auckland (Nouvelle-Zélande) ; média de diaspora.', 'Actualité des Tonga et de la diaspora tongienne (Nouvelle-Zélande, États-Unis, Australie), en anglais.', 'low', 'Média de diaspora basé en Nouvelle-Zélande ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.kanivatonga.co.nz/", "note": "Site officiel : Kaniva Tonga", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TO Kaniva Tonga', SQLERRM;
  END;
  -- DJ: ADI (Agence Djiboutienne d'Information)
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'adi-djibouti')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DJ' AND (x.domain = 'adi.dj' OR x.name = 'ADI (Agence Djiboutienne d''Information)'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.adi.dj/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DJ ADI (Agence Djiboutienne d''Information)';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DJ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('ADI (Agence Djiboutienne d''Information)', 'https://www.adi.dj/', 'https://www.adi.dj/rss', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country with 0-1 live sources); RSS 50 items, newest 2026-11-02 [added by Claude 2026-11-02, stale Africa 1]', 'adi.dj', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'ADI (Agence Djiboutienne d''Information)', 'https://www.adi.dj/', 'active', 'fr', 'adi.dj', 'NEWS_AGENCY', 'adi-djibouti', 'organisation', 'Djibouti national news agency.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.adi.dj/rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse d''État', 'État de Djibouti', ARRAY['public_state']::text[], NULL,
        'Agence Djiboutienne d''Information, agence de presse nationale de Djibouti.', 'Dépêches officielles et actualité nationale djiboutienne en français.', 'medium', 'Agence de presse nationale ; rattachement exact au gouvernement non vérifié pour ce profil.', '[{"url": "https://www.adi.dj/", "note": "Site officiel : ADI (Agence Djiboutienne d''Information)", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DJ ADI (Agence Djiboutienne d''Information)', SQLERRM;
  END;
  -- DJ: RTD (Radiodiffusion Télévision de Djibouti)
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rtd-djibouti')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'DJ' AND (x.domain = 'rtd.dj' OR x.name = 'RTD (Radiodiffusion Télévision de Djibouti)'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://rtd.dj/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'DJ RTD (Radiodiffusion Télévision de Djibouti)';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'DJ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('RTD (Radiodiffusion Télévision de Djibouti)', 'https://rtd.dj/', 'https://rtd.dj/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country with 0-1 live sources); RSS 10 items, newest 2026-10-29 [added by Claude 2026-11-02, stale Africa 1]', 'rtd.dj', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'RTD (Radiodiffusion Télévision de Djibouti)', 'https://rtd.dj/', 'active', 'fr', 'rtd.dj', 'TV', 'rtd-djibouti', 'organisation', 'Djibouti national radio and television.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://rtd.dj/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public (État de Djibouti)', 'État de Djibouti', ARRAY['public_state']::text[], NULL,
        'Radiodiffusion Télévision de Djibouti, radiodiffuseur national.', 'Actualité nationale et coopération internationale de Djibouti en français.', 'medium', 'Radiodiffuseur national ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://rtd.dj/", "note": "Site officiel : RTD (Radiodiffusion Télévision de Djibouti)", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'DJ RTD (Radiodiffusion Télévision de Djibouti)', SQLERRM;
  END;
  -- KM: Habari za Comores
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'habari-za-comores')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KM' AND (x.domain = 'habarizacomores.com' OR x.name = 'Habari za Comores'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.habarizacomores.com/feeds/posts/default?alt=rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KM Habari za Comores';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Habari za Comores', 'https://www.habarizacomores.com/', 'https://www.habarizacomores.com/feeds/posts/default?alt=rss', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country with 0-1 live sources); RSS 25 items, newest 2026-11-02 [added by Claude 2026-11-02, stale Africa 1]', 'habarizacomores.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Habari za Comores', 'https://www.habarizacomores.com/', 'active', 'fr', 'habarizacomores.com', 'ONLINE_NEWS', 'habari-za-comores', 'organisation', 'Comorian news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.habarizacomores.com/feeds/posts/default?alt=rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d''actualité comorien en français, hébergé sur Blogger.', 'Actualité des Comores (société, politique, éducation) en français.', 'low', 'Site d''information ; auteurs et propriété non vérifié pour ce profil.', '[{"url": "https://www.habarizacomores.com/", "note": "Site officiel : Habari za Comores", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KM Habari za Comores', SQLERRM;
  END;
  -- SS: Radio Tamazuj
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-tamazuj')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SS' AND (x.domain = 'radiotamazuj.org' OR x.name = 'Radio Tamazuj'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.radiotamazuj.org/en/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SS Radio Tamazuj';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio Tamazuj', 'https://www.radiotamazuj.org/', 'https://www.radiotamazuj.org/en/feed', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country with 0-1 live sources); RSS 12 items, newest 2026-11-02 [added by Claude 2026-11-02, stale Africa 1]', 'radiotamazuj.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio Tamazuj', 'https://www.radiotamazuj.org/', 'active', 'en', 'radiotamazuj.org', 'RADIO', 'radio-tamazuj', 'organisation', 'Independent radio and news site covering South Sudan.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.radiotamazuj.org/en/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Média indépendant à but non lucratif', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Radio et site d''information indépendants couvrant le Soudan du Sud.', 'Actualité politique et sécuritaire du Soudan du Sud en anglais.', 'medium', 'Média réputé indépendant ; structure et financement non vérifié pour ce profil.', '[{"url": "https://www.radiotamazuj.org/", "note": "Site officiel : Radio Tamazuj", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SS Radio Tamazuj', SQLERRM;
  END;
  -- TH: The Standard
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-standard-th')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TH' AND (x.domain = 'thestandard.co' OR x.name = 'The Standard'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://thestandard.co/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TH The Standard';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TH';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Standard', 'https://thestandard.co/', 'https://thestandard.co/feed/', 'rss', v_cid, 'th', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 20 items, 20 in 3 days, newest 2026-11-05 [added by Claude 2026-11-05, TH-VN top-up]', 'thestandard.co', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Standard', 'https://thestandard.co/', 'active', 'th', 'thestandard.co', 'ONLINE_NEWS', 'the-standard-th', 'organisation', 'Thai digital news outlet.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://thestandard.co/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Média d''information numérique thaïlandais.', 'Politique, économie, politiques publiques et culture thaïlandaises, en thaï.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://thestandard.co/", "note": "Site officiel : The Standard", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TH The Standard', SQLERRM;
  END;
  -- VN: VnEconomy
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'vneconomy')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'VN' AND (x.domain = 'vneconomy.vn' OR x.name = 'VnEconomy'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://vneconomy.vn/tin-moi.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'VN VnEconomy';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'VN';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('VnEconomy', 'https://vneconomy.vn/', 'https://vneconomy.vn/tin-moi.rss', 'rss', v_cid, 'vi', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 50 items, 50 in 3 days, newest 2026-11-05 [added by Claude 2026-11-05, TH-VN top-up]', 'vneconomy.vn', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'VnEconomy', 'https://vneconomy.vn/', 'active', 'vi', 'vneconomy.vn', 'ONLINE_NEWS', 'vneconomy', 'organisation', 'Vietnam Economic Times online (Vietnamese edition).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://vneconomy.vn/tin-moi.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne (organe de tutelle non vérifié)', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Édition en ligne du Vietnam Economic Times (Thời báo Kinh tế Việt Nam).', 'Actualité économique, nationale et internationale vietnamienne, en vietnamien.', 'low', 'Presse vietnamienne sous licence d''un organe de tutelle ; tutelle non vérifiée pour ce profil.', '[{"url": "https://vneconomy.vn/", "note": "Site officiel : VnEconomy", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'VN VnEconomy', SQLERRM;
  END;
  -- MU: ION News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ion-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MU' AND (x.domain = 'ionnews.mu' OR x.name = 'ION News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://ionnews.mu/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MU ION News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MU';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('ION News', 'https://ionnews.mu/', 'https://ionnews.mu/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country with 1-2 live sources); RSS 12 items, newest 2026-11-02 [added by Claude 2026-11-03, thin Africa 2]', 'ionnews.mu', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'ION News', 'https://ionnews.mu/', 'active', 'fr', 'ionnews.mu', 'ONLINE_NEWS', 'ion-news', 'organisation', 'Mauritian news site (French and Mauritian Creole).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://ionnews.mu/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information mauricien en français et en créole.', 'Actualité mauricienne (société, environnement, culture) en français et en créole.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://ionnews.mu/", "note": "Site officiel : ION News", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MU ION News', SQLERRM;
  END;
  -- KE: Tuko
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'tuko')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'KE' AND (x.domain = 'tuko.co.ke' OR x.name = 'Tuko'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.tuko.co.ke/rss/all.rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'KE Tuko';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'KE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Tuko', 'https://www.tuko.co.ke/', 'https://www.tuko.co.ke/rss/all.rss', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-14 (Group B review: YouTube channel is creator candidate 47); RSS 30 items, newest 2026-11-14 [added by Claude 2026-11-14, Build #251]', 'tuko.co.ke', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description, youtube_url)
      VALUES (v_cid, 'Tuko', 'https://www.tuko.co.ke/', 'active', 'en', 'tuko.co.ke', 'ONLINE_NEWS', 'tuko', 'organisation', 'Kenyan online news site (English).', NULL)
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.tuko.co.ke/rss/all.rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information kényan en anglais.', 'Actualité kényane (politique, société, people, sport) en anglais.', 'low', 'Site privé ; propriété non vérifiée pour ce profil.', '[{"url": "https://www.tuko.co.ke/", "note": "Site officiel : Tuko", "category": "self_description", "accessed_at": "2026-11-14"}]'::jsonb,
        '2026-11-14', '2026-11-14', '2026-11-14', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'KE Tuko', SQLERRM;
  END;
  -- EG: AlQahera News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'alqahera-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'EG' AND (x.domain = 'alqaheranews.net' OR x.name = 'AlQahera News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://alqaheranews.net/sitemaps/news.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'EG AlQahera News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'EG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('AlQahera News', 'https://alqaheranews.net/', 'https://alqaheranews.net/sitemaps/news.xml', 'sitemap-news', v_cid, 'ar', true,
        'Added on owner approval 2026-11-14 (Group B review: YouTube channel is creator candidate 87); Google News sitemap 300 items 2026-11-11..14 [added by Claude 2026-11-14, Build #251]', 'alqaheranews.net', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description, youtube_url)
      VALUES (v_cid, 'AlQahera News', 'https://alqaheranews.net/', 'active', 'ar', 'alqaheranews.net', 'TV', 'alqahera-news', 'organisation', 'Egyptian 24-hour news channel based in Cairo, launched 2022 (Arabic).', NULL)
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://alqaheranews.net/sitemaps/news.xml', 'sitemap-news');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Chaîne d''information', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Chaîne d''information continue égyptienne basée au Caire, lancée le 31 octobre 2022 (selon sa propre présentation).', 'Actualité égyptienne, régionale et internationale en arabe.', 'low', 'Propriété et ligne éditoriale non vérifiées pour ce profil - à documenter avec des sources.', '[{"url": "https://alqaheranews.net/", "note": "Site officiel : AlQahera News", "category": "self_description", "accessed_at": "2026-11-14"}]'::jsonb,
        '2026-11-14', '2026-11-14', '2026-11-14', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'EG AlQahera News', SQLERRM;
  END;
  -- SL: The Calabash Newspaper
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-calabash-newspaper')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SL' AND (x.domain = 'thecalabashnewspaper.com' OR x.name = 'The Calabash Newspaper'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://thecalabashnewspaper.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SL The Calabash Newspaper';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Calabash Newspaper', 'https://thecalabashnewspaper.com/', 'https://thecalabashnewspaper.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'thecalabashnewspaper.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Calabash Newspaper', 'https://thecalabashnewspaper.com/', 'active', 'en', 'thecalabashnewspaper.com', 'NEWSPAPER', 'the-calabash-newspaper', 'organisation', 'Sierra Leonean newspaper (Freetown).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://thecalabashnewspaper.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Journal privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal sierra-léonais publié à Freetown.', 'Actualité politique et économique de Sierra Leone en anglais.', 'low', 'Journal privé ; propriété non vérifié pour ce profil.', '[{"url": "https://thecalabashnewspaper.com/", "note": "Site officiel : The Calabash Newspaper", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SL The Calabash Newspaper', SQLERRM;
  END;
  -- MR: Le Calame
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'le-calame')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MR' AND (x.domain = 'lecalame.info' OR x.name = 'Le Calame'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lecalame.info/rss.xml') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MR Le Calame';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Le Calame', 'https://lecalame.info/', 'https://lecalame.info/rss.xml', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'lecalame.info', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Le Calame', 'https://lecalame.info/', 'active', 'fr', 'lecalame.info', 'NEWSPAPER', 'le-calame', 'organisation', 'Mauritanian independent weekly (Nouakchott).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lecalame.info/rss.xml', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Hebdomadaire privé indépendant', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Hebdomadaire indépendant mauritanien de longue date, publié à Nouakchott.', 'Actualité politique mauritanienne et analyses en français.', 'medium', 'Hebdomadaire réputé indépendant ; propriété actuelle non vérifié pour ce profil.', '[{"url": "https://lecalame.info/", "note": "Site officiel : Le Calame", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MR Le Calame', SQLERRM;
  END;
  -- MR: Kassataya
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'kassataya')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MR' AND (x.domain = 'kassataya.com' OR x.name = 'Kassataya'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://kassataya.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MR Kassataya';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Kassataya', 'https://kassataya.com/', 'https://kassataya.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'kassataya.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Kassataya', 'https://kassataya.com/', 'active', 'fr', 'kassataya.com', 'ONLINE_NEWS', 'kassataya', 'organisation', 'Mauritanian news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://kassataya.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d''information mauritanien en français, suivi notamment par la diaspora.', 'Actualité mauritanienne et de la diaspora en français.', 'low', 'Site d''information ; propriété et siège non vérifié pour ce profil.', '[{"url": "https://kassataya.com/", "note": "Site officiel : Kassataya", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MR Kassataya', SQLERRM;
  END;
  -- CV: Balai
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'balai')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CV' AND (x.domain = 'balai.cv' OR x.name = 'Balai'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://balai.cv/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CV Balai';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CV';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Balai', 'https://balai.cv/', 'https://balai.cv/feed/', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'balai.cv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Balai', 'https://balai.cv/', 'active', 'pt', 'balai.cv', 'ONLINE_NEWS', 'balai', 'organisation', 'Cape Verdean news site (Portuguese).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://balai.cv/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information cap-verdien en portugais.', 'Actualité nationale cap-verdienne (justice, société, politique).', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://balai.cv/", "note": "Site officiel : Balai", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CV Balai', SQLERRM;
  END;
  -- CV: Notícias do Norte
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'noticias-do-norte')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CV' AND (x.domain = 'noticiasdonorte.publ.cv' OR x.name = 'Notícias do Norte'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://noticiasdonorte.publ.cv/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CV Notícias do Norte';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CV';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Notícias do Norte', 'https://noticiasdonorte.publ.cv/', 'https://noticiasdonorte.publ.cv/feed/', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 17 items, newest 2026-11-01 [added by Claude 2026-11-02, West Africa sources 2]', 'noticiasdonorte.publ.cv', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Notícias do Norte', 'https://noticiasdonorte.publ.cv/', 'active', 'pt', 'noticiasdonorte.publ.cv', 'ONLINE_NEWS', 'noticias-do-norte', 'organisation', 'Cape Verdean regional news site (northern islands).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://noticiasdonorte.publ.cv/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information cap-verdien centré sur les îles du nord (São Vicente, Santo Antão).', 'Actualité régionale et nationale cap-verdienne en portugais (dont la présidentielle 2026).', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://noticiasdonorte.publ.cv/", "note": "Site officiel : Notícias do Norte", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CV Notícias do Norte', SQLERRM;
  END;
  -- GM: The Alkamba Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-alkamba-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GM' AND (x.domain = 'alkambatimes.com' OR x.name = 'The Alkamba Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.alkambatimes.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GM The Alkamba Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Alkamba Times', 'https://www.alkambatimes.com/', 'https://www.alkambatimes.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'alkambatimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Alkamba Times', 'https://www.alkambatimes.com/', 'active', 'en', 'alkambatimes.com', 'ONLINE_NEWS', 'the-alkamba-times', 'organisation', 'Gambian news site (English).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.alkambatimes.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information gambien en anglais.', 'Actualité gambienne, politique et sport en anglais.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://www.alkambatimes.com/", "note": "Site officiel : The Alkamba Times", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GM The Alkamba Times', SQLERRM;
  END;
  -- SL: AYV News
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ayv-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'SL' AND (x.domain = 'ayvnews.com' OR x.name = 'AYV News'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://ayvnews.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'SL AYV News';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'SL';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('AYV News', 'https://ayvnews.com/', 'https://ayvnews.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 3]', 'ayvnews.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'AYV News', 'https://ayvnews.com/', 'active', 'en', 'ayvnews.com', 'TV', 'ayv-news', 'organisation', 'News site of AYV Media (Africa Young Voices), Sierra Leonean TV and radio network.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://ayvnews.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Groupe de médias privé', 'AYV Media Empire (Africa Young Voices)', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information du groupe AYV Media (Africa Young Voices), réseau de télévision et de radio sierra-léonais.', 'Actualité sierra-léonaise (politique, sport, institutions) en anglais.', 'low', 'Groupe de médias privé ; actionnariat non vérifié pour ce profil.', '[{"url": "https://ayvnews.com/", "note": "Site officiel : AYV News", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'SL AYV News', SQLERRM;
  END;
  -- MR: Alakhbar
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'alakhbar')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MR' AND (x.domain = 'alakhbar.info' OR x.name = 'Alakhbar'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.alakhbar.info/latest/rss/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MR Alakhbar';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Alakhbar', 'https://www.alakhbar.info/', 'https://www.alakhbar.info/latest/rss/', 'rss', v_cid, 'ar', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 15 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 3]', 'alakhbar.info', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Alakhbar', 'https://www.alakhbar.info/', 'active', 'ar', 'alakhbar.info', 'NEWS_AGENCY', 'alakhbar', 'organisation', 'Mauritanian independent news agency (Arabic).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.alakhbar.info/latest/rss/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse privée indépendante', 'Non vérifié', ARRAY['independent']::text[], NULL,
        'Agence d''information mauritanienne privée en arabe, basée à Nouakchott, réputée indépendante.', 'Actualité mauritanienne en arabe (politique, société, diaspora).', 'medium', 'Agence privée réputée indépendante ; propriété non vérifié pour ce profil.', '[{"url": "https://www.alakhbar.info/", "note": "Site officiel : Alakhbar", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MR Alakhbar', SQLERRM;
  END;
  -- MR: Rapide Info
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rapide-info')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MR' AND (x.domain = 'rapideinfo.mr' OR x.name = 'Rapide Info'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://rapideinfo.mr/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MR Rapide Info';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Rapide Info', 'https://rapideinfo.mr/', 'https://rapideinfo.mr/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 3]', 'rapideinfo.mr', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Rapide Info', 'https://rapideinfo.mr/', 'active', 'fr', 'rapideinfo.mr', 'ONLINE_NEWS', 'rapide-info', 'organisation', 'Mauritanian news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://rapideinfo.mr/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information mauritanien en français.', 'Actualité mauritanienne et africaine en français.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://rapideinfo.mr/", "note": "Site officiel : Rapide Info", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MR Rapide Info', SQLERRM;
  END;
  IF n_add + n_skip <> 233 THEN RAISE EXCEPTION 'count mismatch'; END IF;
  RAISE NOTICE 'ADDED % SKIPPED %', n_add, n_skip;
END $do$;
ROLLBACK;
