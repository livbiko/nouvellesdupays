import { router } from 'expo-router';
import { Pressable, StyleSheet, Text } from 'react-native';
import { CountryView } from '../../components/CountryView';
import { PageHeader } from '../../components/PageHeader';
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
      <PageHeader>
        <Pressable onPress={() => router.dismissTo('/countries')} accessibilityRole="button" accessibilityLabel={`${name}. ${t('change')}`} hitSlop={10} style={s.title}>
          <Flag url={info?.flag_url} />
          <Text style={s.name} numberOfLines={1}>{name}</Text>
          <Text style={s.change}>{t('change')}</Text>
        </Pressable>
      </PageHeader>
      <CountryView key={iso} iso={iso} />
    </>
  );
}

const s = StyleSheet.create({
  title: { flexDirection: 'row', alignItems: 'center', gap: 10, minHeight: 30 },
  name: { color: c.text, fontSize: 18, fontWeight: '600', flexShrink: 1 },
  change: { color: c.accentText, fontSize: 15 },
});
