#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

open_items=0

report_open() {
  echo "[offen] $1"
  open_items=$((open_items + 1))
}

report_done() {
  echo "[ok] $1"
}

if [[ -e ".template-state" ]]; then
  report_open ".template-state ist noch vorhanden; erst nach allen anderen Schritten entfernen."
else
  report_done ".template-state wurde entfernt."
fi

for document in docs/ARCHITECTURE.md docs/PROJECT_PLAN.md; do
  if [[ ! -f "$document" ]]; then
    report_open "$document fehlt."
  elif grep -Fq '[…]' "$document"; then
    report_open "$document enthält noch Vorlagenplatzhalter […]."
  else
    report_done "$document enthält keine Vorlagenplatzhalter […]."
  fi
done

if [[ ! -f ".github/workflows/ci.yml" ]]; then
  report_open ".github/workflows/ci.yml fehlt."
elif grep -Fq './scripts/check.sh --template' .github/workflows/ci.yml; then
  report_open "CI verwendet noch den Vorlagenmodus; auf ./scripts/check.sh umstellen."
elif grep -Fq './scripts/check.sh' .github/workflows/ci.yml; then
  report_done "CI ruft den Projektcheck auf."
else
  report_open "CI enthält keinen erkennbaren Aufruf von ./scripts/check.sh."
fi

project_check="scripts/project-check.sh"
if [[ ! -f "$project_check" ]]; then
  report_open "$project_check fehlt; aus scripts/project-check.sh.example ableiten."
elif [[ ! -x "$project_check" ]]; then
  report_open "$project_check ist nicht ausführbar."
elif grep -Fq 'Keine projektspezifische Prüfung konfiguriert.' "$project_check"; then
  report_open "$project_check enthält noch die Beispielmeldung statt echter Prüfungen."
else
  report_done "$project_check ist vorhanden, ausführbar und wirkt angepasst."
fi

if [[ "$open_items" -eq 0 ]]; then
  echo "Initialisierung wirkt vollständig. Führe jetzt ./scripts/check.sh aus."
  exit 0
fi

echo "$open_items Initialisierungsschritt(e) offen. Dieses Skript hat keine Dateien geändert."
exit 1
