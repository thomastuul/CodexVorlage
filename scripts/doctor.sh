#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

source scripts/validation.sh
if (( $# > 1 )); then echo "Nur eine Option erlaubt." >&2; exit 2; fi
case "${1:-}" in
  --help)
    cat <<'HELP'
./scripts/doctor.sh [Option]
Ohne Option Einrichtung prüfen, ohne Projektcode auszuführen.
--requirements  Verfügbare Werkzeuge prüfen
--verbose       Technische Details und alle Prüfergebnisse anzeigen
--help          Diese Übersicht
0 vollständig, 1 offene Punkte, 2 ungültige Verwendung.
HELP
    exit 0 ;;
  --requirements) requirements --project; exit ;;
  --verbose|"") ;;
  *) echo "Ungültige Option. Nutze --help." >&2; exit 2 ;;
esac
verbose=${1:-}
diagnose_workflow() {
  local detail result=0
  detail=$(workflow_ready "$1" 2>&1) || result=$?
  if [[ -n "$detail" && ( $verbose == --verbose || $result == 0 ) ]]; then
    echo "$detail" >&2
  fi
  return "$result"
}
open_items=0
next=""
guided=false
finish_task=""
state=$(project_state 0)
if [[ -z "$verbose" && $state == template ]]; then
  guided=true
  echo "Willkommen bei der KI-Projektvorlage!"
  echo "Die Einrichtung steht noch aus. Das ist bei einer neuen Kopie normal."
  echo "Öffne EINSTEIGER.md oder starte das Interview mit deinem Assistenten."
  echo "Für ein Basisprojekt brauchst du keine Softwareentwicklung oder Installation."
  echo "Offene Aufgaben:"
fi
report_open() {
  if [[ $guided == true ]]; then
    if [[ $1 == .template-state* ]]; then
      finish_task=$2
    else
      printf '[ ] %s\n' "${2:-$1}"
    fi
  else
    printf "[OFFEN] %s\n" "$1"
  fi
  if [[ -z "$next" && "$1" != .template-state* ]]; then next="$1"; fi
  open_items=$((open_items + 1))
}

report_done() {
  if [[ $guided == false ]]; then echo "[OK] $1"; fi
}

structure_ready || report_open "Grundstruktur wiederherstellen."
if [[ -e ".template-state" ]]; then
  report_open ".template-state ist noch vorhanden; erst nach allen anderen Schritten entfernen." "Einrichtung nach Prüfung und Freigabe abschließen."
else
  report_done ".template-state wurde entfernt."
fi

if ! document_ready docs/PROJECT_PLAN.md; then
  report_open "docs/PROJECT_PLAN.md ausfüllen und Platzhalter ersetzen." "Ziel, erstes Ergebnis und Abnahme festlegen."
else
  report_done "Projektplan ohne Vorlagenplatzhalter vorhanden."
fi

if ! handoff_ready; then
  report_open "docs/UEBERGABE.md mit Stand, nächstem Schritt und Startauftrag ausfüllen." "Stand und nächsten Schritt für den nächsten Chat festhalten."
else
  report_done "Übergabe und Startauftrag vorhanden."
fi

if [[ $state == invalid ]]; then
  report_open "Profilkonflikt prüfen (.basisprojekt, .local-only, Projektprüfungen, aktive Workflows)."
elif [[ -e .template-state && ! -f .basisprojekt && ! -f .local-only &&
        ! -e scripts/project-check.sh && ! -e docs/PRUEFNACHWEIS.md ]]; then
  report_open "Profil wählen (.basisprojekt, .local-only oder GitHub). Nur bei Projektprüfungen ist docs/PRUEFNACHWEIS.md nötig." "Basisprojekt oder Projekt mit automatisierten Prüfungen wählen."
elif [[ -f .basisprojekt ]]; then
  report_done "Basisprojekt mit fachlicher Abnahme."
else
  if ! document_ready docs/ARCHITECTURE.md; then
    report_open "docs/ARCHITECTURE.md ausfüllen und Platzhalter ersetzen."
  else
    report_done "Architektur ohne Vorlagenplatzhalter vorhanden."
  fi

  if [[ -f .local-only ]]; then
    report_done "Lokale Projektprüfungen."
  elif [[ ! -f .github/workflows/ci.yml ]]; then
    report_open "Profil wählen (.basisprojekt, .local-only oder GitHub mit .github/workflows/ci.yml)."
  elif diagnose_workflow --project; then
    report_done "CI enthält den vorgesehenen Prüfschritt."
  else
    report_open "Basisprojekt, lokale Prüfungen oder GitHub wählen und Workflow prüfen."
  fi

  if ! project_ready; then
    report_open "scripts/project-check.sh fehlt oder ist keine angepasste ausführbare Bash-Prüfung."
  else
    report_done "scripts/project-check.sh ist vorhanden, ausführbar und wirkt angepasst."
  fi
  evidence_ready || report_open "Aktuelle Prüfsumme, Positiv- und Negativtest in docs/PRUEFNACHWEIS.md belegen."
fi
project_links_ready || report_open "Fehlende lokale Linkziele in den Projektunterlagen prüfen."
if [[ -f README.md ]] && ! readme_ready; then
  report_open "README-Statusanzeigen auf das Zielprojekt umstellen oder weglassen." "Projektbeschreibung und Statusanzeigen anpassen."
fi
if [[ -n "$finish_task" ]]; then printf '[ ] %s\n' "$finish_task"; fi
if [[ -e .git && ! -L .git ]] && git remote get-url origin 2>/dev/null | grep -Eiq "[:/]thomastuul/(KI-Projektvorlage|CodexVorlage)(\.git)?$"; then
  echo "[Hinweis] Das Git-Ziel (origin) ist die Originalvorlage. Prüfe vor dem Veröffentlichen die Adresse."
fi

case $(project_state "$open_items") in
  invalid) echo "Projektstatus: Ungültig (widersprüchliche Profile)" ;;
  preparing) echo "Projektstatus: In Vorbereitung" ;;
  template)
    echo "Projektstatus: Vorlage"
    if [[ $guided == true ]]; then echo "Technische Details: ./scripts/doctor.sh --verbose"; fi
    next="Nutze den Startauftrag in prompts/einsteiger.md." ;;
  incomplete) echo "Projektstatus: Unvollständig" ;;
  initialized) echo "Projektstatus: Initialisiert (Strukturprüfung)" ;;
esac

if [[ "$open_items" -eq 0 ]]; then
  if [[ -f .basisprojekt ]]; then
    echo "Prüfe das Ergebnis jetzt anhand der Abnahmekriterien im Plan."
  else
    echo "Führe jetzt ./scripts/check.sh aus."
  fi
  exit 0
fi

echo "Nächster Schritt: ${next:-Nach Prüfung des gewählten Profils und Freigabe .template-state entfernen.}"
echo "Anleitung: docs/INITIALISIERUNG.md und prompts/initialisierung.md"
echo "Offene Aufgaben: $open_items. Dieses Skript hat keine Dateien geändert."
exit 1
