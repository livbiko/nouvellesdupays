import { Image } from 'expo-image';
import { useState } from 'react';
import { FlatList, Pressable, RefreshControl, StyleSheet, Text, View } from 'react-native';
import { PageHeader } from '../../components/PageHeader';
import { Chips, ListState, StaleNote } from '../../components/ui';
import { paths, useApi } from '../../lib/api';
import { countryName, timeAgo } from '../../lib/i18n';
import { openOutside } from '../../lib/links';
import { useStore } from '../../lib/store';
import { c } from '../../lib/theme';
import type { Video } from '../../lib/types';
import { imageUrl } from '../../lib/util';

export default function Videos() {
  const { t, lang, country } = useStore();
  const [scope, setScope] = useState<'mine' | 'world'>('mine');
  const [pulling, setPulling] = useState(false);
  const { data, loading, error, stale, reload } = useApi<{ items: Video[] }>(paths.videos(scope === 'mine' ? country : null));
  return (
    <View style={{ flex: 1 }}>
      <PageHeader>{t('videosIntro')}</PageHeader>
      <Chips value={scope} onChange={setScope} items={[{ key: 'mine', label: countryName(lang, country) }, { key: 'world', label: t('world') }]} />
      <FlatList
        data={data?.items ?? []} keyExtractor={(v) => v.youtube_video_id} contentContainerStyle={{ paddingBottom: 16 }}
        refreshControl={
          <RefreshControl
            refreshing={pulling} tintColor={c.accent} colors={[c.accent]} progressBackgroundColor={c.card}
            onRefresh={() => { setPulling(true); reload().finally(() => setPulling(false)); }}
          />
        }
        ListHeaderComponent={stale ? <StaleNote /> : undefined}
        renderItem={({ item: v }) => (
          <Pressable
            onPress={() => openOutside(v.url, t('openFailed'))} accessibilityRole="link" accessibilityLabel={`${v.title}. ${v.channel_name ?? ''}. YouTube`}
            style={({ pressed }) => [s.video, pressed && { opacity: 0.6 }]}
          >
            <Image source={imageUrl(v.thumbnail_url)} style={s.thumb} contentFit="cover" transition={150} accessible={false} />
            <View style={s.words}>
              <Text style={s.title} numberOfLines={3}>{v.title}</Text>
              <Text style={s.details} numberOfLines={2}>
                {[v.channel_name, scope === 'world' && v.country_iso ? countryName(lang, v.country_iso) : null, timeAgo(lang, v.published_at)].filter(Boolean).join(' · ')}
              </Text>
            </View>
          </Pressable>
        )}
        ListEmptyComponent={<ListState loading={loading} error={error} onRetry={reload} message={t('emptyVideos')} />}
      />
    </View>
  );
}

const s = StyleSheet.create({
  video: { flexDirection: 'row', gap: 12, paddingHorizontal: 16, paddingVertical: 10 },
  thumb: { width: 144, height: 81, borderRadius: 6, backgroundColor: c.card },
  words: { flex: 1, gap: 4 },
  title: { color: c.text, fontSize: 16, lineHeight: 21, fontWeight: '600' },
  details: { color: c.soft, fontSize: 14 },
});
