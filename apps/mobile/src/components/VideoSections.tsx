import Ionicons from '@expo/vector-icons/Ionicons';
import { Image } from 'expo-image';
import { useState } from 'react';
import { FlatList, Pressable, StyleSheet, Text, View } from 'react-native';
import { paths, useApi } from '../lib/api';
import { countryName, timeAgo } from '../lib/i18n';
import { openOutside } from '../lib/links';
import { useStore } from '../lib/store';
import { c } from '../lib/theme';
import type { Channel, Channels, Video } from '../lib/types';
import { channelUrl, imageUrl, isRestricted } from '../lib/util';
import { Chips, Intro, LinkRow, ListState, StaleNote } from './ui';
import { usePull } from './usePull';

type Section = 'latest' | 'world' | 'live_now' | 'national_tv' | 'local_voices' | 'africa_voices';

const usable = (channels: Channel[] | undefined, live: boolean) => (channels ?? [])
  .filter((x) => !isRestricted({ name: x.name, urls: [x.channel_url, x.page_url] }) && channelUrl(x, live));

/** The website's video sections for one country. Mount with key={iso}. `world` adds the newest videos of every country. */
export function VideoSections({ iso, world }: { iso: string; world?: boolean }) {
  const { t, lang } = useStore();
  const [section, setSection] = useState<Section>('latest');
  const channels = useApi<Channels>(paths.channels(iso));
  const items: { key: Section; label: string }[] = [
    { key: 'latest', label: world ? countryName(lang, iso) : t('latest') },
    ...(world ? [{ key: 'world' as const, label: t('world') }] : []),
    { key: 'live_now', label: t('live') },
    { key: 'national_tv', label: t('nationalTv') },
    { key: 'local_voices', label: t('voices') },
    ...(channels.data?.africa_voices?.length ? [{ key: 'africa_voices' as const, label: t('africaVoices') }] : []),
  ];
  return (
    <View style={{ flex: 1 }}>
      <Chips value={section} onChange={setSection} items={items} />
      {section === 'latest' || section === 'world'
        ? <Latest key={section} iso={section === 'latest' ? iso : null} />
        : <ChannelList key={section} section={section} channels={channels} />}
    </View>
  );
}

function ChannelList({ section, channels }: { section: Exclude<Section, 'latest' | 'world'>; channels: ReturnType<typeof useApi<Channels>> }) {
  const { t } = useStore();
  const { data, loading, error, stale, reload } = channels;
  const refresh = usePull(reload);
  const live = section === 'live_now' || section === 'national_tv';
  const rows = usable(data?.[section], live);
  const intro = section === 'live_now' ? t('liveIntro') : section === 'national_tv' ? null : t('voicesIntro');
  return (
    <FlatList
      data={rows} keyExtractor={(x) => String(x.id)} refreshControl={refresh}
      ListHeaderComponent={<>{stale && <StaleNote />}{!!intro && rows.length > 0 && <Intro>{intro}</Intro>}</>}
      renderItem={({ item: x }) => (
        <LinkRow
          left={<Logo url={x.logo_url} />} title={x.name} detail={x.description} icon={live ? 'play-circle-outline' : 'open-outline'}
          onPress={() => openOutside(channelUrl(x, live)!, t('openFailed'))}
        />
      )}
      ListEmptyComponent={<ListState loading={loading && !data} error={error} onRetry={reload} message={t('emptyChannels')} />}
    />
  );
}

function Logo({ url }: { url: string | null }) {
  const [broken, setBroken] = useState(false);
  const uri = broken ? null : imageUrl(url);
  return uri
    ? <Image source={uri} style={s.logo} contentFit="cover" onError={() => setBroken(true)} accessible={false} />
    : <View style={[s.logo, s.noLogo]}><Ionicons name="tv-outline" size={20} color={c.soft} /></View>;
}

function Latest({ iso }: { iso: string | null }) {
  const { t, lang } = useStore();
  const { data, loading, error, stale, reload } = useApi<{ items: Video[] }>(paths.videos(iso));
  const refresh = usePull(reload);
  return (
    <FlatList
      data={data?.items ?? []} keyExtractor={(v) => v.youtube_video_id} contentContainerStyle={{ paddingBottom: 16 }} refreshControl={refresh}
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
              {[v.channel_name, !iso && v.country_iso ? countryName(lang, v.country_iso) : null, timeAgo(lang, v.published_at)].filter(Boolean).join(' · ')}
            </Text>
          </View>
        </Pressable>
      )}
      ListEmptyComponent={<ListState loading={loading} error={error} onRetry={reload} message={t('emptyVideos')} />}
    />
  );
}

const s = StyleSheet.create({
  logo: { width: 44, height: 44, borderRadius: 22, backgroundColor: c.card },
  noLogo: { alignItems: 'center', justifyContent: 'center' },
  video: { flexDirection: 'row', gap: 12, paddingHorizontal: 16, paddingVertical: 10 },
  thumb: { width: 144, height: 81, borderRadius: 6, backgroundColor: c.card },
  words: { flex: 1, gap: 4 },
  title: { color: c.text, fontSize: 16, lineHeight: 21, fontWeight: '600' },
  details: { color: c.soft, fontSize: 14 },
});
