#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

./scripts/check.sh --structure-only

template_paths=(
  .codex/config.toml
  .codex/skills/code-review/SKILL.md
  .codex/skills/debugging/SKILL.md
  .codex/skills/testplanung/SKILL.md
  .github/ISSUE_TEMPLATE/issue.md
  .github/pull_request_template.md
  .github/workflows/ci.yml
  .template-state
  docs/decisions/README.md
  examples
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

for script in scripts/check.sh scripts/template-check.sh; do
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

if ! grep -Eq 'actions/checkout@[0-9a-f]{40}' .github/workflows/ci.yml; then
  echo "actions/checkout muss in der CI auf einen vollständigen Commit-SHA gepinnt sein." >&2
  exit 1
fi

echo "Vorlagenprüfung erfolgreich."
