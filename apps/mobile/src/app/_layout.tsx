import { DarkTheme, Stack, ThemeProvider } from 'expo-router';
import { StatusBar } from 'expo-status-bar';
import { StoreProvider, useStore } from '../lib/store';
import { c } from '../lib/theme';

const theme = { ...DarkTheme, colors: { ...DarkTheme.colors, background: c.bg, card: c.bg, text: c.text, border: c.line, primary: c.accent } };

export default function RootLayout() {
  return (
    <ThemeProvider value={theme}>
      <StatusBar style="light" />
      <StoreProvider><Screens /></StoreProvider>
    </ThemeProvider>
  );
}

function Screens() {
  const { t } = useStore();
  return (
    <Stack screenOptions={{ headerShadowVisible: false, headerBackTitle: t('back') }}>
      <Stack.Screen name="(tabs)" options={{ headerShown: false }} />
      <Stack.Screen name="country/[iso]" options={{ headerShown: false }} />
    </Stack>
  );
}
