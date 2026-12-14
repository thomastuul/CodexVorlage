#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

./scripts/check.sh --structure-only

template_paths=(
  .codex/config.toml
  .codex/skills/aenderungspruefung/SKILL.md
  .codex/skills/fehleranalyse/SKILL.md
  .codex/skills/testplanung/SKILL.md
  .github/ISSUE_TEMPLATE/issue.md
  .github/pull_request_template.md
  .github/workflows/ci.yml
  .template-state
  AUTOR.md
  docs/decisions/README.md
  docs/examples/PROJECT_PLAN.example.md
  ERWEITERUNGEN.md
  examples
  prompts/fehleranalyse.md
  prompts/funktionsauftrag.md
  prompts/gefuehrte-initialisierung.md
  prompts/initialisierung.md
  prompts/pruefung.md
  prompts/strukturpflege.md
  SCHNELLSTART.md
  scripts/ci-check.awk
  scripts/doctor.sh
  scripts/project-check.sh.example
  src
  tests
)

for path in "${template_paths[@]}"; do
  if [[ ! -e "$path" ]]; then
    echo "Fehlender Vorlagenbestandteil: $path" >&2
    exit 1
  fi
done

for script in scripts/check.sh scripts/template-check.sh scripts/doctor.sh; do
  if [[ ! -x "$script" ]]; then
    echo "$script ist nicht ausführbar." >&2
    exit 1
  fi
  bash -n "$script"
done

bash -n scripts/project-check.sh.example

if [[ -e docs/templates/ISSUE.md || -e docs/templates/PULL_REQUEST.md ]]; then
  echo "GitHub-Vorlagen liegen noch im nicht automatisch erkannten docs/templates-Verzeichnis." >&2
  exit 1
fi

if [[ -e .codex/skills/code-review || -e .codex/skills/debugging ]]; then
  echo "Codex-Arbeitsabläufe verwenden noch englische Verzeichnisnamen." >&2
  exit 1
fi

if [[ -e prompts/feature.md || -e prompts/debugging.md \
  || -e prompts/refactoring.md || -e prompts/review.md ]]; then
  echo "Auftragsschablonen verwenden noch englische Dateinamen." >&2
  exit 1
fi

if ! grep -Eq 'actions/checkout@[0-9a-f]{40}' .github/workflows/ci.yml; then
  echo "actions/checkout muss in der CI auf einen vollständigen Commit-SHA gepinnt sein." >&2
  exit 1
fi

bash tests/ci-check.sh

echo "Vorlagenprüfung erfolgreich."
