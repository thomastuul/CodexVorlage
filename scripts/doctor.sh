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
if [[ -z "$verbose" && $(project_state 0) == template ]]; then
  guided=true
  echo "Willkommen bei der KI-Projektvorlage!"
  echo "Die Einrichtung steht noch aus. Das ist bei einer neuen Kopie normal."
  echo "Öffne EINSTEIGER.md oder starte das Interview mit deinem Assistenten."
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

documents=(docs/ARCHITECTURE.md docs/PROJECT_PLAN.md)
if [[ $guided == true ]]; then documents=(docs/PROJECT_PLAN.md docs/ARCHITECTURE.md); fi
for document in "${documents[@]}"; do
  if [[ ! -f "$document" ]]; then
    report_open "$document fehlt."
  elif ! document_ready "$document"; then
    task="Beschreiben, wie das Programm aufgebaut sein soll."
    if [[ $document == docs/PROJECT_PLAN.md ]]; then task="Ziel und erste Funktion festlegen."; fi
    report_open "$document lesbar anlegen und Platzhalter ausfüllen (prompts/initialisierung.md, Abschnitt 3)." "$task"
  else
    report_done "$document enthält keine Vorlagenplatzhalter […]."
  fi
done

if [[ -f .local-only ]] && diagnose_workflow --project; then
  report_done "Lokaler Betrieb ohne GitHub."
elif [[ -f .local-only ]]; then
  report_open "Lokalen Modus oder GitHub wählen."
elif [[ ! -f ".github/workflows/ci.yml" ]]; then
  report_open ".github/workflows/ci.yml fehlt."
elif [[ -e .template-state ]] && workflow_ready --template >/dev/null 2>&1; then
  report_done "Automatische Prüfungen der Vorlage eingerichtet."
  report_open "Lokale Prüfungen oder GitHub wählen und Projektprüfung einrichten." "Lokale Prüfungen oder GitHub wählen."
elif diagnose_workflow --project; then
  report_done "CI enthält den vorgesehenen Prüfschritt."
else
  report_open "Lokale Prüfungen oder GitHub wählen und Einstellungen für automatische Prüfungen prüfen."
fi

project_check="scripts/project-check.sh"
if [[ ! -f "$project_check" ]]; then
  report_open "$project_check fehlt; aus scripts/project-check.sh.example ableiten." "Automatische Tests für dein Programm einrichten."
elif [[ ! -x "$project_check" ]]; then
  report_open "$project_check ist nicht ausführbar."
elif ! project_ready; then
  report_open "$project_check auf Inhalt, Syntax und Beispieltext prüfen."
else
  report_done "$project_check ist vorhanden, ausführbar und wirkt angepasst."
fi

evidence_ready || report_open "Aktuelle Prüfsumme, Positiv- und Negativtest in docs/PRUEFNACHWEIS.md belegen." "Tests ausprobieren und Ergebnisse festhalten."
if [[ -f README.md ]] && ! readme_ready; then
  report_open "README-Statusanzeigen auf das Zielprojekt umstellen oder weglassen." "Projektbeschreibung und Statusanzeigen anpassen."
fi
if [[ -n "$finish_task" ]]; then printf '[ ] %s\n' "$finish_task"; fi
if git remote get-url origin 2>/dev/null | grep -Eiq "[:/]thomastuul/(KI-Projektvorlage|CodexVorlage)(\.git)?$"; then
  echo "[Hinweis] Das Git-Ziel (origin) ist die Originalvorlage. Prüfe vor dem Veröffentlichen die Adresse."
fi

case $(project_state "$open_items") in
  invalid) echo "Projektstatus: Ungültig (.local-only und GitHub-Workflow)" ;;
  preparing) echo "Projektstatus: In Vorbereitung" ;;
  template)
    echo "Projektstatus: Vorlage"
    if [[ $guided == true ]]; then echo "Technische Details: ./scripts/doctor.sh --verbose"; fi
    next="Starte das Interview aus prompts/gefuehrte-initialisierung.md." ;;
  incomplete) echo "Projektstatus: Unvollständig" ;;
  initialized) echo "Projektstatus: Initialisiert (Strukturprüfung)" ;;
esac

if [[ "$open_items" -eq 0 ]]; then
  echo "Das Projekt scheint vollständig eingerichtet. Führe jetzt ./scripts/check.sh aus."
  exit 0
fi

echo "Nächster Schritt: ${next:-Nach Prüfung beider Testfälle und Freigabe .template-state entfernen.}"
echo "Anleitung: docs/INITIALISIERUNG.md und prompts/initialisierung.md"
echo "Offene Aufgaben: $open_items. Dieses Skript hat keine Dateien geändert."
exit 1
