import * as WebBrowser from 'expo-web-browser';
import { Alert, Linking, Share } from 'react-native';
import { c } from './theme';
import { safeUrl } from './util';

/** Opens the outlet's own page in a browser tab over the app. */
export async function openPage(url: string, failed: string) {
  const safe = safeUrl(url);
  if (!safe) return Alert.alert(failed);
  try {
    await WebBrowser.openBrowserAsync(safe, { toolbarColor: c.card, showTitle: true });
  } catch {
    openOutside(safe, failed);
  }
}

/** Hands the link to the phone, so a YouTube address opens the YouTube app. */
export async function openOutside(url: string, failed: string) {
  const safe = safeUrl(url);
  try {
    if (!safe) throw new Error('not a web address');
    await Linking.openURL(safe);
  } catch {
    Alert.alert(failed);
  }
}

/** Without a mail app, shows the address so that the reader can still write to it. */
export function openMail(address: string) {
  Linking.openURL(`mailto:${address}`).catch(() => Alert.alert(address));
}

export function shareLink(title: string, url: string) {
  const safe = safeUrl(url);
  if (safe) Share.share({ message: `${title}\n${safe}` }).catch(() => {});
}
