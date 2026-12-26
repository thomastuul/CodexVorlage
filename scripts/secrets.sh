#!/usr/bin/env bash
set -euo pipefail

scanner=(gitleaks)
if [[ -e .git ]] && [[ $(git config --local --bool checks.gitleaksDocker 2>/dev/null) == true ]]; then
  scanner=(docker run --rm --pull=never --network none --read-only
    --cap-drop=ALL --security-opt no-new-privileges
    --user "$(id -u):$(id -g)" --mount "type=bind,src=$PWD,dst=/repo,readonly"
    --workdir /repo)
  if [[ -f .git ]]; then
    # Verknüpfte Arbeitskopien verweisen auf das gemeinsame Git-Verzeichnis.
    common=$(git rev-parse --path-format=absolute --git-common-dir) || exit 2
    scanner+=(--mount "type=bind,src=$common,dst=$common,readonly")
  fi
  scanner+=(ki-projekte-gitleaks:8.30.1)
  history=(git .)
  directory=(dir .)
elif ! command -v gitleaks >/dev/null; then
  echo "Gitleaks fehlt." >&2
  exit 2
elif gitleaks git --help >/dev/null 2>&1 && gitleaks dir --help >/dev/null 2>&1; then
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
  "${scanner[@]}" "$@" --redact --exit-code 23 >/dev/null 2>&1 || status=$?
  case $status in
    0) echo "[OK] $label ohne Treffer" ;;
    23) echo "[Treffer] $label prüfen." >&2; if (( result == 0 )); then result=1; fi ;;
    *) echo "[Fehler] $label (Status $status)." >&2; result=2 ;;
  esac
}

if [[ -e .git ]] && [[ $(git rev-parse --show-toplevel 2>/dev/null || true) == "$PWD" ]] &&
   [[ $(git rev-parse --is-shallow-repository) == false ]] &&
   git rev-parse --verify HEAD >/dev/null 2>&1; then
  scan Historie "${history[@]}" "--log-opts=--all --full-history -m"
else
  echo "Git-Historie fehlt oder ist unvollständig." >&2
  result=2
fi
scan Arbeitsverzeichnis "${directory[@]}"
exit "$result"
