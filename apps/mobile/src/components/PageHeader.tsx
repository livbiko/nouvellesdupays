import { Image } from 'expo-image';
import type { ReactNode } from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { c } from '../lib/theme';

// A still of the globe on the Countries tab, faded into the page's background (c.bg).
const GLOBE = require('../../assets/header-globe.webp');

/** The top of every page: the site's name, then what this page is. `plain` leaves out the picture, where the real globe follows. */
export function PageHeader({ children, left, right, plain }: { children: ReactNode; left?: ReactNode; right?: ReactNode; plain?: boolean }) {
  const insets = useSafeAreaInsets();
  return (
    <View style={[s.header, { paddingTop: insets.top + 12 }]}>
      {!plain && <Image source={GLOBE} style={StyleSheet.absoluteFill} contentFit="contain" contentPosition="top right" accessible={false} />}
      {left}
      <View style={s.words}>
        <Text style={s.brand} accessibilityRole="header">Nouvelles<Text style={{ color: c.accent }}>Du</Text>Pays</Text>
        {typeof children === 'string' ? <Text style={s.intro}>{children}</Text> : children}
      </View>
      {right}
    </View>
  );
}

const s = StyleSheet.create({
  header: { flexDirection: 'row', alignItems: 'center', gap: 8, paddingHorizontal: 16, paddingBottom: 12, overflow: 'hidden' },
  words: { flex: 1, gap: 4 },
  brand: { color: c.text, fontSize: 24, fontWeight: '700' },
  intro: { color: c.soft, fontSize: 15, minHeight: 30 },
});
