import { useState } from 'react';
import { RefreshControl } from 'react-native';
import { c } from '../lib/theme';

/** Pull-to-refresh spins only for the reader's own pull, not for every background load. */
export function usePull(reload: () => Promise<void>) {
  const [pulling, setPulling] = useState(false);
  return (
    <RefreshControl
      refreshing={pulling} tintColor={c.accent} colors={[c.accent]} progressBackgroundColor={c.card}
      onRefresh={() => { setPulling(true); reload().finally(() => setPulling(false)); }}
    />
  );
}
