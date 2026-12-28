import { Pressable, ScrollView, StyleSheet, Text } from 'react-native';
import { timeAgo } from '../lib/i18n';
import { openPage } from '../lib/links';
import { useStore } from '../lib/store';
import { c } from '../lib/theme';
import type { Article } from '../lib/types';
import { Heading } from './ui';

/** The website's "À la une": the newest headline of each leading outlet, in the order its editors chose. */
export function TopStories({ articles }: { articles: Article[] }) {
  const { t, lang } = useStore();
  return (
    <>
      <Heading>{t('featured')}</Heading>
      <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={s.strip}>
        {articles.map((a) => (
          <Pressable
            key={a.id} onPress={() => openPage(a.original_url, t('openFailed'))} accessibilityRole="link"
            accessibilityLabel={`${a.headline}. ${a.publisher_name}`} style={({ pressed }) => [s.story, pressed && { opacity: 0.6 }]}
          >
            <Text style={s.outlet} numberOfLines={1}>{a.publisher_name}</Text>
            <Text style={s.headline} numberOfLines={4}>{a.headline}</Text>
            <Text style={s.when}>{timeAgo(lang, a.published_at)}</Text>
          </Pressable>
        ))}
      </ScrollView>
    </>
  );
}

const s = StyleSheet.create({
  strip: { paddingHorizontal: 16, gap: 12 },
  story: { width: 230, backgroundColor: c.card, borderRadius: 8, padding: 14, gap: 6 },
  outlet: { color: c.accentText, fontSize: 14, fontWeight: '600' },
  headline: { flex: 1, color: c.text, fontSize: 16, lineHeight: 22, fontWeight: '600' },
  when: { color: c.soft, fontSize: 14 },
});
