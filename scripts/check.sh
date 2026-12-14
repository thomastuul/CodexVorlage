#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

required_paths=(
  AGENTS.md
  README.md
  docs
  prompts
  scripts
)

for path in "${required_paths[@]}"; do
  if [[ ! -e "$path" ]]; then
    echo "Fehlender Vorlagenbestandteil: $path" >&2
    exit 1
  fi
done

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git diff --check
fi

case "${1:-}" in
  --template)
    exec ./scripts/template-check.sh
    ;;
  --minimal|--structure-only)
    for script in scripts/check.sh scripts/template-check.sh scripts/doctor.sh; do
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
    echo "Verwendung: $0 [--minimal|--template|--structure-only]" >&2
    exit 2
    ;;
esac

if [[ -e ".template-state" ]]; then
  echo "Die Projektvorlage wurde noch nicht initialisiert." >&2
  echo "Arbeite die Initialisierungscheckliste in README.md ab." >&2
  exit 2
fi

for document in docs/ARCHITECTURE.md docs/PROJECT_PLAN.md; do
  if grep -Fq '[…]' "$document"; then
    echo "Nicht ersetzte Vorlagenplatzhalter in $document." >&2
    exit 2
  fi
done

if [[ ! -f .github/workflows/ci.yml ]] || ! awk -f scripts/ci-check.awk .github/workflows/ci.yml; then
  echo "Die CI muss ./scripts/check.sh ohne Modus aufrufen." >&2
  exit 2
fi

project_check="scripts/project-check.sh"
if [[ ! -f "$project_check" ]]; then
  echo "Keine projektspezifische Prüfung konfiguriert." >&2
  echo "Lege $project_check mit Build-, Test-, Lint- und Formatprüfungen an." >&2
  exit 2
fi

if [[ ! -x "$project_check" ]]; then
  echo "$project_check ist nicht ausführbar." >&2
  echo "Setze das Ausführungsrecht, zum Beispiel mit: chmod +x $project_check" >&2
  exit 2
fi

"./$project_check"
