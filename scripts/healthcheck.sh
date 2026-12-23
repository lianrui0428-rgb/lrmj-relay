#!/usr/bin/env bash
# 网关存活与首字延迟快速探活（不含任何真实地址）
set -euo pipefail

BASE_URL="${1:-http://127.0.0.1:3000}"
TIMEOUT="${TIMEOUT:-10}"

printf 'checking %s ...\n' "$BASE_URL/api/status"

HTTP_CODE=$(curl -sS -o /dev/null \
  -w '%{http_code}' \
  --max-time "$TIMEOUT" \
  "$BASE_URL/api/status") || {
    printf 'FAIL: request failed or timed out (%ss)\n' "$TIMEOUT" >&2
    exit 1
  }

if [ "$HTTP_CODE" = "200" ]; then
  printf 'OK: status 200 (%.0f ms)\n' "$(curl -sS -o /dev/null -w '%{time_total}' --max-time "$TIMEOUT" "$BASE_URL/api/status" | awk '{print $1*1000}')"
else
  printf 'FAIL: unexpected HTTP %s\n' "$HTTP_CODE" >&2
  exit 1
fi
