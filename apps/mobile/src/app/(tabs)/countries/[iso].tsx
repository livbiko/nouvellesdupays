import { router, useLocalSearchParams } from 'expo-router';
import { StyleSheet, Text, View } from 'react-native';
import { CountryView } from '../../../components/CountryView';
import { PageHeader } from '../../../components/PageHeader';
import { Flag, IconButton } from '../../../components/ui';
import { paths, useApi } from '../../../lib/api';
import { countryName } from '../../../lib/i18n';
import { useStore } from '../../../lib/store';
import { c } from '../../../lib/theme';
import type { Country } from '../../../lib/types';

export default function CountryScreen() {
  const iso = String(useLocalSearchParams<{ iso: string }>().iso ?? '').toUpperCase();
  const { lang, t, country, setCountry } = useStore();
  const { data } = useApi<Country[]>(paths.countries);
  const info = data?.find((x) => x.iso_code === iso);
  const mine = iso === country;
  return (
    <>
      <PageHeader
        left={<View style={s.back}><IconButton icon="arrow-back" label={t('back')} onPress={() => (router.canGoBack() ? router.back() : router.replace('/countries'))} /></View>}
        right={<View style={s.mine}><IconButton icon={mine ? 'home' : 'home-outline'} active={mine} label={t(mine ? 'isMyCountry' : 'setMyCountry')} onPress={() => setCountry(iso)} /></View>}
      >
        <View style={s.title}>
          <Flag url={info?.flag_url} />
          <Text style={s.name} numberOfLines={2}>{countryName(lang, iso, info?.name)}</Text>
        </View>
      </PageHeader>
      <CountryView key={iso} iso={iso} videos />
    </>
  );
}

const s = StyleSheet.create({
  back: { marginLeft: -10 },
  mine: { borderRadius: 22, backgroundColor: c.card }, // stands out from the picture behind it
  title: { flexDirection: 'row', alignItems: 'center', gap: 10, minHeight: 30 },
  name: { color: c.text, fontSize: 18, fontWeight: '600', flexShrink: 1 },
});
