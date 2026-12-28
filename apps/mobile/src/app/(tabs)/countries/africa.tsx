import { router } from 'expo-router';
import { useState } from 'react';
import { FlatList, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { ArticleRow } from '../../../components/ArticleRow';
import { PageHeader } from '../../../components/PageHeader';
import { Chips, Flag, Heading, IconButton, Intro, LinkRow, ListState, StaleNote } from '../../../components/ui';
import { usePull } from '../../../components/usePull';
import { paths, useApi } from '../../../lib/api';
import { continentName, countryName, regionName, shortNumber } from '../../../lib/i18n';
import { openOutside } from '../../../lib/links';
import { useStore } from '../../../lib/store';
import { c } from '../../../lib/theme';
import type { AfricaSummary, Article, Rankings } from '../../../lib/types';
import { uniqueBy } from '../../../lib/util';

const REGIONS = ['West Africa', 'Central Africa', 'East Africa', 'North Africa', 'Southern Africa'];
const RANKINGS = 'rankings';

export default function Africa() {
  const { t, lang } = useStore();
  const [part, setPart] = useState(REGIONS[0]);
  return (
    <>
      <PageHeader
        left={<View style={s.back}><IconButton icon="arrow-back" label={t('back')} onPress={() => (router.canGoBack() ? router.back() : router.replace('/countries'))} /></View>}
      >
        {continentName(lang, 'africa')}
      </PageHeader>
      <Chips value={part} onChange={setPart} items={[...REGIONS.map((key) => ({ key, label: regionName(lang, key) })), { key: RANKINGS, label: t('rankings') }]} />
      {part === RANKINGS ? <Ranking /> : <Region key={part} region={part} />}
    </>
  );
}

function Region({ region }: { region: string }) {
  const { t, lang } = useStore();
  const news = useApi<Article[]>(paths.africaRegion(region));
  const summary = useApi<AfricaSummary>(paths.africa);
  const refresh = usePull(async () => { await Promise.all([news.reload(), summary.reload()]); });
  const countries = (summary.data?.regions.find((r) => r.region === region)?.countries ?? [])
    .map((x) => ({ ...x, label: countryName(lang, x.iso_code, x.name) }))
    .sort((a, b) => a.label.localeCompare(b.label, lang));
  return (
    <FlatList
      data={news.data ?? []} keyExtractor={(a) => String(a.id)} refreshControl={refresh}
      renderItem={({ item }) => <ArticleRow article={item} />}
      ListHeaderComponent={
        <>
          {news.stale && <StaleNote />}
          {countries.length > 0 && (
            <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={s.strip}>
              {countries.map((x) => (
                <Pressable
                  key={x.iso_code} onPress={() => router.push({ pathname: '/countries/[iso]', params: { iso: x.iso_code } })} accessibilityRole="button"
                  accessibilityLabel={`${x.label}. ${x.articles_24h} ${t('articlesToday')}`} style={({ pressed }) => [s.country, pressed && { opacity: 0.6 }]}
                >
                  <Flag url={x.flag_url} size={36} />
                  <Text style={s.name} numberOfLines={2}>{x.label}</Text>
                  <Text style={s.count}>{x.articles_24h} {t('articlesToday')}</Text>
                </Pressable>
              ))}
            </ScrollView>
          )}
          {!!news.data?.length && <Heading>{t('regionNews')}</Heading>}
        </>
      }
      ListEmptyComponent={<ListState loading={news.loading && !news.data} error={news.error} onRetry={news.reload} message={t('empty')} />}
    />
  );
}

function Ranking() {
  const { t, lang } = useStore();
  const [by, setBy] = useState<'youtube_by_subscribers' | 'youtube_by_views'>('youtube_by_subscribers');
  const { data, loading, error, stale, reload } = useApi<Rankings>(paths.rankings);
  const refresh = usePull(reload);
  return (
    <FlatList
      data={uniqueBy(data?.[by] ?? [], (x) => x.account_url.replace(/^.*\//, ''))} keyExtractor={(x) => x.account_url} refreshControl={refresh}
      ListHeaderComponent={
        <>
          {stale && <StaleNote />}
          <Intro>{t('rankingsIntro')}</Intro>
          <Chips value={by} onChange={setBy} items={[{ key: 'youtube_by_subscribers', label: t('bySubscribers') }, { key: 'youtube_by_views', label: t('byViews') }]} />
        </>
      }
      renderItem={({ item: x, index }) => (
        <LinkRow
          left={<Text style={s.rank}>{index + 1}</Text>} title={x.name} detail={countryName(lang, x.country_iso, x.country_name)}
          right={shortNumber(lang, x.metric_value)} onPress={() => openOutside(x.account_url, t('openFailed'))}
        />
      )}
      ListEmptyComponent={<ListState loading={loading && !data} error={error} onRetry={reload} message={t('emptyRankings')} />}
    />
  );
}

const s = StyleSheet.create({
  back: { marginLeft: -10 },
  strip: { paddingHorizontal: 16, paddingTop: 6, gap: 10 },
  country: { width: 140, backgroundColor: c.card, borderRadius: 8, padding: 12, gap: 6 },
  name: { flex: 1, color: c.text, fontSize: 15, fontWeight: '600' },
  count: { color: c.soft, fontSize: 13 },
  rank: { width: 28, color: c.soft, fontSize: 17, textAlign: 'center' },
});
