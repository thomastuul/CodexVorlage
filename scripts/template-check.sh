#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

source scripts/validation.sh
./scripts/check.sh --minimal

if [[ -e .local-only ]]; then
  echo "Lokale Vorbereitung statt Vorlage. Workflow und Betriebsart prüfen." >&2
  exit 2
fi
requirements --template
ruby scripts/docs-check.rb

for script in scripts/check.sh scripts/template-check.sh scripts/doctor.sh docs/examples/minimal/*.sh; do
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

for document in docs/ARCHITECTURE.md docs/PROJECT_PLAN.md; do
  has_content "$document" || { echo "$document ist leer." >&2; exit 1; }
done
workflow_ready --template
./docs/examples/minimal/test.sh
for suite in tests/{ci-check,doctor,documentation,end-to-end,initialization,secrets,project-check,template-check}.sh; do
  bash "$suite"
done

echo "Vorlagenprüfung erfolgreich."
