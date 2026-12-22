#!/usr/bin/env bash
set -euo pipefail

command -v gitleaks >/dev/null || { echo "Gitleaks fehlt." >&2; exit 2; }
if gitleaks git --help >/dev/null 2>&1 && gitleaks dir --help >/dev/null 2>&1; then
  history=(git .)
  directory=(dir .)
elif gitleaks detect --help >/dev/null 2>&1; then
  history=(detect --source .)
  directory=(detect --source . --no-git)
else
  echo "Gitleaks nicht kompatibel." >&2
  exit 2
fi

result=0
scan() {
  local label=$1 status=0
  shift
  gitleaks "$@" --redact --exit-code 23 >/dev/null 2>&1 || status=$?
  case $status in
    0) echo "[OK] $label ohne Treffer" ;;
    23) echo "[Treffer] $label prüfen." >&2; if (( result == 0 )); then result=1; fi ;;
    *) echo "[Fehler] $label (Status $status)." >&2; result=2 ;;
  esac
}

if [[ $(git rev-parse --show-toplevel 2>/dev/null || true) == "$PWD" ]] &&
   git rev-parse --verify HEAD >/dev/null 2>&1; then
  scan Historie "${history[@]}"
else
  echo "Git-Historie nicht verfügbar." >&2
  result=2
fi
scan Arbeitsverzeichnis "${directory[@]}"
exit "$result"
