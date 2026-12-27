import { FlatList, StyleSheet, Text, View } from 'react-native';
import { ArticleRow } from '../../components/ArticleRow';
import { useStore } from '../../lib/store';
import { c } from '../../lib/theme';

export default function Saved() {
  const { articles, t } = useStore();
  return (
    <FlatList
      data={articles} keyExtractor={(a) => String(a.id)} renderItem={({ item }) => <ArticleRow article={item} />}
      ListEmptyComponent={
        <View style={s.empty}>
          <Text style={s.title}>{t('emptySaved')}</Text>
          <Text style={s.hint}>{t('emptySavedHint')}</Text>
        </View>
      }
    />
  );
}

const s = StyleSheet.create({
  empty: { padding: 32, paddingTop: 48, gap: 8 },
  title: { color: c.text, fontSize: 19, fontWeight: '700' },
  hint: { color: c.soft, fontSize: 16, lineHeight: 23 },
});
