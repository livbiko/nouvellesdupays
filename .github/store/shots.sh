#!/usr/bin/env bash
set -uo pipefail
mkdir -p "$OUT"; D="$GITHUB_WORKSPACE/.github/store"; ID=com.nouvellesdupays.app
export MAESTRO_CLI_NO_ANALYTICS=1 MAESTRO_DRIVER_STARTUP_TIMEOUT=240000
UDID=$(xcrun simctl list devices available -j | python3 -c "
import json,sys
d=json.load(sys.stdin)['devices']; f=[(k,x['udid']) for k,v in d.items() if 'iOS-26' in k for x in v if x['name']=='iPhone 17']
print(max(f)[1])")
echo "simulator $UDID"; failed=0
for L in fr en; do
  [ $L = fr ] && R=fr_CI || R=en_NG
  xcrun simctl shutdown "$UDID" 2>/dev/null; xcrun simctl erase "$UDID"
  xcrun simctl boot "$UDID"; xcrun simctl bootstatus "$UDID" -b >/dev/null
  xcrun simctl spawn "$UDID" defaults write -g AppleLanguages -array "${R/_/-}" "$L"
  xcrun simctl spawn "$UDID" defaults write -g AppleLocale -string "$R"
  xcrun simctl shutdown "$UDID"; xcrun simctl boot "$UDID"; xcrun simctl bootstatus "$UDID" -b >/dev/null
  xcrun simctl status_bar "$UDID" override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3 --cellularBars 4
  xcrun simctl install "$UDID" "$APP"
  # The first opening fills the app's saved copies, so the pictures do not show loading pages.
  xcrun simctl launch "$UDID" "$ID"; sleep 25; xcrun simctl terminate "$UDID" "$ID"
  (cd "$OUT" && maestro --device "$UDID" test "$D/$L.yaml") || { echo "::warning::$L stopped early"; failed=1; xcrun simctl io "$UDID" screenshot "$OUT/$L-stopped.png"; }
done
ls "$OUT"; exit $failed
