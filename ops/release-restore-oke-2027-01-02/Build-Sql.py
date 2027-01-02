import json,re
rows=json.load(open("cov/rows.json",encoding="utf-8")); AF=set("AO BW CM CF CD GQ GW LS LR ST CG GA TG NE BI MG".split())
TAG="[restored to OKE 2027-01-02]"
q=lambda s:"'"+s.replace("'","''")+"'"
def block(d):
    pub=re.search(r"INSERT INTO publishers.*?RETURNING",d["block"],re.S)[0]
    dom=d["domain"]; slug=d["slug"]; b=d["block"].rstrip()
    b="\n".join("    "+l if l.strip() else l for l in b.splitlines())
    return f"""  -- {d['iso']}: {d['name']}
  BEGIN
  IF EXISTS (SELECT 1 FROM publishers WHERE slug = {q(slug)})
     OR EXISTS (SELECT 1 FROM publishers x JOIN countries c ON c.id = x.country_id WHERE c.iso_code = {q(d['iso'])} AND (x.domain = {q(dom)} OR x.name = {q(d['name'])}))
     OR EXISTS (SELECT 1 FROM feeds WHERE feed_url = {q(d['feed'])}) THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, already there: %', {q(d['iso']+' '+d['name'])};
  ELSE
{b}
    UPDATE publisher_submissions SET verification_detail = verification_detail || ' {TAG}' WHERE id = v_sid;
    n_add := n_add + 1;
  END IF;
  EXCEPTION WHEN unique_violation THEN
    n_skip := n_skip + 1; RAISE NOTICE 'skip, duplicate: % (%)', {q(d['iso']+' '+d['name'])}, SQLERRM;
  END;
"""
def wrap(rs,tv):
    s="\\set ON_ERROR_STOP on\nSET lock_timeout = '10s';\nBEGIN;\nDO $do$\nDECLARE v_pid integer; v_sid integer; v_cid integer; n_add integer := 0; n_skip integer := 0;\nBEGIN\n"+"".join(map(block,rs))
    s+=f"  IF n_add + n_skip <> {len(rs)} THEN RAISE EXCEPTION 'count mismatch'; END IF;\n  RAISE NOTICE 'ADDED % SKIPPED %', n_add, n_skip;\nEND $do$;\n"
    for iso,n,de,i in tv: s+=f"INSERT INTO video_channels (country_id, category, name, description, topic, platform, youtube_channel_id, channel_url) SELECT id, 'national_tv', {q(n)}, {q(de)}, 'news', 'youtube', '{i}', 'https://www.youtube.com/channel/{i}' FROM countries WHERE iso_code = '{iso}' AND NOT EXISTS (SELECT 1 FROM video_channels v WHERE v.youtube_channel_id = '{i}' AND v.category = 'national_tv');\n"
    return s
TV=[("CM","Équinoxe TV","Chaîne privée","UCXriNfPc0bkHIp0G9YTwYEw"),("CD","RTNC Infos","Télévision publique","UC8NdeZIM9fPdRw9Q5whGodw"),("BW","Botswana Television (Btv)","Télévision publique","UCtdbN7pn7AmKLADYBsaFb0A")]
A=[d for d in rows if d["iso"] in AF]; B=[d for d in rows if d["iso"] not in AF]
for n,rs,tv in(("1-afrique16",A,TV),("2-monde",B,[])):
    s=wrap(rs,tv)
    for suf,end in(("apply","COMMIT;\n"),("rehearse","ROLLBACK;\n")): open(f"rel/{n}-{suf}.sql","w",encoding="utf-8",newline="\n").write(s+end)
ids=",".join(f"'{t[3]}'" for t in TV)
open("rel/undo.sql","w",encoding="utf-8",newline="\n").write(f"""\\set ON_ERROR_STOP on
BEGIN;
DO $do$
DECLARE pids integer[];
BEGIN
  SELECT array_agg(publisher_id) INTO pids FROM publisher_submissions WHERE verification_detail LIKE '%{TAG}%';
  DELETE FROM video_channels WHERE category = 'national_tv' AND youtube_channel_id IN ({ids});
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
""")
print(len(A),len(B))
