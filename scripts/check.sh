#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

# shellcheck source=scripts/validation.sh
source scripts/validation.sh

structure_ready

if [[ ${1:-} != --secrets ]] && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git diff --check
  git diff --cached --check
fi

case "${1:-}" in
  --secrets)
    command -v gitleaks >/dev/null || { echo "Gitleaks fehlt. Keine Prüfung durchgeführt." >&2; exit 2; }
    result=0
    for scope in git dir; do
      if gitleaks "$scope" --redact . >/dev/null 2>&1; then
        echo "[OK] Gitleaks $scope"
      else
        echo "Gitleaks $scope: Treffer oder Prüffehler (Status $?)." >&2
        result=1
      fi
    done
    exit "$result"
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
      if [[ ! -f .template-state ]]; then
        echo "Projekt bereits ohne Vorlagenmarker. Nutze ./scripts/check.sh." >&2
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

if [[ -e ".template-state" ]]; then
  echo "Die Projektvorlage wurde noch nicht initialisiert." >&2
  echo "Arbeite die Initialisierungscheckliste in README.md ab." >&2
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

readme_ready || { echo "Vorlagen-Badges ersetzen." >&2; exit 2; }
evidence_ready || { echo "Gegenprobe in docs/PRUEFNACHWEIS.md dokumentieren." >&2; exit 2; }
./scripts/project-check.sh
