import Ionicons from '@expo/vector-icons/Ionicons';
import Constants from 'expo-constants';
import { router } from 'expo-router';
import { Pressable, ScrollView, StyleSheet, Text } from 'react-native';
import { PageHeader } from '../../components/PageHeader';
import { Chips, Heading, type IconName } from '../../components/ui';
import { EMAIL, SITE } from '../../lib/api';
import { countryName, type Lang } from '../../lib/i18n';
import { openMail, openPage } from '../../lib/links';
import { useStore } from '../../lib/store';
import { c } from '../../lib/theme';

export default function Settings() {
  const { t, lang, language, setLanguage, country } = useStore();
  const page = (path: string) => () => openPage(SITE + path, t('openFailed'));
  return (
    <>
      <PageHeader>{t('settings')}</PageHeader>
      <ScrollView contentContainerStyle={{ paddingBottom: 32 }}>
        <Heading>{t('myCountry')}</Heading>
        <Row label={countryName(lang, country)} action={t('change')} onPress={() => router.dismissTo('/countries')} />
        <Heading>{t('language')}</Heading>
        <Chips<Lang | null>
          value={language} onChange={setLanguage}
          items={[{ key: null, label: t('auto') }, { key: 'fr', label: 'Français' }, { key: 'en', label: 'English' }]}
        />
        <Heading>{t('about')}</Heading>
        <Text style={s.text}>{t('aboutText')}</Text>
        <Text style={s.text}>{t('dataText')}</Text>
        <Text style={s.text}>{t('publisher')}</Text>
      <Row label={t('website')} icon="open-outline" onPress={page('/')} />
        <Row label={t('privacy')} icon="open-outline" onPress={page('/privacy')} />
        <Row label={t('contact')} icon="open-outline" onPress={page('/contact')} />
      <Row label={EMAIL} icon="mail-outline" onPress={() => openMail(EMAIL)} />
        <Text style={s.text}>{`Version ${Constants.expoConfig?.version ?? ''}`}</Text>
      </ScrollView>
    </>
  );
}

function Row({ label, action, icon, onPress }: { label: string; action?: string; icon?: IconName; onPress: () => void }) {
  return (
    <Pressable onPress={onPress} accessibilityRole="button" style={({ pressed }) => [s.row, pressed && { backgroundColor: c.card }]}>
      <Text style={s.label}>{label}</Text>
      {action && <Text style={s.action}>{action}</Text>}
      {icon && <Ionicons name={icon} size={20} color={c.soft} />}
    </Pressable>
  );
}

const s = StyleSheet.create({
  row: { flexDirection: 'row', alignItems: 'center', gap: 12, minHeight: 54, paddingHorizontal: 16 },
  label: { flex: 1, color: c.text, fontSize: 17 },
  action: { color: c.accentText, fontSize: 15 },
  text: { color: c.soft, fontSize: 15, lineHeight: 22, paddingHorizontal: 16, paddingVertical: 6 },
});
