import { Image } from 'expo-image';
import { useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { categoryName, countryName, timeAgo } from '../lib/i18n';
import { openPage, shareLink } from '../lib/links';
import { useStore } from '../lib/store';
import { c } from '../lib/theme';
import type { Article } from '../lib/types';
import { imageUrl } from '../lib/util';
import { IconButton } from './ui';

export function ArticleRow({ article: a, showCategory = true }: { article: Article; showCategory?: boolean }) {
  const { t, lang, isSaved, toggleSaved } = useStore();
  const [broken, setBroken] = useState(false);
  const saved = isSaved(a.id);
  const image = broken ? null : imageUrl(a.image_url);
  const category = showCategory ? categoryName(lang, a.category) : null;
  const place = a.country_iso ? countryName(lang, a.country_iso, a.country_name) : null;
  const details = [place, timeAgo(lang, a.published_at), category].filter(Boolean).join(' · ');
  return (
    <View style={s.row}>
      <Pressable
        onPress={() => openPage(a.original_url, t('openFailed'))} accessibilityRole="link"
        accessibilityLabel={`${a.headline}. ${a.publisher_name}. ${details}`}
        style={({ pressed }) => [s.main, pressed && { opacity: 0.6 }]}
      >
        <View style={s.words}>
          <Text style={s.publisher} numberOfLines={1}>{a.publisher_name}</Text>
          <Text style={s.headline} numberOfLines={4}>{a.headline}</Text>
        </View>
        {image && <Image source={image} style={s.image} contentFit="cover" transition={150} onError={() => setBroken(true)} accessible={false} />}
      </Pressable>
      <View style={s.foot}>
        <Text style={s.details}>{details}</Text>
        <IconButton icon="share-social-outline" label={t('share')} onPress={() => shareLink(a.headline, a.original_url)} />
        <IconButton icon={saved ? 'bookmark' : 'bookmark-outline'} active={saved} label={t(saved ? 'unsave' : 'save')} onPress={() => toggleSaved(a)} />
      </View>
    </View>
  );
}

const s = StyleSheet.create({
  row: { paddingLeft: 16, paddingRight: 6, paddingTop: 14, borderBottomWidth: 1, borderBottomColor: c.line },
  main: { flexDirection: 'row', gap: 12, paddingRight: 10 },
  words: { flex: 1, gap: 4 },
  publisher: { color: c.accentText, fontSize: 14, fontWeight: '600' },
  headline: { color: c.text, fontSize: 17, lineHeight: 23, fontWeight: '600' },
  image: { width: 92, height: 92, borderRadius: 6, backgroundColor: c.card },
  foot: { flexDirection: 'row', alignItems: 'center' },
  details: { flex: 1, color: c.soft, fontSize: 14 },
});
