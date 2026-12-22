#!/usr/bin/env bash
# Gemeinsame, rein lesende Prüfungen.
has_content() {
  [[ -f "$1" && -r "$1" ]] && grep -Eq '^[[:space:]]*[^#[:space:]]' "$1"
}

document_ready() {
  local status=0
  has_content "$1" || return 1
  grep -F '[…]' "$1" >/dev/null || status=$?
  [[ $status == 1 ]]
}

project_ready() {
  local script=scripts/project-check.sh
  [[ -x "$script" ]] && has_content "$script" && bash -n "$script" &&
    ! grep -Fq 'Keine projektspezifische Prüfung konfiguriert.' "$script"
}

workflow_ready() {
  if [[ -f .local-only && $1 == --project ]]; then
    [[ ! -e .github/workflows/ci.yml ]] || { echo "Lokaler Modus und CI gleichzeitig eingerichtet." >&2; return 1; }
    return 0
  fi
  ruby scripts/ci-check.rb "$@"
}
