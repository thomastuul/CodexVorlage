#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

# shellcheck source=scripts/validation.sh
source scripts/validation.sh

if (( $# > 1 )); then echo "Nur eine Option erlaubt." >&2; exit 2; fi
if [[ ${1:-} == --help ]]; then
  cat <<'HELP'
./scripts/check.sh [Option]
Ohne Option die Unterlagen prüfen und vereinbarte Projekttests ausführen.
--minimal         Struktur und Beispiele vor der Einrichtung
--structure-only  Grundstruktur, Skriptsyntax und lokale Dateilinks
--template        Vorlage prüfen und auf bereits behobene Fehler testen
--secrets         Lokale Historie und Dateien mit Gitleaks
--help            Diese Übersicht
Erfolg 0. Bei Fehlern gilt der Status des fehlgeschlagenen Befehls.
Secret-Check: 1 Treffer, 2 technische Fehler. Ungültige Optionen: 2.
HELP
  exit 0
fi
structure_ready
state=$(project_state 0)
if [[ $state == invalid && ${1:-} != --secrets ]]; then
  echo "Widerspruch zwischen Basisprojekt, Projektprüfungen oder GitHub-Workflows. Siehe docs/INITIALISIERUNG.md." >&2
  exit 2
fi

if [[ -e .git && ${1:-} != --secrets ]] && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git diff --check
  git diff --cached --check
fi

if [[ -z ${1:-} || $1 == --template ]] && docker_scanner_enabled; then
  bash scripts/secrets.sh
fi

case "${1:-}" in
  --secrets)
    exec bash scripts/secrets.sh
    ;;
  --template)
    exec ./scripts/template-check.sh
    ;;
  --minimal|--structure-only)
    for script in scripts/check.sh scripts/template-check.sh scripts/doctor.sh scripts/validation.sh; do
      if [[ -f "$script" ]]; then
        bash -n "$script"
      fi
    done
    if [[ "$1" == --minimal ]]; then
      if [[ $state != template && $state != preparing ]]; then
        echo ".template-state fehlt bereits. Nutze ./scripts/check.sh." >&2
        exit 2
      fi
      for example in examples/*.sh; do
        if [[ -f "$example" ]]; then
          bash -n "$example"
        fi
      done
      echo "Minimal-Modus: Struktur und Bash-Syntax geprüft. Keine Projekttests ausgeführt."
    else
      project_links_ready || exit 2
    fi
    exit 0
    ;;
  "")
    ;;
  *)
    echo "Unbekannte Option: $1" >&2
    echo "Verwendung: $0 [--minimal|--template|--structure-only|--secrets]" >&2
    exit 2
    ;;
esac

if [[ $state == template || $state == preparing ]]; then
  echo "Das Projekt ist noch nicht fertig eingerichtet." >&2
  echo "Öffne docs/INITIALISIERUNG.md oder starte ./scripts/doctor.sh." >&2
  exit 2
fi

documents=(docs/PROJECT_PLAN.md)
if [[ ! -f .basisprojekt ]]; then documents+=(docs/ARCHITECTURE.md); fi
for document in "${documents[@]}"; do
  if ! document_ready "$document"; then
    echo "$document fehlt, ist leer, unlesbar oder enthält Platzhalter." >&2
    exit 2
  fi
done

handoff_ready || { echo "docs/UEBERGABE.md mit Stand, nächstem Schritt und Startauftrag ausfüllen." >&2; exit 2; }
readme_ready || { echo "Statusanzeigen der Vorlage ersetzen." >&2; exit 2; }
project_links_ready || exit 2
if [[ -f .basisprojekt ]]; then
  echo "Basisprojekt: Unterlagen formal geprüft. Das Ergebnis anhand des Plans selbst beurteilen."
  exit 0
fi

if ! workflow_ready --project; then
  echo "CI-Konfiguration prüfen." >&2
  exit 2
fi

if ! project_ready; then
  echo "scripts/project-check.sh fehlt oder ist keine angepasste ausführbare Bash-Prüfung." >&2
  exit 2
fi

evidence_ready || { echo "Normalfall und absichtlich fehlerhaften Fall in docs/PRUEFNACHWEIS.md dokumentieren." >&2; exit 2; }
bash -e -o pipefail ./scripts/project-check.sh
