#!/usr/bin/env bash
set -uo pipefail
mkdir -p "$OUT"; D="$GITHUB_WORKSPACE/.github/store"; ID=com.nouvellesdupays.app
export MAESTRO_CLI_NO_ANALYTICS=1 MAESTRO_DRIVER_STARTUP_TIMEOUT=240000
limited() { perl -e 'alarm shift; exec @ARGV or exit 127' "$@"; }
snap() { limited 30 xcrun simctl io "$UDID" screenshot --mask=ignored "$OUT/$1.png" >/dev/null 2>&1 || echo "no picture $1"; }
UDID=$(xcrun simctl list devices available -j | python3 -c "
import json,sys
d=json.load(sys.stdin)['devices']; f=[(k,x['udid']) for k,v in d.items() if 'iOS-26' in k for x in v if x['name']=='iPhone 17']
print(max(f)[1])")
echo "simulator $UDID"
for L in fr en; do
  [ $L = fr ] && R=fr_CI || R=en_NG
  echo "== $L $(date +%T)"
  xcrun simctl shutdown "$UDID" 2>/dev/null; xcrun simctl erase "$UDID"
  xcrun simctl boot "$UDID"; xcrun simctl bootstatus "$UDID" -b >/dev/null
  xcrun simctl spawn "$UDID" defaults write -g AppleLanguages -array "${R/_/-}" "$L"
  xcrun simctl spawn "$UDID" defaults write -g AppleLocale -string "$R"
  xcrun simctl shutdown "$UDID"; xcrun simctl boot "$UDID"; xcrun simctl bootstatus "$UDID" -b >/dev/null
  xcrun simctl status_bar "$UDID" override --time 9:41 --batteryState discharging --batteryLevel 100 --wifiBars 3 --cellularBars 4
  xcrun simctl install "$UDID" "$APP"
  # The first opening fills the app's saved copies, so the pictures do not show loading pages.
  xcrun simctl launch "$UDID" "$ID"; sleep 20; xcrun simctl terminate "$UDID" "$ID"
  xcrun simctl terminate "$UDID" com.apple.mobilesafari 2>/dev/null; xcrun simctl terminate "$UDID" "$ID" 2>/dev/null
  echo "globe $(date +%T)"; (cd "$OUT" && limited 150 maestro --device "$UDID" test "$D/$L-globe.yaml") & sleep 40; for i in $(seq 1 20); do snap "$L-globe-$i"; sleep 4; done; wait
  xcrun simctl terminate "$UDID" com.apple.mobilesafari 2>/dev/null; xcrun simctl terminate "$UDID" "$ID" 2>/dev/null
  echo "africa $(date +%T)"; (cd "$OUT" && limited 150 maestro --device "$UDID" test "$D/$L-africa.yaml") & sleep 75; snap "$L-africa-1"; sleep 30; snap "$L-africa-2"; wait
  xcrun simctl terminate "$UDID" com.apple.mobilesafari 2>/dev/null; xcrun simctl terminate "$UDID" "$ID" 2>/dev/null
  echo "pages $(date +%T)"; (cd "$OUT" && limited 600 maestro --device "$UDID" test "$D/$L-pages.yaml") || { echo "$L pages stopped early"; snap "$L-pages-stopped"; }
  find "$HOME/.maestro/tests" -name "$L-*.png" -exec cp {} "$OUT/" \;
done
echo "done $(date +%T)"; ls "$OUT"
