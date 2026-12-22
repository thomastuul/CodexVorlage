#!/usr/bin/env bash
set -euo pipefail

case "${GITHUB_EVENT_NAME:-}" in
  pull_request) base=${PR_BASE:?PR-Basis fehlt} ;;
  push) base=${PUSH_BEFORE:?Push-Basis fehlt} ;;
  *) echo "Unbekanntes CI-Ereignis." >&2; exit 2 ;;
esac
[[ $base =~ ^[0-9a-f]{40}$ ]] || { echo "Ungültige Git-Basis." >&2; exit 2; }
if [[ $GITHUB_EVENT_NAME == push && $base =~ ^0+$ ]]; then
  base=$(git hash-object -t tree /dev/null)
fi
git diff --check "$base" HEAD
