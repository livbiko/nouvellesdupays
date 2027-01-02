\set ON_ERROR_STOP on
SET lock_timeout = '10s';
BEGIN;
DO $do$
DECLARE v_pid integer; v_sid integer; v_cid integer; n integer := 0;
BEGIN
  -- ZW: New Zimbabwe
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'new-zimbabwe') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.newzimbabwe.com/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ZW' AND (x.domain = 'newzimbabwe.com' OR x.name = 'New Zimbabwe')) THEN
    RAISE EXCEPTION 'already present: %', 'New Zimbabwe';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'ZW';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('New Zimbabwe', 'https://www.newzimbabwe.com/', 'https://www.newzimbabwe.com/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 20 items, newest 0.1 days old [added 2027-01-02, Africa top-up 10]', 'newzimbabwe.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'New Zimbabwe', 'https://www.newzimbabwe.com/', 'active', 'en', 'newzimbabwe.com', 'ONLINE_NEWS', 'new-zimbabwe', 'organisation', 'Zimbabwean news site (English).') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.newzimbabwe.com/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Site d''information privé', 'New Zimbabwe Media Ltd (d''après allAfrica ; propriétaires actuels non vérifiés)', ARRAY['commercial_generalist']::text[], NULL, 'Site d''information zimbabwéen en anglais, fondé au Royaume-Uni par le journaliste Mduduzi Mathuthu d''après Pindula.', 'Actualité politique, économique et sportive du Zimbabwe.', 'low', 'Éditeur indiqué par allAfrica ; propriété actuelle non vérifiée.', '[{"url": "https://www.newzimbabwe.com/", "note": "Site officiel", "category": "self_description", "accessed_at": "2027-01-02"}, {"url": "https://allafrica.com/view/publisher/editorial/editorial/id/00010269.html", "note": "Fiche éditeur : New Zimbabwe Media Ltd", "category": "reference", "accessed_at": "2027-01-02"}, {"url": "https://www.pindula.co.zw/Mduduzi_Mathuthu", "note": "Fondateur du site", "category": "reference", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- ZW: NewsDay (Zimbabwe)
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'newsday-zimbabwe') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://newsday.co.zw/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ZW' AND (x.domain = 'newsday.co.zw' OR x.name = 'NewsDay (Zimbabwe)')) THEN
    RAISE EXCEPTION 'already present: %', 'NewsDay (Zimbabwe)';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'ZW';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('NewsDay (Zimbabwe)', 'https://www.newsday.co.zw/', 'https://newsday.co.zw/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 10 items, newest 0.4 days old [added 2027-01-02, Africa top-up 10]', 'newsday.co.zw', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'NewsDay (Zimbabwe)', 'https://www.newsday.co.zw/', 'active', 'en', 'newsday.co.zw', 'NEWSPAPER', 'newsday-zimbabwe', 'organisation', 'Zimbabwean daily newspaper (Alpha Media Holdings).') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://newsday.co.zw/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Presse privée', 'Alpha Media Holdings (fondateur et propriétaire : Trevor Ncube)', ARRAY['independent']::text[], NULL, 'Quotidien anglophone publié par Alpha Media Holdings, aussi éditeur du Zimbabwe Independent et de The Standard.', 'Actualité politique, judiciaire, économique et sportive du Zimbabwe.', 'medium', 'Groupe de presse privé. Wikipédia signale aussi la cession d''une partie du groupe à un gendre du président Mnangagwa ; répartition actuelle du capital non vérifiée.', '[{"url": "https://www.newsday.co.zw/", "note": "Site officiel", "category": "self_description", "accessed_at": "2027-01-02"}, {"url": "https://en.wikipedia.org/wiki/Trevor_Ncube", "note": "Propriété d''Alpha Media Holdings", "category": "reference", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- ZW: CITE
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'cite-zimbabwe') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://cite.org.zw/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ZW' AND (x.domain = 'cite.org.zw' OR x.name = 'CITE')) THEN
    RAISE EXCEPTION 'already present: %', 'CITE';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'ZW';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('CITE', 'https://cite.org.zw/', 'https://cite.org.zw/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 10 items, newest 1.9 days old [added 2027-01-02, Africa top-up 10]', 'cite.org.zw', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'CITE', 'https://cite.org.zw/', 'active', 'en', 'cite.org.zw', 'ONLINE_NEWS', 'cite-zimbabwe', 'organisation', 'Bulawayo-based digital news organisation (English).') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://cite.org.zw/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Fondation (trust)', 'Centre for Innovation and Technology', ARRAY['independent']::text[], NULL, 'Organisation créée en 2015 à Bulawayo et enregistrée comme trust en 2016.', 'Actualité de Bulawayo et du sud du Zimbabwe ; se présente comme une source d''information indépendante.', 'medium', 'Statut de trust et indépendance déclarés par l''organisation elle-même.', '[{"url": "https://cite.org.zw/about-us/", "note": "À propos : trust enregistré en 2016, « independent news source »", "category": "self_description", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- ZW: Masvingo Mirror
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'masvingo-mirror') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.masvingomirror.com/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'ZW' AND (x.domain = 'masvingomirror.com' OR x.name = 'Masvingo Mirror')) THEN
    RAISE EXCEPTION 'already present: %', 'Masvingo Mirror';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'ZW';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('Masvingo Mirror', 'https://masvingomirror.com/', 'https://www.masvingomirror.com/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 10 items, newest 0.0 days old [added 2027-01-02, Africa top-up 10]', 'masvingomirror.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'Masvingo Mirror', 'https://masvingomirror.com/', 'active', 'en', 'masvingomirror.com', 'NEWSPAPER', 'masvingo-mirror', 'organisation', 'Weekly newspaper of Masvingo province, Zimbabwe.') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.masvingomirror.com/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Presse privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL, 'Journal régional de la province de Masvingo.', 'Actualité locale de Masvingo et du sud du Zimbabwe, en anglais et en shona.', 'low', 'Un article de Bulawayo24 (2025) cite Matthew Takaona, ancien président du syndicat des journalistes, comme éditeur ; propriété non vérifiée.', '[{"url": "https://masvingomirror.com/", "note": "Site officiel", "category": "self_description", "accessed_at": "2027-01-02"}, {"url": "https://bulawayo24.com/news/national/253582", "note": "Éditeur du journal", "category": "press", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- BI: Burundi Times
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'burundi-times') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.burunditimes.com/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BI' AND (x.domain = 'burunditimes.com' OR x.name = 'Burundi Times')) THEN
    RAISE EXCEPTION 'already present: %', 'Burundi Times';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'BI';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('Burundi Times', 'https://burunditimes.com/', 'https://www.burunditimes.com/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 10 items, newest 0.7 days old [added 2027-01-02, Africa top-up 10]', 'burunditimes.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'Burundi Times', 'https://burunditimes.com/', 'active', 'en', 'burunditimes.com', 'ONLINE_NEWS', 'burundi-times', 'organisation', 'English-language news site covering Burundi and East Africa.') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.burunditimes.com/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Site d''information privé', 'Non vérifié', ARRAY['independent']::text[], NULL, 'Plateforme numérique anglophone fondée en 2019.', 'Actualité du Burundi et de l''Afrique de l''Est en anglais.', 'low', 'Indépendance déclarée par le site lui-même ; propriétaire non indiqué.', '[{"url": "https://www.burunditimes.com/about-us/", "note": "À propos : « independent English-language digital news platform », fondé en 2019", "category": "self_description", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- BI: Jimbere
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'jimbere') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.jimberemag.org/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BI' AND (x.domain = 'jimbere.org' OR x.name = 'Jimbere')) THEN
    RAISE EXCEPTION 'already present: %', 'Jimbere';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'BI';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('Jimbere', 'https://jimbere.org/', 'https://www.jimberemag.org/feed/', 'rss', v_cid, 'fr', true, 'Added on owner approval 2027-01-02; RSS 10 items, newest 2.8 days old [added 2027-01-02, Africa top-up 10]', 'jimbere.org', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'Jimbere', 'https://jimbere.org/', 'active', 'fr', 'jimbere.org', 'MAGAZINE', 'jimbere', 'organisation', 'Burundian magazine for young people and women (French).') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.jimberemag.org/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Presse privée', 'Non vérifié', ARRAY['specialist']::text[], NULL, 'Magazine créé en 2016 par des journalistes, dont Roland Rugero, ancien d''Iwacu.', 'Société, agriculture, santé et droits des femmes et des jeunes au Burundi.', 'low', 'Fondation documentée par un entretien avec Roland Rugero (2024) ; éditeur et financement non vérifiés.', '[{"url": "https://jimbere.org/", "note": "Site officiel", "category": "self_description", "accessed_at": "2027-01-02"}, {"url": "https://sites.google.com/view/histories-journalism-burundi/the-stories/roland-rugero", "note": "Fondation du magazine", "category": "reference", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- BI: Yaga Burundi
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'yaga-burundi') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.yaga-burundi.com/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'BI' AND (x.domain = 'yaga-burundi.com' OR x.name = 'Yaga Burundi')) THEN
    RAISE EXCEPTION 'already present: %', 'Yaga Burundi';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'BI';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('Yaga Burundi', 'https://yaga-burundi.com/', 'https://www.yaga-burundi.com/feed/', 'rss', v_cid, 'fr', true, 'Added on owner approval 2027-01-02; RSS 5 items, newest 1.6 days old [added 2027-01-02, Africa top-up 10]', 'yaga-burundi.com', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'Yaga Burundi', 'https://yaga-burundi.com/', 'active', 'fr', 'yaga-burundi.com', 'BLOG', 'yaga-burundi', 'organisation', 'Collective of Burundian bloggers (French).') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.yaga-burundi.com/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Collectif de blogueurs', 'Non vérifié', ARRAY['independent']::text[], NULL, 'Collectif lancé en 2015 avec l''appui de RNW Media.', 'Billets et débats de société au Burundi. Le Conseil national de la communication a annoncé en mars 2025 une suspension temporaire pour défaut d''enregistrement ; le site publie toujours.', 'medium', 'Décrit par son partenaire RNW Media comme une plateforme non partisane.', '[{"url": "https://www.rnw.media/partners/yaga-burundi/", "note": "Lancement en 2015, plateforme non partisane", "category": "partner", "accessed_at": "2027-01-02"}, {"url": "https://www.burunditimes.com/?p=5956", "note": "Suspension temporaire annoncée en mars 2025", "category": "press", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- LS: The Reporter (Lesotho)
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'the-reporter-lesotho') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://www.thereporter.co.ls/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LS' AND (x.domain = 'thereporter.co.ls' OR x.name = 'The Reporter (Lesotho)')) THEN
    RAISE EXCEPTION 'already present: %', 'The Reporter (Lesotho)';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'LS';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('The Reporter (Lesotho)', 'https://www.thereporter.co.ls/', 'https://www.thereporter.co.ls/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 5 items, newest 0.9 days old [added 2027-01-02, Africa top-up 10]', 'thereporter.co.ls', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'The Reporter (Lesotho)', 'https://www.thereporter.co.ls/', 'active', 'en', 'thereporter.co.ls', 'NEWSPAPER', 'the-reporter-lesotho', 'organisation', 'Lesotho newspaper, online daily and in print on Fridays.') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://www.thereporter.co.ls/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Presse privée', 'Non vérifié', ARRAY['commercial_generalist']::text[], NULL, 'Journal anglophone du Lesotho, en ligne chaque jour et imprimé le vendredi.', 'Actualité politique, sociale et sanitaire du Lesotho.', 'low', 'Présentation du journal par lui-même ; propriétaire non indiqué.', '[{"url": "https://www.thereporter.co.ls/author/admin/", "note": "Présentation : quotidien en ligne, imprimé le vendredi", "category": "self_description", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- LS: Lesotho Tribune
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'lesotho-tribune') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://lesothotribune.co.ls/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'LS' AND (x.domain = 'lesothotribune.co.ls' OR x.name = 'Lesotho Tribune')) THEN
    RAISE EXCEPTION 'already present: %', 'Lesotho Tribune';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'LS';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('Lesotho Tribune', 'https://lesothotribune.co.ls/', 'https://lesothotribune.co.ls/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 10 items, newest 2.0 days old [added 2027-01-02, Africa top-up 10]', 'lesothotribune.co.ls', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'Lesotho Tribune', 'https://lesothotribune.co.ls/', 'active', 'en', 'lesothotribune.co.ls', 'NEWSPAPER', 'lesotho-tribune', 'organisation', 'Privately owned Lesotho newspaper (Maseru).') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://lesothotribune.co.ls/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Presse privée', 'Phafane Nkotsi', ARRAY['independent']::text[], NULL, 'Journal privé publié à Maseru.', 'Actualité politique, économique et judiciaire du Lesotho.', 'medium', 'Le CPJ le décrit comme un journal privé appartenant à Phafane Nkotsi.', '[{"url": "https://lesothotribune.co.ls/", "note": "Site officiel", "category": "self_description", "accessed_at": "2027-01-02"}, {"url": "https://cpj.org/?p=376288", "note": "Journal privé ; propriétaire Phafane Nkotsi", "category": "press_freedom", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  -- NA: Namibia Economist
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = 'namibia-economist') OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = 'https://economist.com.na/feed/')
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = 'NA' AND (x.domain = 'economist.com.na' OR x.name = 'Namibia Economist')) THEN
    RAISE EXCEPTION 'already present: %', 'Namibia Economist';
  END IF;
  SELECT id INTO STRICT v_cid FROM countries WHERE iso_code = 'NA';
  INSERT INTO publisher_submissions (name, homepage_url, feed_url, feed_type, country_id, language, feed_verified, verification_detail, domain, ingestion_method, status, status_changed_at, reviewed_at)
  VALUES ('Namibia Economist', 'https://economist.com.na/', 'https://economist.com.na/feed/', 'rss', v_cid, 'en', true, 'Added on owner approval 2027-01-02; RSS 90 items, newest 1.9 days old [added 2027-01-02, Africa top-up 10]', 'economist.com.na', 'feed', 'approved', now(), now()) RETURNING id INTO v_sid;
  INSERT INTO publishers (country_id, name, homepage_url, feed_status, language, domain, source_type, slug, creator_kind, description)
  VALUES (v_cid, 'Namibia Economist', 'https://economist.com.na/', 'active', 'en', 'economist.com.na', 'FINANCIAL', 'namibia-economist', 'organisation', 'Namibian business news publication (English).') RETURNING id INTO v_pid;
  INSERT INTO feeds (publisher_id, feed_url, feed_type) VALUES (v_pid, 'https://economist.com.na/feed/', 'rss');
  UPDATE publisher_submissions SET publisher_id = v_pid WHERE id = v_sid;
  INSERT INTO editorial_profiles (publisher_id, ownership_type, owner, classification_tags, political_party_association, historical_context, current_context, confidence, evidence_summary, evidence_sources, classification_date, last_reviewed, evidence_date, review_required)
  VALUES (v_pid, 'Presse privée', 'Sources divergentes (Graphis, Printing, Publishing & Advertising cc ou Democratic Media Holdings)', ARRAY['specialist']::text[], NULL, 'Publication économique dirigée par Daniel Steinmann depuis 1991 ; uniquement numérique depuis décembre 2016.', 'Actualité économique et des entreprises en Namibie.', 'low', 'Propriété : Wikipédia et la Fondation Konrad Adenauer donnent des noms différents ; non vérifiée.', '[{"url": "https://economist.com.na/", "note": "Site officiel", "category": "self_description", "accessed_at": "2027-01-02"}, {"url": "https://en.wikipedia.org/wiki/Namibia_Economist", "note": "Histoire et propriété", "category": "reference", "accessed_at": "2027-01-02"}, {"url": "https://www.kas.de/en/static-content-details/-/content/namibia", "note": "Propriété selon la Fondation Konrad Adenauer", "category": "reference", "accessed_at": "2027-01-02"}]'::jsonb, '2027-01-02', '2027-01-02', '2027-01-02', true);
  n := n + 1;
  IF n <> 10 THEN RAISE EXCEPTION 'expected 10, got %', n; END IF;
  RAISE NOTICE 'ADDED %', n;
END $do$;
ROLLBACK;
