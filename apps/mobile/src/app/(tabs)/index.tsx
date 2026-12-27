import { router, Tabs } from 'expo-router';
import { Pressable, StyleSheet, Text } from 'react-native';
import { CountryView } from '../../components/CountryView';
import { Flag } from '../../components/ui';
import { paths, useApi } from '../../lib/api';
import { countryName } from '../../lib/i18n';
import { useStore } from '../../lib/store';
import { c } from '../../lib/theme';
import type { Country } from '../../lib/types';

export default function Home() {
  const { country, lang, t } = useStore();
  const { data } = useApi<Country[]>(paths.countries);
  // The phone's own region may be a territory the site has no page for.
  const iso = data && !data.some((x) => x.iso_code === country) ? 'CI' : country;
  const info = data?.find((x) => x.iso_code === iso);
  const name = countryName(lang, iso, info?.name);
  return (
    <>
      <Tabs.Screen
        options={{
          headerTitle: () => (
            <Pressable onPress={() => router.navigate('/countries')} accessibilityRole="button" accessibilityLabel={`${name}. ${t('change')}`} style={s.title}>
              <Flag url={info?.flag_url} />
              <Text style={s.name} numberOfLines={1}>{name}</Text>
              <Text style={s.change}>{t('change')}</Text>
            </Pressable>
          ),
        }}
      />
      <CountryView key={iso} iso={iso} />
    </>
  );
}

const s = StyleSheet.create({
  title: { flexDirection: 'row', alignItems: 'center', gap: 10, minHeight: 48 },
  name: { color: c.text, fontSize: 20, fontWeight: '700', flexShrink: 1 },
  change: { color: c.accentText, fontSize: 15 },
});
