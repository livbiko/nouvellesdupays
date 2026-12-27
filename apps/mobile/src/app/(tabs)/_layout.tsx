import Ionicons from '@expo/vector-icons/Ionicons';
import { Tabs } from 'expo-router';
import type { IconName } from '../../components/ui';
import type { Key } from '../../lib/i18n';
import { useStore } from '../../lib/store';
import { c } from '../../lib/theme';

const TABS: { name: string; title: Key; icon: IconName }[] = [
  { name: 'index', title: 'news', icon: 'newspaper' },
  { name: 'countries', title: 'countries', icon: 'earth' },
  { name: 'videos', title: 'videos', icon: 'play-circle' },
  { name: 'saved', title: 'saved', icon: 'bookmark' },
  { name: 'settings', title: 'settings', icon: 'settings' },
];

export default function TabLayout() {
  const { t } = useStore();
  return (
    <Tabs screenOptions={{ tabBarActiveTintColor: c.accent, tabBarInactiveTintColor: c.soft, headerShadowVisible: false, tabBarHideOnKeyboard: true, tabBarAllowFontScaling: false }}>
      {TABS.map(({ name, title, icon }) => (
        <Tabs.Screen
          key={name} name={name}
          options={{
            title: t(title),
            headerShown: name !== 'countries', // the globe has its own title
            tabBarIcon: ({ focused }) => <Ionicons name={(focused ? icon : `${icon}-outline`) as IconName} size={24} color={focused ? c.accent : c.soft} />,
          }}
        />
      ))}
    </Tabs>
  );
}
