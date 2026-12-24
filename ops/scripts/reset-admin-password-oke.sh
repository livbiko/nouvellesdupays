#!/usr/bin/env bash
# Sets a NEW admin password for https://nouvellesdupays.com/admin on OKE production.
# Run by the owner in OCI Cloud Shell (network: tekeche-vcn / tekeche-private-subnet).
#
#  1. asks for the new password twice (hidden, min 12 chars);
#  2. hashes it INSIDE the running API pod with the site's own hashPassword()
#     (apps/api/src/adminAuth.js), password sent over stdin only, and checks it
#     back with verifyPassword() before anything changes;
#  3. backs up the current ADMIN_PASSWORD_HASH / ADMIN_TOKEN_SECRET (mode 600);
#  4. patches nouvellesdupays-secrets (stdin only), restarts the API, waits for it;
#  5. tests the live login: wrong password -> 401, new password -> 200.
# The password is never printed or written to disk. A new token secret logs out
# any open admin session.
#
# Rollback: kubectl -n nouvellesdupays patch secret nouvellesdupays-secrets \
#             --type merge --patch-file <backup file> \
#           && kubectl -n nouvellesdupays rollout restart deploy/nouvellesdupays-api
set -euo pipefail

NS=nouvellesdupays
SECRET=nouvellesdupays-secrets
DEPLOY=deploy/nouvellesdupays-api
SITE=https://nouvellesdupays.com
MOD=/app/apps/api/src/adminAuth.js

read -rsp 'New admin password (min 12 characters): ' P1; echo
read -rsp 'Repeat it: ' P2; echo
[ "$P1" = "$P2" ] || { echo 'The two passwords differ - nothing changed.'; exit 1; }
[ "${#P1}" -ge 12 ] || { echo 'Too short (minimum 12) - nothing changed.'; exit 1; }
unset P2

echo '[1/5] hashing inside the API pod...'
HASH=$(printf '%s' "$P1" | kubectl -n "$NS" exec -i "$DEPLOY" -- node -e "
  let s='';process.stdin.setEncoding('utf8');
  process.stdin.on('data',d=>s+=d).on('end',()=>{
    const a=require('$MOD');
    if(!s) process.exit(2);
    const h=a.hashPassword(s);
    if(!a.verifyPassword(s,h)) process.exit(3);
    process.stdout.write(h);
  });")
[[ "$HASH" =~ ^[0-9a-f]{32}:[0-9a-f]{128}$ ]] || { echo "Unexpected hash format - nothing changed."; exit 1; }
TOKEN_SECRET=$(openssl rand -hex 32)

echo '[2/5] backing up current admin keys...'
mkdir -p ~/ndp-win && chmod 700 ~/ndp-win
BK=~/ndp-win/admin-secret-before-$(date -u +%Y%m%dT%H%M%SZ).json
umask 077
kubectl -n "$NS" get secret "$SECRET" -o json \
  | jq '{data:{ADMIN_PASSWORD_HASH:.data.ADMIN_PASSWORD_HASH, ADMIN_TOKEN_SECRET:.data.ADMIN_TOKEN_SECRET}}' > "$BK"
echo "      backup: $BK"

echo '[3/5] patching secret...'
jq -n --arg h "$(printf '%s' "$HASH" | base64 -w0)" --arg t "$(printf '%s' "$TOKEN_SECRET" | base64 -w0)" \
  '{data:{ADMIN_PASSWORD_HASH:$h, ADMIN_TOKEN_SECRET:$t}}' \
  | kubectl -n "$NS" patch secret "$SECRET" --type merge --patch-file /dev/stdin
unset TOKEN_SECRET

echo '[4/5] restarting API...'
kubectl -n "$NS" rollout restart "$DEPLOY"
kubectl -n "$NS" rollout status "$DEPLOY" --timeout=180s

echo '[5/5] testing live login...'
sleep 5
BAD=$(curl -s -o /dev/null -w '%{http_code}' -H 'Content-Type: application/json' \
  -d '{"password":"definitely-not-the-password"}' "$SITE/api/admin/login")
GOOD=$(printf '%s' "$P1" | jq -Rs '{password:.}' | curl -s -o /dev/null -w '%{http_code}' \
  -H 'Content-Type: application/json' --data-binary @- "$SITE/api/admin/login")
unset P1
echo "      wrong password -> $BAD (want 401); new password -> $GOOD (want 200)"
if [ "$BAD" = 401 ] && [ "$GOOD" = 200 ]; then
  echo "DONE. Log in at $SITE/admin/login"
else
  echo "Login test did not pass. Rollback command is at the top of this script (backup: $BK)."
  exit 1
fi
