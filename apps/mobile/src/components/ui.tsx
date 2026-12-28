import Ionicons from '@expo/vector-icons/Ionicons';
import { Image } from 'expo-image';
import type { ComponentProps, ReactNode } from 'react';
import { ActivityIndicator, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useStore } from '../lib/store';
import { c } from '../lib/theme';
import { imageUrl } from '../lib/util';

export type IconName = ComponentProps<typeof Ionicons>['name'];

export function IconButton({ icon, label, onPress, active }: { icon: IconName; label: string; onPress: () => void; active?: boolean }) {
  return (
    <Pressable
      onPress={onPress} accessibilityRole="button" accessibilityLabel={label} accessibilityState={{ selected: !!active }}
      style={({ pressed }) => [s.iconButton, pressed && s.pressed]}
    >
      <Ionicons name={icon} size={22} color={active ? c.accent : c.soft} />
    </Pressable>
  );
}

export function Button({ label, onPress }: { label: string; onPress: () => void }) {
  return (
    <Pressable onPress={onPress} accessibilityRole="button" style={({ pressed }) => [s.button, pressed && s.pressed]}>
      <Text style={s.buttonText}>{label}</Text>
    </Pressable>
  );
}

/** A row of choices, one selected. */
export function Chips<T extends string | null>({ items, value, onChange }: {
  items: { key: T; label: string }[]; value: T; onChange: (key: T) => void;
}) {
  return (
    <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={s.chips} style={s.chipRow}>
      {items.map(({ key, label }) => {
        const on = key === value;
        return (
          <Pressable
            key={String(key)} onPress={() => onChange(key)} accessibilityRole="button" accessibilityState={{ selected: on }}
            style={({ pressed }) => [s.chip, on && s.chipOn, pressed && s.pressed]}
          >
            <Text style={[s.chipText, on && s.chipTextOn]}>{label}</Text>
          </Pressable>
        );
      })}
    </ScrollView>
  );
}

/** Underlined tabs inside a screen. */
export function Segments<T extends string>({ items, value, onChange }: { items: { key: T; label: string }[]; value: T; onChange: (key: T) => void }) {
  return (
    <View style={s.segments} accessibilityRole="tablist">
      {items.map(({ key, label }) => {
        const on = key === value;
        return (
          <Pressable key={key} onPress={() => onChange(key)} accessibilityRole="tab" accessibilityState={{ selected: on }} style={[s.segment, on && s.segmentOn]}>
            <Text style={[s.segmentText, on && s.segmentTextOn]} numberOfLines={1} adjustsFontSizeToFit>{label}</Text>
          </Pressable>
        );
      })}
    </View>
  );
}

export function Flag({ url, size = 28 }: { url: string | null | undefined; size?: number }) {
  const uri = imageUrl(url);
  return uri
    ? <Image source={uri} style={{ width: size, height: size * 0.68, borderRadius: 3 }} contentFit="cover" accessible={false} />
    : <View style={{ width: size }} />;
}

/** What a list shows instead of rows: loading, failure with a retry, or a plain message. */
export function ListState({ loading, error, onRetry, message }: { loading: boolean; error: boolean; onRetry: () => void; message: string }) {
  const { t } = useStore();
  if (loading) return <ActivityIndicator color={c.accent} size="large" style={s.state} />;
  return (
    <View style={s.state}>
      <Text style={s.stateText}>{error ? t('offline') : message}</Text>
      {error && <Button label={t('retry')} onPress={onRetry} />}
    </View>
  );
}

export function StaleNote() {
  const { t } = useStore();
  return <Text style={s.stale} accessibilityLiveRegion="polite">{t('stale')}</Text>;
}

/** A row that opens something: a picture or number, a name with a line under it, and what happens on touch. */
export function LinkRow({ left, title, detail, right, icon = 'open-outline', onPress, role = 'link' }: {
  left?: ReactNode; title: string; detail?: string | null; right?: string; icon?: IconName; onPress: () => void; role?: 'link' | 'button';
}) {
  return (
    <Pressable
      onPress={onPress} accessibilityRole={role} accessibilityLabel={[title, detail, right].filter(Boolean).join('. ')}
      style={({ pressed }) => [s.linkRow, pressed && s.pressed]}
    >
      {left}
      <View style={{ flex: 1 }}>
        <Text style={s.linkTitle}>{title}</Text>
        {!!detail && <Text style={s.linkDetail} numberOfLines={2}>{detail}</Text>}
      </View>
      {!!right && <Text style={s.linkRight}>{right}</Text>}
      <Ionicons name={icon} size={20} color={c.soft} />
    </Pressable>
  );
}

export function Intro({ children }: { children: ReactNode }) {
  return <Text style={s.intro}>{children}</Text>;
}

export function Heading({ children }: { children: ReactNode }) {
  return <Text style={s.heading} accessibilityRole="header">{children}</Text>;
}

const s = StyleSheet.create({
  pressed: { opacity: 0.6 },
  iconButton: { width: 44, height: 44, alignItems: 'center', justifyContent: 'center' },
  button: { minHeight: 48, paddingHorizontal: 20, borderRadius: 8, backgroundColor: c.accent, alignItems: 'center', justifyContent: 'center' },
  buttonText: { color: c.onAccent, fontSize: 16, fontWeight: '600' },
  chipRow: { flexGrow: 0 },
  chips: { paddingHorizontal: 16, paddingVertical: 10, gap: 8 },
  chip: { minHeight: 40, paddingHorizontal: 14, borderRadius: 8, backgroundColor: c.card, justifyContent: 'center' },
  chipOn: { backgroundColor: c.accent },
  chipText: { color: c.text, fontSize: 15 },
  chipTextOn: { color: c.onAccent, fontWeight: '600' },
  segments: { flexDirection: 'row', borderBottomWidth: 1, borderBottomColor: c.line },
  segment: { flex: 1, minHeight: 48, paddingHorizontal: 4, alignItems: 'center', justifyContent: 'center', borderBottomWidth: 2, borderBottomColor: 'transparent' },
  segmentOn: { borderBottomColor: c.accent },
  segmentText: { color: c.soft, fontSize: 15 },
  segmentTextOn: { color: c.text, fontWeight: '600' },
  state: { paddingVertical: 48, paddingHorizontal: 32, alignItems: 'center', gap: 20 },
  stateText: { color: c.soft, fontSize: 16, lineHeight: 23, textAlign: 'center' },
  stale: { color: c.accentText, fontSize: 14, paddingHorizontal: 16, paddingVertical: 10 },
  linkRow: { flexDirection: 'row', alignItems: 'center', gap: 12, minHeight: 64, paddingHorizontal: 16, paddingVertical: 10, borderBottomWidth: 1, borderBottomColor: c.line },
  linkTitle: { color: c.text, fontSize: 17, fontWeight: '600' },
  linkDetail: { color: c.soft, fontSize: 14 },
  linkRight: { color: c.accentText, fontSize: 16, fontWeight: '600' },
  intro: { color: c.soft, fontSize: 15, lineHeight: 21, padding: 16, paddingBottom: 8 },
  heading: { color: c.text, fontSize: 19, fontWeight: '700', paddingHorizontal: 16, paddingTop: 20, paddingBottom: 8 },
});
