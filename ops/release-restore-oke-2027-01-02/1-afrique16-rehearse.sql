\set ON_ERROR_STOP on
SET lock_timeout = '10s';
BEGIN;
DO $do$
DECLARE v_pid integer; v_sid integer; v_cid integer; n_add integer := 0; n_skip integer := 0;
BEGIN
  -- CM: Le Bled Parle
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'le-bled-parle')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CM' AND (x.domain = 'lebledparle.com' OR x.name = 'Le Bled Parle'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lebledparle.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CM Le Bled Parle';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Le Bled Parle', 'https://lebledparle.com/', 'https://lebledparle.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'lebledparle.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Le Bled Parle', 'https://lebledparle.com/', 'active', 'fr', 'lebledparle.com', 'ONLINE_NEWS', 'le-bled-parle', 'organisation', 'Cameroonian online news site (politics, society, sport).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lebledparle.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d’information camerounais en ligne.', 'Actualité politique, sociale et sportive camerounaise en français, dont des synthèses quotidiennes.', 'low', 'Site privé d’actualité générale ; propriétaires non vérifiés pour ce profil.', '[{"url": "https://lebledparle.com/", "note": "Site officiel : Le Bled Parle", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CM Le Bled Parle', SQLERRM;
  END;
  -- CM: Mimi Mefo Info
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'mimi-mefo-info')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CM' AND (x.domain = 'mimimefoinfos.com' OR x.name = 'Mimi Mefo Info'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://mimimefoinfos.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CM Mimi Mefo Info';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CM';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Mimi Mefo Info', 'https://mimimefoinfos.com/', 'https://mimimefoinfos.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 3]', 'mimimefoinfos.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Mimi Mefo Info', 'https://mimimefoinfos.com/', 'active', 'en', 'mimimefoinfos.com', 'ONLINE_NEWS', 'mimi-mefo-info', 'organisation', 'Cameroonian online news outlet (MMI News) founded by journalist Mimi Mefo.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://mimimefoinfos.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Mimi Mefo (fondatrice) – non vérifié', ARRAY['independent']::text[], NULL,
        'Média en ligne fondé par la journaliste camerounaise Mimi Mefo.', 'Actualité camerounaise en anglais, notamment justice, droits humains et régions anglophones.', 'low', 'Se présente comme média indépendant ; indépendance et actionnariat non vérifiés pour ce profil.', '[{"url": "https://mimimefoinfos.com/", "note": "Site officiel : Mimi Mefo Info", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CM Mimi Mefo Info', SQLERRM;
  END;
  -- GA: AGP Gabon
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'agp-gabon')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GA' AND (x.domain = 'agpgabon.ga' OR x.name = 'AGP Gabon'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.agpgabon.ga/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GA AGP Gabon';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GA';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('AGP Gabon', 'https://www.agpgabon.ga/', 'https://www.agpgabon.ga/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 4]', 'agpgabon.ga', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'AGP Gabon', 'https://www.agpgabon.ga/', 'active', 'fr', 'agpgabon.ga', 'NEWS_AGENCY', 'agp-gabon', 'organisation', 'Agence Gabonaise de Presse, the national news agency of Gabon.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.agpgabon.ga/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse publique', 'État gabonais', ARRAY['public_state']::text[], NULL,
        'Agence Gabonaise de Presse (AGP), agence de presse nationale du Gabon.', 'Actualité institutionnelle et nationale gabonaise, communiqués officiels, en français.', 'medium', 'Agence publique ; statut juridique et gouvernance non vérifiés pour ce profil.', '[{"url": "https://www.agpgabon.ga/", "note": "Site officiel : AGP Gabon", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GA AGP Gabon', SQLERRM;
  END;
  -- AO: Mercado
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'mercado-ao')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AO' AND (x.domain = 'mercado.co.ao' OR x.name = 'Mercado'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.mercado.co.ao/feed') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AO Mercado';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Mercado', 'https://www.mercado.co.ao/', 'https://www.mercado.co.ao/feed', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 5]', 'mercado.co.ao', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Mercado', 'https://www.mercado.co.ao/', 'active', 'pt', 'mercado.co.ao', 'NEWSPAPER', 'mercado-ao', 'organisation', 'Angolan business weekly newspaper.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.mercado.co.ao/feed', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['specialist']::text[], NULL,
        'Hebdomadaire économique angolais.', 'Économie, entreprises et finances angolaises en portugais.', 'low', 'Hebdomadaire privé ; propriétaire non vérifié pour ce profil.', '[{"url": "https://www.mercado.co.ao/", "note": "Site officiel : Mercado", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AO Mercado', SQLERRM;
  END;
  -- BI: ABP Burundi
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'abp-burundi')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BI' AND (x.domain = 'abpinfo.bi' OR x.name = 'ABP Burundi'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.abpinfo.bi/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BI ABP Burundi';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BI';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('ABP Burundi', 'https://www.abpinfo.bi/', 'https://www.abpinfo.bi/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country below 5 live publishers); RSS 10 items, 10 in 3 days, newest 2026-11-03 [added by Claude 2026-11-03, Africa coverage 5]', 'abpinfo.bi', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'ABP Burundi', 'https://www.abpinfo.bi/', 'active', 'fr', 'abpinfo.bi', 'NEWS_AGENCY', 'abp-burundi', 'organisation', 'Agence Burundaise de Presse, the national news agency of Burundi.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.abpinfo.bi/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Agence de presse publique', 'État burundais', ARRAY['public_state']::text[], NULL,
        'Agence Burundaise de Presse (ABP), agence de presse nationale du Burundi.', 'Actualité institutionnelle et nationale burundaise en français.', 'medium', 'Agence publique ; gouvernance non vérifiée pour ce profil.', '[{"url": "https://www.abpinfo.bi/", "note": "Site officiel : ABP Burundi", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BI ABP Burundi', SQLERRM;
  END;
  -- ST: Jornal Tropical
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'jornal-tropical-st')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ST' AND (x.domain = 'jornaltropical.st' OR x.name = 'Jornal Tropical'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://jornaltropical.st/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'ST Jornal Tropical';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'ST';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Jornal Tropical', 'https://jornaltropical.st/', 'https://jornaltropical.st/feed/', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, 4 in 3 days, newest 2026-11-04; mixes in some foreign press releases [added by Claude 2026-11-05, Africa top-up ST-KM-GQ-SZ-DJ]', 'jornaltropical.st', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Jornal Tropical', 'https://jornaltropical.st/', 'active', 'pt', 'jornaltropical.st', 'ONLINE_NEWS', 'jornal-tropical-st', 'organisation', 'São Tomé and Príncipe news site.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://jornaltropical.st/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse en ligne privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information santoméen en portugais.', 'Actualité nationale (santé, politique, culture) avec quelques communiqués étrangers, en portugais.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://jornaltropical.st/", "note": "Site officiel : Jornal Tropical", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'ST Jornal Tropical', SQLERRM;
  END;
  -- GQ: Real Equatorial Guinea
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'real-equatorial-guinea')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GQ' AND (x.domain = 'realequatorialguinea.com' OR x.name = 'Real Equatorial Guinea'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.realequatorialguinea.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GQ Real Equatorial Guinea';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GQ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Real Equatorial Guinea', 'https://www.realequatorialguinea.com/', 'https://www.realequatorialguinea.com/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 30 items, 22 in 3 days, newest 2026-11-05 [added by Claude 2026-11-05, Africa top-up ST-KM-GQ-SZ-DJ]', 'realequatorialguinea.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Real Equatorial Guinea', 'https://www.realequatorialguinea.com/', 'active', 'es', 'realequatorialguinea.com', 'MAGAZINE', 'real-equatorial-guinea', 'organisation', 'Equatoguinean news magazine founded in 2015 by Milagrosa Ada Micha; coverage centred on government activity.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.realequatorialguinea.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Magazine privé', 'Milagrosa Ada Micha (fondatrice)', ARRAY['government_aligned']::text[], NULL,
        'Magazine fondé en 2015 par Milagrosa Ada Micha, diffusé notamment par les ambassades de Guinée équatoriale.', 'Couverture centrée sur l''activité gouvernementale et institutionnelle, en espagnol, dans un pays sans presse libre (RSF).', 'low', 'Fondatrice et diffusion via les ambassades rapportées par la presse ; aucune preuve de propriété publique ; classement fondé sur le contenu (faible confiance).', '[{"url": "https://www.realequatorialguinea.com/", "note": "Site officiel : Real Equatorial Guinea", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GQ Real Equatorial Guinea', SQLERRM;
  END;
  -- BW: Mmegi
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'mmegi')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BW' AND (x.domain = 'mmegi.bw' OR x.name = 'Mmegi'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.mmegi.bw/rssFeed/1') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BW Mmegi';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Mmegi', 'https://www.mmegi.bw/', 'https://www.mmegi.bw/rssFeed/1', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (News section) 50 items, newest 2026-11-04; sparse, ~6 items since mid-October [added by Claude 2026-11-05, Africa top-up BW-CF]', 'mmegi.bw', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Mmegi', 'https://www.mmegi.bw/', 'active', 'en', 'mmegi.bw', 'NEWSPAPER', 'mmegi', 'organisation', 'Botswana''s leading independent newspaper, published by CBET in Gaborone.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.mmegi.bw/rssFeed/1', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'CBET (Pty) Ltd', ARRAY['independent']::text[], NULL,
        'Journal indépendant botswanais de référence ("Mmegi" signifie "Le Reporter" en setswana), publié par CBET à Gaborone.', 'Actualité nationale botswanaise (justice, économie, mines, société) en anglais.', 'medium', 'Éditeur CBET indiqué sur le site ; se présente comme source indépendante d''information ; actionnariat détaillé non vérifié pour ce profil.', '[{"url": "https://www.mmegi.bw/", "note": "Site officiel : Mmegi", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BW Mmegi', SQLERRM;
  END;
  -- BW: Guardian Sun
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'guardian-sun-bw')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BW' AND (x.domain = 'guardiansun.co.bw' OR x.name = 'Guardian Sun'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://guardiansun.co.bw/rssFeed/48') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'BW Guardian Sun';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'BW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Guardian Sun', 'https://guardiansun.co.bw/', 'https://guardiansun.co.bw/rssFeed/48', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS (News section) 50 items, 3 in 3 days, newest 2026-11-04; old botswanaguardian.co.bw / themidweeksun.co.bw now redirect to a betting site [added by Claude 2026-11-05, Africa top-up BW-CF]', 'guardiansun.co.bw', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Guardian Sun', 'https://guardiansun.co.bw/', 'active', 'en', 'guardiansun.co.bw', 'NEWSPAPER', 'guardian-sun-bw', 'organisation', 'Shared website of the Botswana Guardian and The Midweek Sun weeklies, published by CBET.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://guardiansun.co.bw/rssFeed/48', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'CBET (Pty) Ltd', ARRAY['commercial_generalist']::text[], NULL,
        'Site commun des hebdomadaires Botswana Guardian et The Midweek Sun, publiés par CBET (éditeur de Mmegi).', 'Actualité nationale botswanaise (faits divers, politique, économie) en anglais.', 'medium', 'Éditeur CBET indiqué sur le site (même plateforme que Mmegi) ; actionnariat détaillé non vérifié pour ce profil.', '[{"url": "https://guardiansun.co.bw/", "note": "Site officiel : Guardian Sun", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'BW Guardian Sun', SQLERRM;
  END;
  -- CF: Radio Lengo Songo
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'radio-lengo-songo')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CF' AND (x.domain = 'lengosongo.cf' OR x.name = 'Radio Lengo Songo'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lengosongo.cf/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CF Radio Lengo Songo';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CF';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Radio Lengo Songo', 'https://lengosongo.cf/', 'https://lengosongo.cf/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 10 items, all 2026-11-02..05 [added by Claude 2026-11-05, Africa top-up BW-CF]', 'lengosongo.cf', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Radio Lengo Songo', 'https://lengosongo.cf/', 'active', 'fr', 'lengosongo.cf', 'RADIO', 'radio-lengo-songo', 'organisation', 'Radio station in Bangui reported to be funded by Russia; pro-government and pro-Russian line.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lengosongo.cf/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radio privée (financement étranger signalé)', 'Non vérifié (financement russe signalé)', ARRAY['government_aligned']::text[], NULL,
        'Radio de Bangui lancée en 2018, décrite par plusieurs enquêtes (dont l''Atlantic Council / DFRLab) comme financée par des réseaux russes.', 'Couverture favorable au gouvernement centrafricain et à la Russie (sommet Russie-Afrique, FACA, ministres), en français.', 'medium', 'Financement russe signalé par des enquêtes publiques (Atlantic Council / DFRLab, médias internationaux) ; non reconnu par la station ; structure juridique non vérifiée pour ce profil.', '[{"url": "https://lengosongo.cf/", "note": "Site officiel : Radio Lengo Songo", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CF Radio Lengo Songo', SQLERRM;
  END;
  -- MG: Newsmada
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'newsmada')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MG' AND (x.domain = 'newsmada.com' OR x.name = 'Newsmada'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://newsmada.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MG Newsmada';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Newsmada', 'https://newsmada.com/', 'https://newsmada.com/feed/', 'rss', v_cid, 'mg', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 5 items, all 11-05; mostly Malagasy; returned 429 in earlier scans, works now; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, MU-MG top-up]', 'newsmada.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Newsmada', 'https://newsmada.com/', 'active', 'mg', 'newsmada.com', 'NEWSPAPER', 'newsmada', 'organisation', 'Malagasy press group site (Les Nouvelles, Ny Vaovaontsika).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://newsmada.com/feed/', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Presse écrite privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site du groupe de presse malgache Newsmada (Les Nouvelles, Ny Vaovaontsika).', 'Actualité malgache, surtout en malgache, aussi en français.', 'low', 'Propriétaire non vérifié pour ce profil.', '[{"url": "https://newsmada.com/", "note": "Site officiel : Newsmada", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MG Newsmada', SQLERRM;
  END;
  -- MG: RFI Madagascar
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'rfi-madagascar')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MG' AND (x.domain = 'rfi.fr' OR x.name = 'RFI Madagascar'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.rfi.fr/fr/tag/madagascar/rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MG RFI Madagascar';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('RFI Madagascar', 'https://www.rfi.fr/fr/tag/madagascar/', 'https://www.rfi.fr/fr/tag/madagascar/rss', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-05 (country below 5 live publishers); RSS 24 items, newest 11-04; strict XML + Node fetch from worker image OK; robots allows [added by Claude 2026-11-05, MU-MG top-up]', 'rfi.fr', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'RFI Madagascar', 'https://www.rfi.fr/fr/tag/madagascar/', 'active', 'fr', 'rfi.fr', 'RADIO', 'rfi-madagascar', 'organisation', 'RFI''s page of news about Madagascar.')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type, parser_config) VALUES (v_pid, 'https://www.rfi.fr/fr/tag/madagascar/rss', 'rss', '{}'::jsonb);
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Radiodiffuseur public étranger', 'France Médias Monde (État français)', ARRAY['public_state']::text[], NULL,
        'Page Madagascar de RFI (Radio France Internationale).', 'Actualité de Madagascar vue par RFI, en français.', 'high', 'RFI fait partie de France Médias Monde, société nationale de programme ; information publique.', '[{"url": "https://www.rfi.fr/fr/tag/madagascar/", "note": "Site officiel : RFI Madagascar", "category": "self_description", "accessed_at": "2026-11-05"}]'::jsonb,
        '2026-11-05', '2026-11-05', '2026-11-05', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MG RFI Madagascar', SQLERRM;
  END;
  -- GQ: Ahora EG
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'ahora-eg')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GQ' AND (x.domain = 'ahoraeg.com' OR x.name = 'Ahora EG'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://ahoraeg.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GQ Ahora EG';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GQ';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Ahora EG', 'https://ahoraeg.com/', 'https://ahoraeg.com/feed/', 'rss', v_cid, 'es', true,
        'Added on owner approval 2026-11-02 (country with 0-1 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, stale Africa 1]', 'ahoraeg.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Ahora EG', 'https://ahoraeg.com/', 'active', 'es', 'ahoraeg.com', 'ONLINE_NEWS', 'ahora-eg', 'organisation', 'Equatorial Guinean news site (Spanish).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://ahoraeg.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d''information équato-guinéen en espagnol.', 'Actualité institutionnelle et politique de Guinée équatoriale (Parlement, budget, gouvernement).', 'low', 'Site d''information ; propriété et ligne éditoriale non vérifié pour ce profil. Seule source vivante pour la Guinée équatoriale au 2026-11-02.', '[{"url": "https://ahoraeg.com/", "note": "Site officiel : Ahora EG", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GQ Ahora EG', SQLERRM;
  END;
  -- LS: Lesotho Times
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'lesotho-times')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LS' AND (x.domain = 'lestimes.com' OR x.name = 'Lesotho Times'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lestimes.com/?feed=rss2') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LS Lesotho Times';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LS';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Lesotho Times', 'https://lestimes.com/', 'https://lestimes.com/?feed=rss2', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country with 0-1 live sources); RSS 10 items, newest 2026-10-31 [added by Claude 2026-11-02, stale Africa 1]', 'lestimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Lesotho Times', 'https://lestimes.com/', 'active', 'en', 'lestimes.com', 'NEWSPAPER', 'lesotho-times', 'organisation', 'Lesotho weekly newspaper (Maseru).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lestimes.com/?feed=rss2', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Hebdomadaire privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Hebdomadaire anglophone publié à Maseru.', 'Actualité politique, économique et sportive du Lesotho en anglais.', 'low', 'Hebdomadaire privé ; propriété non vérifié pour ce profil (possiblement le même groupe que Sunday Express, non confirmé).', '[{"url": "https://lestimes.com/", "note": "Site officiel : Lesotho Times", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LS Lesotho Times', SQLERRM;
  END;
  -- AO: O País (Angola)
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'o-pais-ao')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'AO' AND (x.domain = 'opais.ao' OR x.name = 'O País (Angola)'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://opais.ao/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'AO O País (Angola)';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'AO';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('O País (Angola)', 'https://opais.ao/', 'https://opais.ao/feed/', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-03 (country with 1-2 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-03, thin Africa 2]', 'opais.ao', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'O País (Angola)', 'https://opais.ao/', 'active', 'pt', 'opais.ao', 'NEWSPAPER', 'o-pais-ao', 'organisation', 'Angolan daily newspaper (Luanda).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://opais.ao/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Quotidien privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien angolais publié à Luanda (distinct d''O País du Mozambique).', 'Actualité politique, économique et sportive de l''Angola en portugais.', 'low', 'Quotidien privé ; propriété non vérifié pour ce profil.', '[{"url": "https://opais.ao/", "note": "Site officiel : O País (Angola)", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'AO O País (Angola)', SQLERRM;
  END;
  -- CF: Corbeau News Centrafrique
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'corbeau-news')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CF' AND (x.domain = 'corbeaunews-centrafrique.org' OR x.name = 'Corbeau News Centrafrique'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://corbeaunews-centrafrique.org/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CF Corbeau News Centrafrique';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CF';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Corbeau News Centrafrique', 'https://corbeaunews-centrafrique.org/', 'https://corbeaunews-centrafrique.org/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country with 1-2 live sources); RSS 15 items, newest 2026-11-02 [added by Claude 2026-11-03, thin Africa 2]', 'corbeaunews-centrafrique.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Corbeau News Centrafrique', 'https://corbeaunews-centrafrique.org/', 'active', 'fr', 'corbeaunews-centrafrique.org', 'ONLINE_NEWS', 'corbeau-news', 'organisation', 'Central African news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://corbeaunews-centrafrique.org/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information', 'Non vérifié', ARRAY['unknown']::text[], NULL,
        'Site d''information centrafricain en français, au ton critique.', 'Actualité centrafricaine (sécurité, ressources, politique) en français.', 'low', 'Site d''information au ton critique ; propriété et orientation non vérifié pour ce profil.', '[{"url": "https://corbeaunews-centrafrique.org/", "note": "Site officiel : Corbeau News Centrafrique", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CF Corbeau News Centrafrique', SQLERRM;
  END;
  -- CF: Oubangui Médias
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'oubangui-medias')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'CF' AND (x.domain = 'oubanguimedias.com' OR x.name = 'Oubangui Médias'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://oubanguimedias.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'CF Oubangui Médias';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'CF';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Oubangui Médias', 'https://oubanguimedias.com/', 'https://oubanguimedias.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country with 1-2 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-03, thin Africa 2]', 'oubanguimedias.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Oubangui Médias', 'https://oubanguimedias.com/', 'active', 'fr', 'oubanguimedias.com', 'ONLINE_NEWS', 'oubangui-medias', 'organisation', 'Central African news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://oubanguimedias.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information centrafricain en français.', 'Actualité centrafricaine (justice, santé, institutions) en français.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://oubanguimedias.com/", "note": "Site officiel : Oubangui Médias", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'CF Oubangui Médias', SQLERRM;
  END;
  -- MG: L'Express de Madagascar
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'lexpress-de-madagascar')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MG' AND (x.domain = 'lexpress.mg' OR x.name = 'L''Express de Madagascar'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.lexpress.mg/feeds/posts/default?alt=rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MG L''Express de Madagascar';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('L''Express de Madagascar', 'https://www.lexpress.mg/', 'https://www.lexpress.mg/feeds/posts/default?alt=rss', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country with 1-2 live sources); RSS 25 items, newest 2026-11-02 [added by Claude 2026-11-03, thin Africa 2]', 'lexpress.mg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'L''Express de Madagascar', 'https://www.lexpress.mg/', 'active', 'fr', 'lexpress.mg', 'NEWSPAPER', 'lexpress-de-madagascar', 'organisation', 'Malagasy daily newspaper (Antananarivo).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.lexpress.mg/feeds/posts/default?alt=rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Quotidien privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Quotidien francophone malgache publié à Antananarivo.', 'Actualité nationale malgache, régions et sport en français.', 'low', 'Quotidien privé ; propriété non vérifié pour ce profil.', '[{"url": "https://www.lexpress.mg/", "note": "Site officiel : L''Express de Madagascar", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MG L''Express de Madagascar', SQLERRM;
  END;
  -- MG: 2424.mg
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = '2424-mg')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'MG' AND (x.domain = '2424.mg' OR x.name = '2424.mg'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.2424.mg/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'MG 2424.mg';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'MG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('2424.mg', 'https://www.2424.mg/', 'https://www.2424.mg/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-03 (country with 1-2 live sources); RSS 20 items, newest 2026-11-02 [added by Claude 2026-11-03, thin Africa 2]', '2424.mg', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, '2424.mg', 'https://www.2424.mg/', 'active', 'fr', '2424.mg', 'ONLINE_NEWS', '2424-mg', 'organisation', 'Malagasy news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.2424.mg/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information malgache en français.', 'Actualité malgache et internationale (diplomatie, sport) en français.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://www.2424.mg/", "note": "Site officiel : 2424.mg", "category": "self_description", "accessed_at": "2026-11-03"}]'::jsonb,
        '2026-11-03', '2026-11-03', '2026-11-03', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'MG 2424.mg', SQLERRM;
  END;
  -- GW: Conosaba do Porto
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'conosaba-do-porto')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GW' AND (x.domain = 'conosaba.blogspot.com' OR x.name = 'Conosaba do Porto'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://conosaba.blogspot.com/feeds/posts/default?alt=rss') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GW Conosaba do Porto';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Conosaba do Porto', 'https://conosaba.blogspot.com/', 'https://conosaba.blogspot.com/feeds/posts/default?alt=rss', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 25 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'conosaba.blogspot.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Conosaba do Porto', 'https://conosaba.blogspot.com/', 'active', 'pt', 'conosaba.blogspot.com', 'BLOG', 'conosaba-do-porto', 'organisation', 'Guinea-Bissau news blog (Portuguese).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://conosaba.blogspot.com/feeds/posts/default?alt=rss', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Blog d''information', 'Non identifié', ARRAY['unknown']::text[], NULL,
        'Blog d''actualité bissau-guinéen de longue date, hébergé sur Blogger.', 'Actualité politique et sociale de Guinée-Bissau en portugais (gouvernement, sécurité, diaspora).', 'low', 'Blog ; auteur(s) et propriété non vérifié pour ce profil. Seule source vivante pour la Guinée-Bissau au 2026-11-02.', '[{"url": "https://conosaba.blogspot.com/", "note": "Site officiel : Conosaba do Porto", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GW Conosaba do Porto', SQLERRM;
  END;
  -- LR: Smart News Liberia
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'smart-news-liberia')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LR' AND (x.domain = 'smartnewsliberia.com' OR x.name = 'Smart News Liberia'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://smartnewsliberia.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LR Smart News Liberia';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Smart News Liberia', 'https://smartnewsliberia.com/', 'https://smartnewsliberia.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'smartnewsliberia.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Smart News Liberia', 'https://smartnewsliberia.com/', 'active', 'en', 'smartnewsliberia.com', 'ONLINE_NEWS', 'smart-news-liberia', 'organisation', 'Liberian news site (English).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://smartnewsliberia.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information libérien en anglais.', 'Actualité libérienne et régionale en anglais.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://smartnewsliberia.com/", "note": "Site officiel : Smart News Liberia", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LR Smart News Liberia', SQLERRM;
  END;
  -- LR: The Liberian Investigator
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-liberian-investigator')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LR' AND (x.domain = 'liberianinvestigator.com' OR x.name = 'The Liberian Investigator'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://liberianinvestigator.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'LR The Liberian Investigator';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'LR';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('The Liberian Investigator', 'https://liberianinvestigator.com/', 'https://liberianinvestigator.com/feed/', 'rss', v_cid, 'en', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'liberianinvestigator.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'The Liberian Investigator', 'https://liberianinvestigator.com/', 'active', 'en', 'liberianinvestigator.com', 'ONLINE_NEWS', 'the-liberian-investigator', 'organisation', 'Liberian news site (English).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://liberianinvestigator.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information libérien en anglais.', 'Actualité libérienne (politique, institutions, société) en anglais.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://liberianinvestigator.com/", "note": "Site officiel : The Liberian Investigator", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'LR The Liberian Investigator', SQLERRM;
  END;
  -- NE: Studio Kalangou
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'studio-kalangou')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NE' AND (x.domain = 'studiokalangou.org' OR x.name = 'Studio Kalangou'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.studiokalangou.org/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'NE Studio Kalangou';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'NE';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Studio Kalangou', 'https://www.studiokalangou.org/', 'https://www.studiokalangou.org/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 2]', 'studiokalangou.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Studio Kalangou', 'https://www.studiokalangou.org/', 'active', 'fr', 'studiokalangou.org', 'RADIO', 'studio-kalangou', 'organisation', 'Nigerien news radio programme (Fondation Hirondelle).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.studiokalangou.org/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Programme de radio soutenu par une ONG', 'Fondation Hirondelle (ONG suisse)', ARRAY['independent']::text[], NULL,
        'Programme d''information radiophonique nigérien créé avec la Fondation Hirondelle, diffusé par des radios partenaires.', 'Actualité nationale nigérienne en français et en langues nationales (« Au rythme du Niger »).', 'medium', 'Projet de la Fondation Hirondelle (ONG suisse de soutien aux médias) ; financement et gouvernance actuels non vérifiés pour ce profil.', '[{"url": "https://www.studiokalangou.org/", "note": "Site officiel : Studio Kalangou", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'NE Studio Kalangou', SQLERRM;
  END;
  -- GW: O Democrata
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'o-democrata')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'GW' AND (x.domain = 'odemocratagb.com' OR x.name = 'O Democrata'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.odemocratagb.com/?feed=rss2') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'GW O Democrata';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'GW';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('O Democrata', 'https://www.odemocratagb.com/', 'https://www.odemocratagb.com/?feed=rss2', 'rss', v_cid, 'pt', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 3]', 'odemocratagb.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'O Democrata', 'https://www.odemocratagb.com/', 'active', 'pt', 'odemocratagb.com', 'NEWSPAPER', 'o-democrata', 'organisation', 'Guinea-Bissau newspaper (Bissau, Portuguese).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.odemocratagb.com/?feed=rss2', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Journal privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Journal bissau-guinéen publié à Bissau.', 'Actualité nationale bissau-guinéenne en portugais (politique, société, sport).', 'low', 'Journal privé ; propriété non vérifié pour ce profil.', '[{"url": "https://www.odemocratagb.com/", "note": "Site officiel : O Democrata", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'GW O Democrata', SQLERRM;
  END;
  -- TG: 24 Heure Info
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = '24-heure-info')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TG' AND (x.domain = '24heureinfo.com' OR x.name = '24 Heure Info'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://24heureinfo.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TG 24 Heure Info';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('24 Heure Info', 'https://24heureinfo.com/', 'https://24heureinfo.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 10 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 3]', '24heureinfo.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, '24 Heure Info', 'https://24heureinfo.com/', 'active', 'fr', '24heureinfo.com', 'ONLINE_NEWS', '24-heure-info', 'organisation', 'Togolese news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://24heureinfo.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information togolais en français.', 'Actualité togolaise et internationale en français.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://24heureinfo.com/", "note": "Site officiel : 24 Heure Info", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TG 24 Heure Info', SQLERRM;
  END;
  -- TG: Togo Actualité
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'togo-actualite')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'TG' AND (x.domain = 'togoactualite.com' OR x.name = 'Togo Actualité'))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://togoactualite.com/feed/') THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', 'TG Togo Actualité';
  ELSE
    SELECT id INTO v_cid FROM countries WHERE iso_code = 'TG';
      INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified,
        verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
      VALUES ('Togo Actualité', 'https://togoactualite.com/', 'https://togoactualite.com/feed/', 'rss', v_cid, 'fr', true,
        'Added on owner approval 2026-11-02 (country below 5 live sources); RSS 4 items, newest 2026-11-02 [added by Claude 2026-11-02, West Africa sources 3]', 'togoactualite.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
      INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
      VALUES (v_cid, 'Togo Actualité', 'https://togoactualite.com/', 'active', 'fr', 'togoactualite.com', 'ONLINE_NEWS', 'togo-actualite', 'organisation', 'Togolese news site (French).')
      RETURNING id INTO v_pid;
      INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://togoactualite.com/feed/', 'rss');
      UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
      INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association,
        historical_context, current_context, confidence, evidence_summary, evidence_sources,
        classification_date, last_reviewed, evidence_date, review_required)
      VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL,
        'Site d''information togolais en français.', 'Actualité politique togolaise en français.', 'low', 'Site d''information privé ; propriété non vérifié pour ce profil.', '[{"url": "https://togoactualite.com/", "note": "Site officiel : Togo Actualité", "category": "self_description", "accessed_at": "2026-11-02"}]'::jsonb,
        '2026-11-02', '2026-11-02', '2026-11-02', true);
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' [restored to OKE 2027-01-02]' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', 'TG Togo Actualité', SQLERRM;
  END;
  IF n_add + n_skip <> 26 THEN RAISE EXCEPTION 'count mismatch'; END IF;
  RAISE NOTICE 'ADDED % SKIPPED %', n_add, n_skip;
END $do$;
INSERT INTO video_channels (country_id, category, name, description, topic, platform, youtube_channel_id, channel_url) SELECT id, 'national_tv', 'Équinoxe TV', 'Chaîne privée', 'news', 'youtube', 'UCXriNfPc0bkHIp0G9YTwYEw', 'https://www.youtube.com/channel/UCXriNfPc0bkHIp0G9YTwYEw' FROM countries WHERE iso_code = 'CM' AND NOT EXISTS (SELECT 1 FROM video_channels v WHERE v.youtube_channel_id = 'UCXriNfPc0bkHIp0G9YTwYEw' AND v.category = 'national_tv');
INSERT INTO video_channels (country_id, category, name, description, topic, platform, youtube_channel_id, channel_url) SELECT id, 'national_tv', 'RTNC Infos', 'Télévision publique', 'news', 'youtube', 'UC8NdeZIM9fPdRw9Q5whGodw', 'https://www.youtube.com/channel/UC8NdeZIM9fPdRw9Q5whGodw' FROM countries WHERE iso_code = 'CD' AND NOT EXISTS (SELECT 1 FROM video_channels v WHERE v.youtube_channel_id = 'UC8NdeZIM9fPdRw9Q5whGodw' AND v.category = 'national_tv');
INSERT INTO video_channels (country_id, category, name, description, topic, platform, youtube_channel_id, channel_url) SELECT id, 'national_tv', 'Botswana Television (Btv)', 'Télévision publique', 'news', 'youtube', 'UCtdbN7pn7AmKLADYBsaFb0A', 'https://www.youtube.com/channel/UCtdbN7pn7AmKLADYBsaFb0A' FROM countries WHERE iso_code = 'BW' AND NOT EXISTS (SELECT 1 FROM video_channels v WHERE v.youtube_channel_id = 'UCtdbN7pn7AmKLADYBsaFb0A' AND v.category = 'national_tv');
ROLLBACK;
