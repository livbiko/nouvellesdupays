import { Stack } from 'expo-router';

export const unstable_settings = { anchor: 'index' };

/** A country opens inside the Countries tab, so the menu at the bottom stays on every page. */
export default function CountriesLayout() {
  return <Stack screenOptions={{ headerShown: false }} />;
}
