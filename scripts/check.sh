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
Ohne Option das eingerichtete Projekt prüfen.
--minimal         Struktur und Beispiele vor der Einrichtung
--structure-only  Grundstruktur und Skriptsyntax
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
  echo ".local-only und GitHub-Workflow widersprechen sich." >&2
  exit 2
fi

if [[ ${1:-} != --secrets ]] && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git diff --check
  git diff --cached --check
fi

if [[ -z ${1:-} || $1 == --template ]] &&
   [[ $(git config --local --bool checks.gitleaksDocker 2>/dev/null) == true ]]; then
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
  echo "Arbeite die Checkliste zur Projekteinrichtung in README.md ab." >&2
  exit 2
fi

for document in docs/ARCHITECTURE.md docs/PROJECT_PLAN.md; do
  if ! document_ready "$document"; then
    echo "$document fehlt, ist leer, unlesbar oder enthält Platzhalter." >&2
    exit 2
  fi
done

if ! workflow_ready --project; then
  echo "CI-Konfiguration prüfen." >&2
  exit 2
fi

if ! project_ready; then
  echo "scripts/project-check.sh fehlt oder ist keine angepasste ausführbare Bash-Prüfung." >&2
  exit 2
fi

readme_ready || { echo "Statusanzeigen der Vorlage ersetzen." >&2; exit 2; }
evidence_ready || { echo "Normalfall und absichtlich fehlerhaften Fall in docs/PRUEFNACHWEIS.md dokumentieren." >&2; exit 2; }
bash -e -o pipefail ./scripts/project-check.sh
