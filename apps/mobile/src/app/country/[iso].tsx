import { Stack, useLocalSearchParams } from 'expo-router';
import { CountryView } from '../../components/CountryView';
import { IconButton } from '../../components/ui';
import { paths, useApi } from '../../lib/api';
import { countryName } from '../../lib/i18n';
import { useStore } from '../../lib/store';
import type { Country } from '../../lib/types';

export default function CountryScreen() {
  const iso = String(useLocalSearchParams<{ iso: string }>().iso ?? '').toUpperCase();
  const { lang, t, country, setCountry } = useStore();
  const { data } = useApi<Country[]>(paths.countries);
  const mine = iso === country;
  return (
    <>
      <Stack.Screen
        options={{
          title: countryName(lang, iso, data?.find((x) => x.iso_code === iso)?.name),
          headerRight: () => (
            <IconButton icon={mine ? 'home' : 'home-outline'} active={mine} label={t(mine ? 'isMyCountry' : 'setMyCountry')} onPress={() => setCountry(iso)} />
          ),
        }}
      />
      <CountryView key={iso} iso={iso} />
    </>
  );
}
