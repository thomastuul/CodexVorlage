#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
root=$PWD
project="$(mktemp -d)"
trap 'rm -rf -- "$project"' EXIT
mkdir "$project/scripts"
cp scripts/secrets.sh scripts/check.sh scripts/doctor.sh scripts/ci-check.rb scripts/validation.sh "$project/scripts/"
cd "$project"
cp "$root/scripts/template-check.sh" scripts/
mkdir -p docs prompts .github/workflows
echo Regeln > AGENTS.md
echo Projekt > README.md
echo Architektur > docs/ARCHITECTURE.md
echo Plan > docs/PROJECT_PLAN.md
write_handoff() {
  cat > docs/UEBERGABE.md <<'HANDOFF'
# Übergabe

- Stand: Begrüßung entworfen, noch nicht abgenommen.
- Nächster Schritt: Wortlaut mit der Zielgruppe prüfen.

## Neuer Chat

Lies AGENTS.md, docs/PROJECT_PLAN.md und docs/UEBERGABE.md.
Vergleiche die Dateien. Ändere nichts und übernimm keine alten Freigaben.
HANDOFF
}
write_handoff
printf "Positiv: Beispiel Code 0\nNegativ: Fehler erkannt Code 1\n" > docs/PRUEFNACHWEIS.md
printf '%s\n' '#!/usr/bin/env bash' 'set -euo pipefail' '[[ -s docs/PROJECT_PLAN.md ]]' 'echo Projektcheck' > scripts/project-check.sh
chmod +x scripts/project-check.sh

record_sum() {
  sed -i '/^Prüfsumme:/d' docs/PRUEFNACHWEIS.md
  echo "Prüfsumme: $(cksum < scripts/project-check.sh)" >> docs/PRUEFNACHWEIS.md
}
record_sum

expect() {
  local expected=$1 actual=0
  shift
  "$@" >/dev/null 2>&1 || actual=$?
  if [[ $actual != "$expected" ]]; then
    echo "$*: erwartet $expected, erhalten $actual" >&2
    exit 1
  fi
}
