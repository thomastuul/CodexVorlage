#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

source scripts/validation.sh
open_items=0
next=""
if [[ ! -e .template-state ]]; then
  echo "Projektmodus"
elif [[ -f scripts/project-check.sh || -f .local-only ]]; then
  echo "In Vorbereitung"
else
  echo "Vorlagenmodus"
fi
echo "Verbliebene Vorlagenbestandteile und Einrichtung"

report_open() {
  printf "[OFFEN] %s\n" "$1"
  if [[ -z "$next" && "$1" != .template-state* ]]; then next="$1"; fi
  open_items=$((open_items + 1))
}

report_done() {
  echo "[OK] $1"
}

if [[ -e ".template-state" ]]; then
  report_open ".template-state ist noch vorhanden; erst nach allen anderen Schritten entfernen."
else
  report_done ".template-state wurde entfernt."
fi

for document in docs/ARCHITECTURE.md docs/PROJECT_PLAN.md; do
  if [[ ! -f "$document" ]]; then
    report_open "$document fehlt."
  elif ! document_ready "$document"; then
    report_open "$document ist leer, unlesbar oder enthält Platzhalter."
  else
    report_done "$document enthält keine Vorlagenplatzhalter […]."
  fi
done

if [[ -f .local-only ]] && workflow_ready --project; then
  report_done "Lokaler Betrieb ohne GitHub."
elif [[ -f .local-only ]]; then
  report_open "Lokalen Modus oder GitHub wählen."
elif [[ ! -f ".github/workflows/ci.yml" ]]; then
  report_open ".github/workflows/ci.yml fehlt."
elif workflow_ready --project; then
  report_done "CI enthält den vorgesehenen Prüfschritt."
else
  report_open "CI auf ./scripts/check.sh ohne Modus umstellen."
fi

project_check="scripts/project-check.sh"
if [[ ! -f "$project_check" ]]; then
  report_open "$project_check fehlt; aus scripts/project-check.sh.example ableiten."
elif [[ ! -x "$project_check" ]]; then
  report_open "$project_check ist nicht ausführbar."
elif ! project_ready; then
  report_open "$project_check auf Inhalt, Syntax und Beispieltext prüfen."
else
  report_done "$project_check ist vorhanden, ausführbar und wirkt angepasst."
fi

if grep -Eq "thomastuul/CodexVorlage|type-project%20template" README.md; then
  report_open "README-Badges auf das Zielprojekt umstellen oder weglassen."
fi
if git remote get-url origin 2>/dev/null | grep -Eiq "[:/]thomastuul/CodexVorlage(\.git)?$"; then
  echo "[Hinweis] origin verweist auf die Originalvorlage. Ziel vor Veröffentlichung prüfen."
fi

if [[ "$open_items" -eq 0 ]]; then
  echo "Initialisierung wirkt vollständig. Führe jetzt ./scripts/check.sh aus."
  exit 0
fi

echo "Nächster Schritt: ${next:-Nach bestätigter Gegenprobe Vorlagenmarker entfernen.}"
echo "Anleitung: docs/INITIALISIERUNG.md und prompts/initialisierung.md"
echo "$open_items Initialisierungsschritt(e) offen. Dieses Skript hat keine Dateien geändert."
exit 1
