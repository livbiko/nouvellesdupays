import { router } from 'expo-router';
import { useMemo, useState } from 'react';
import { Pressable, SectionList, StyleSheet, Text, TextInput, View } from 'react-native';
import { Globe } from '../../components/Globe';
import { Flag, Heading, ListState, StaleNote } from '../../components/ui';
import { paths, useApi } from '../../lib/api';
import { continentName, countryName } from '../../lib/i18n';
import { useStore } from '../../lib/store';
import { c } from '../../lib/theme';
import type { Country } from '../../lib/types';
import { continentOf, CONTINENTS, fold } from '../../lib/util';

const NONE: Country[] = [];
const open = (iso: string) => router.push({ pathname: '/country/[iso]', params: { iso } });

export default function Countries() {
  const { t, lang, country } = useStore();
  const { data, loading, error, stale, reload } = useApi<Country[]>(paths.countries);
  const [query, setQuery] = useState('');

  const sections = useMemo(() => {
    const q = fold(query);
    const rows = (data ?? [])
      .map((x) => ({ ...x, label: countryName(lang, x.iso_code, x.name) }))
      .filter((x) => !q || fold(x.label).includes(q) || fold(x.name).includes(q))
      .sort((a, b) => a.label.localeCompare(b.label, lang));
    return CONTINENTS
      .map((key) => ({ key, title: continentName(lang, key), data: rows.filter((x) => continentOf(x.region) === key) }))
      .filter((x) => x.data.length > 0);
  }, [data, query, lang]);

  return (
    <View style={{ flex: 1 }}>
      <TextInput
        value={query} onChangeText={setQuery} placeholder={t('searchCountry')} accessibilityLabel={t('searchCountry')}
        placeholderTextColor={c.soft} selectionColor={c.accent} autoCorrect={false} clearButtonMode="while-editing" style={s.search}
      />
      {stale && <StaleNote />}
      <SectionList
        sections={sections} keyExtractor={(x) => x.iso_code} keyboardShouldPersistTaps="handled" keyboardDismissMode="on-drag"
        stickySectionHeadersEnabled={false} renderSectionHeader={({ section }) => <Heading>{section.title}</Heading>}
        renderItem={({ item }) => (
          <Pressable
            onPress={() => open(item.iso_code)} accessibilityRole="button"
            style={({ pressed }) => [s.row, pressed && { backgroundColor: c.card }]}
          >
            <Flag url={item.flag_url} size={32} />
            <Text style={s.name}>{item.label}</Text>
            {item.iso_code === country && <Text style={s.mine}>{t('myCountry')}</Text>}
          </Pressable>
        )}
        // Makes way for the results while searching.
        ListHeaderComponent={query ? undefined : <Globe countries={data ?? NONE} onOpen={open} />}
        ListEmptyComponent={<ListState loading={loading && !data} error={error} onRetry={reload} message={t('noCountry')} />}
      />
    </View>
  );
}

const s = StyleSheet.create({
  search: { margin: 16, marginBottom: 4, minHeight: 48, paddingHorizontal: 14, borderRadius: 8, backgroundColor: c.card, color: c.text, fontSize: 16 },
  row: { flexDirection: 'row', alignItems: 'center', gap: 14, minHeight: 54, paddingHorizontal: 16 },
  name: { flex: 1, color: c.text, fontSize: 17 },
  mine: { color: c.accentText, fontSize: 14 },
});
