import Ionicons from '@expo/vector-icons/Ionicons';
import { Image } from 'expo-image';
import { router, useIsFocused } from 'expo-router';
import { useEffect, useMemo, useState } from 'react';
import { ActivityIndicator, Pressable, SectionList, StyleSheet, Text, TextInput, useWindowDimensions, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import Globe from '../../../components/Globe';
import { PageHeader } from '../../../components/PageHeader';
import { Flag, Heading, LinkRow, ListState, StaleNote } from '../../../components/ui';
import { paths, useApi } from '../../../lib/api';
import { continentName, countryName } from '../../../lib/i18n';
import { useStore } from '../../../lib/store';
import { c } from '../../../lib/theme';
import type { Country } from '../../../lib/types';
import { continentOf, CONTINENTS, fold } from '../../../lib/util';

// The globe as it looks when it starts, shown while the real one loads. Taken from the app's own screen.
const STILL = require('../../../../assets/globe-still.jpg');

const open = (iso: string) => router.push({ pathname: '/countries/[iso]', params: { iso } });
const openFromGlobe = async (iso: string) => open(iso);

export default function Countries() {
  const { t, lang, country } = useStore();
  const { data, loading, error, stale, reload } = useApi<Country[]>(paths.countries);
  const [query, setQuery] = useState('');
  const [globeReady, setGlobeReady] = useState(false);
  const [startGlobe, setStartGlobe] = useState(false);
  const focused = useIsFocused();
  const { width, height } = useWindowDimensions();
  const insets = useSafeAreaInsets();
  const searching = query.length > 0;

  // Starting the web view holds up the phone for a moment: let the page appear first.
  const listed = !!data;
  useEffect(() => {
    if (!focused || !listed) return;
    const timer = setTimeout(() => setStartGlobe(true), 400);
    return () => clearTimeout(timer);
  }, [focused, listed]);

  const places = useMemo(
    () => (data ?? []).map((x) => ({ iso: x.iso_code, name: countryName(lang, x.iso_code, x.name), lat: x.lat, lng: x.lng })), [data, lang],
  );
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

  const header = (
    <>
      {/* Folded away, not removed, while searching: starting the globe again takes a moment. */}
      <View style={searching && s.folded}>
        <PageHeader plain>{t('globeIntro')}</PageHeader>
        <View style={{ height: Math.min(width, height * 0.48) }} accessible accessibilityRole="image" accessibilityLabel={t('globe')}>
          {startGlobe && places.length > 0 && (
            <Globe
              places={places} selected={country} active={focused && !searching} onOpen={openFromGlobe}
              onReady={async () => setGlobeReady(true)}
              dom={{ style: s.web, scrollEnabled: false, bounces: false, overScrollMode: 'never', nestedScrollEnabled: true }}
            />
          )}
          {!globeReady && (
            <View style={[StyleSheet.absoluteFill, s.waiting]} pointerEvents="none">
              <Image source={STILL} style={StyleSheet.absoluteFill} contentFit="contain" />
              {!error && <ActivityIndicator color={c.accent} size="large" />}
            </View>
          )}
        </View>
      </View>
      <TextInput
        value={query} onChangeText={setQuery} placeholder={t('searchCountry')} accessibilityLabel={t('searchCountry')}
        placeholderTextColor={c.soft} selectionColor={c.accent} autoCorrect={false} clearButtonMode="while-editing" style={s.search}
      />
      {stale && <StaleNote />}
      {!searching && (
        <LinkRow
          title={t('africaTitle')} detail={t('africaHint')} icon="chevron-forward" role="button" onPress={() => router.push('/countries/africa')}
          left={<View style={s.africa}><Ionicons name="earth" size={20} color={c.accent} /></View>}
        />
      )}
    </>
  );

  return (
    <View style={{ flex: 1, paddingTop: searching ? insets.top : 0 }}>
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
        ListHeaderComponent={header}
        ListEmptyComponent={<ListState loading={loading && !data} error={error} onRetry={reload} message={t('noCountry')} />}
      />
    </View>
  );
}

const s = StyleSheet.create({
  folded: { height: 0, overflow: 'hidden' },
  waiting: { backgroundColor: c.bg, alignItems: 'center', justifyContent: 'center' },
  africa: { width: 32, alignItems: 'center' },
  web: { flex: 1, backgroundColor: c.bg },
  search: { margin: 16, marginBottom: 4, minHeight: 48, paddingHorizontal: 14, borderRadius: 8, backgroundColor: c.card, color: c.text, fontSize: 16 },
  row: { flexDirection: 'row', alignItems: 'center', gap: 14, minHeight: 54, paddingHorizontal: 16 },
  name: { flex: 1, color: c.text, fontSize: 17 },
  mine: { color: c.accentText, fontSize: 14 },
});
