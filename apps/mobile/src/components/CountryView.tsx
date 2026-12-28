import { useEffect, useRef, useState } from 'react';
import { ActivityIndicator, FlatList, Pressable, StyleSheet, Text, View } from 'react-native';
import { articlesPage, PAGE, paths, useApi } from '../lib/api';
import { CATEGORIES, categoryName, tagName, timeAgo } from '../lib/i18n';
import { openOutside, openPage } from '../lib/links';
import { useStore } from '../lib/store';
import { c } from '../lib/theme';
import type { Article, FacebookPage, Publisher, Story } from '../lib/types';
import { appendUnique, isRecent } from '../lib/util';
import { ArticleRow } from './ArticleRow';
import { TopStories } from './TopStories';
import { Chips, Heading, Intro, LinkRow, ListState, Segments, StaleNote } from './ui';
import { usePull } from './usePull';
import { VideoSections } from './VideoSections';

type Section = 'news' | 'videos' | 'stories' | 'media';

/** Everything about one country: its news, its channels, its compared stories and its media. Mount with key={iso}. */
export function CountryView({ iso, videos }: { iso: string; videos?: boolean }) {
  const { t } = useStore();
  const [section, setSection] = useState<Section>('news');
  return (
    <View style={{ flex: 1 }}>
      <Segments
        value={section} onChange={setSection}
        items={[
          { key: 'news', label: t('news') }, ...(videos ? [{ key: 'videos' as const, label: t('videos') }] : []),
          { key: 'stories', label: t('stories') }, { key: 'media', label: t('media') },
        ]}
      />
      {section === 'news' && <News iso={iso} />}
      {section === 'videos' && <VideoSections iso={iso} />}
      {section === 'stories' && <Stories iso={iso} />}
      {section === 'media' && <Media iso={iso} />}
    </View>
  );
}

const BREAKING = 'breaking';

function News({ iso }: { iso: string }) {
  const { t, lang } = useStore();
  const [category, setCategory] = useState<string | null>(null);
  return (
    <>
      <Chips
        value={category} onChange={setCategory}
        items={[{ key: null as string | null, label: t('all') }, { key: BREAKING, label: t('breaking') }, ...CATEGORIES.map((key) => ({ key: key as string | null, label: categoryName(lang, key)! }))]}
      />
      {category === BREAKING ? <Breaking iso={iso} /> : <NewsList key={category ?? 'all'} iso={iso} category={category} />}
    </>
  );
}

function Breaking({ iso }: { iso: string }) {
  const { t } = useStore();
  const { data, loading, error, stale, reload } = useApi<Article[]>(paths.newest(iso));
  const refresh = usePull(reload);
  const rows = (data ?? []).filter((a) => isRecent(a.published_at, 1));
  return (
    <FlatList
      data={rows} keyExtractor={(a) => String(a.id)} refreshControl={refresh}
      renderItem={({ item }) => <ArticleRow article={item} />}
      ListHeaderComponent={<>{stale && <StaleNote />}{rows.length > 0 && <Intro>{t('breakingIntro')}</Intro>}</>}
      ListEmptyComponent={<ListState loading={loading && !data} error={error} onRetry={reload} message={t('breakingEmpty')} />}
    />
  );
}

function NewsList({ iso, category }: { iso: string; category: string | null }) {
  const { t } = useStore();
  const first = useApi<Article[]>(paths.articles(iso, category));
  const byOutlet = useApi<Article[]>(category ? null : paths.latestByOutlet(iso));
  const featured = useApi<Article[]>(category ? null : paths.featured(iso));
  const [more, setMore] = useState<Article[]>([]);
  const [loadingMore, setLoadingMore] = useState(false);
  const offset = useRef(PAGE);
  const ended = useRef(false);
  const busy = useRef(false);
  const run = useRef(0);

  // A new first page restarts the list.
  useEffect(() => {
    run.current++;
    offset.current = PAGE;
    ended.current = !first.data || first.data.length < PAGE;
    busy.current = false;
    setMore([]);
    setLoadingMore(false);
  }, [first.data]);

  const loadMore = async () => {
    if (busy.current || ended.current || first.loading || first.stale) return;
    busy.current = true;
    setLoadingMore(true);
    const mine = run.current;
    try {
      const page = await articlesPage(iso, category, offset.current);
      if (mine !== run.current) return;
      offset.current += PAGE;
      ended.current = page.length < PAGE;
      setMore((m) => appendUnique(m, page));
    } catch {
      // Scrolling again tries again.
    } finally {
      if (mine === run.current) {
        busy.current = false;
        setLoadingMore(false);
      }
    }
  };

  const refresh = usePull(async () => { await Promise.all([first.reload(), byOutlet.reload(), featured.reload()]); });
  const leading = (featured.data ?? []).filter((a) => isRecent(a.published_at, 48));
  const stories = leading.length > 1 ? leading : [];
  const leadIds = new Set(stories.map((a) => a.id));
  const recent = (byOutlet.data ?? []).filter((a) => isRecent(a.published_at, 48) && !leadIds.has(a.id));
  const top = recent.length > 1 ? recent : [];
  const topIds = new Set([...stories, ...top].map((a) => a.id));
  const rows = appendUnique(first.data ?? [], more).filter((a) => !topIds.has(a.id));
  return (
    <FlatList
      data={rows} keyExtractor={(a) => String(a.id)} refreshControl={refresh}
      renderItem={({ item }) => <ArticleRow article={item} showCategory={!category} />}
      onEndReached={loadMore} onEndReachedThreshold={1}
      ListHeaderComponent={
        <>
          {first.stale && <StaleNote />}
          {rows.length > 0 && (
            <>
              {stories.length > 0 && <TopStories articles={stories} />}
              {top.length > 0 && <Heading>{t('byOutlet')}</Heading>}
              {top.map((a) => <ArticleRow key={a.id} article={a} />)}
              {topIds.size > 0 && <Heading>{t('allNews')}</Heading>}
            </>
          )}
        </>
      }
      ListEmptyComponent={<ListState loading={first.loading} error={first.error} onRetry={first.reload} message={t(category ? 'emptyCategory' : 'empty')} />}
      ListFooterComponent={loadingMore ? <ActivityIndicator color={c.accent} style={{ padding: 20 }} /> : undefined}
    />
  );
}

function Stories({ iso }: { iso: string }) {
  const { t, lang } = useStore();
  const { data, loading, error, stale, reload } = useApi<Story[]>(paths.stories(iso));
  const refresh = usePull(reload);
  return (
    <FlatList
      data={data ?? []} keyExtractor={(x, i) => `${i}:${x.headline}`} refreshControl={refresh}
      ListHeaderComponent={<>{stale && <StaleNote />}{!!data?.length && <Text style={s.intro}>{t('storiesIntro')}</Text>}</>}
      renderItem={({ item }) => (
        <View style={s.story}>
          {item.articles.map((a) => (
            <Pressable
              key={a.original_url} onPress={() => openPage(a.original_url, t('openFailed'))} accessibilityRole="link"
              style={({ pressed }) => [s.version, pressed && { opacity: 0.6 }]}
            >
              <Text style={s.outlet}>
                {a.publisher_name}
                {tagName(lang, a.tag) && <Text style={s.tag}>{`  ${tagName(lang, a.tag)}`}</Text>}
              </Text>
              <Text style={s.versionText}>{a.headline}</Text>
              <Text style={s.when}>{timeAgo(lang, a.published_at)}</Text>
            </Pressable>
          ))}
        </View>
      )}
      ListEmptyComponent={<ListState loading={loading} error={error} onRetry={reload} message={t('storiesEmpty')} />}
    />
  );
}

function Media({ iso }: { iso: string }) {
  const { t } = useStore();
  const [kind, setKind] = useState<'media' | 'facebook'>('media');
  return (
    <>
      <Chips value={kind} onChange={setKind} items={[{ key: 'media', label: t('media') }, { key: 'facebook', label: t('facebook') }]} />
      {kind === 'media' ? <Publishers iso={iso} /> : <FacebookPages iso={iso} />}
    </>
  );
}

function Publishers({ iso }: { iso: string }) {
  const { t } = useStore();
  const { data, loading, error, stale, reload } = useApi<Publisher[]>(paths.publishers(iso));
  const refresh = usePull(reload);
  return (
    <FlatList
      data={data ?? []} keyExtractor={(p) => String(p.id)} refreshControl={refresh}
      ListHeaderComponent={stale ? <StaleNote /> : undefined}
      renderItem={({ item }) => (
        <LinkRow
          title={item.name} detail={item.homepage_url.replace(/^https?:\/\/(www\.)?/, '').replace(/\/$/, '')}
          onPress={() => openPage(item.homepage_url, t('openFailed'))}
        />
      )}
      ListEmptyComponent={<ListState loading={loading} error={error} onRetry={reload} message={t('emptyMedia')} />}
    />
  );
}

function FacebookPages({ iso }: { iso: string }) {
  const { t } = useStore();
  const { data, loading, error, stale, reload } = useApi<{ items: FacebookPage[] }>(paths.facebookPages(iso));
  const refresh = usePull(reload);
  return (
    <FlatList
      data={data?.items ?? []} keyExtractor={(p) => p.key} refreshControl={refresh}
      ListHeaderComponent={stale ? <StaleNote /> : undefined}
      renderItem={({ item }) => <LinkRow title={item.name} icon="logo-facebook" onPress={() => openOutside(item.url, t('openFailed'))} />}
      ListEmptyComponent={<ListState loading={loading} error={error} onRetry={reload} message={t('emptyFacebook')} />}
    />
  );
}

const s = StyleSheet.create({
  intro: { color: c.soft, fontSize: 15, lineHeight: 21, padding: 16, paddingBottom: 4 },
  story: { marginHorizontal: 16, marginTop: 14, backgroundColor: c.card, borderRadius: 8, paddingHorizontal: 14, paddingVertical: 4 },
  version: { paddingVertical: 12, gap: 4 },
  outlet: { color: c.accentText, fontSize: 14, fontWeight: '600' },
  tag: { color: c.soft, fontWeight: '400' },
  versionText: { color: c.text, fontSize: 16, lineHeight: 22, fontWeight: '600' },
  when: { color: c.soft, fontSize: 14 },
});
