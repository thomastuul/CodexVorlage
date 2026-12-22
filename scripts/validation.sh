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
  local inert='^[[:space:]]*(#.*|(set([[:space:]][^;&|]*)?|true|:|exit([[:space:]]+0)?)[[:space:]]*(#.*)?)?[[:space:]]*$'
  [[ -x "$script" ]] && has_content "$script" && bash -n "$script" &&
    grep -Ev "$inert" "$script" | grep '[^[:space:]]' >/dev/null &&
    ! grep -Fq 'Keine projektspezifische Prüfung konfiguriert.' "$script"
}

workflow_ready() {
  if [[ -f .local-only && $1 == --project ]]; then
    local workflow
    for workflow in .github/workflows/{*,.*}.{yml,yaml}; do
      [[ ! -f "$workflow" ]] || { echo "Aktiver Workflow: $workflow" >&2; return 1; }
    done
    return 0
  fi
  command -v ruby >/dev/null || { echo "Ruby mit YAML fehlt." >&2; return 1; }
  ruby scripts/ci-check.rb "$@"
}

structure_ready() {
  local path
  for path in AGENTS.md README.md; do
    [[ -s "$path" && -f "$path" && -r "$path" ]] || { echo "$path fehlt oder ist leer." >&2; return 1; }
  done
  for path in docs prompts scripts; do
    [[ -d "$path" ]] || { echo "$path fehlt." >&2; return 1; }
  done
}

readme_ready() {
  ! grep -Eq 'type-project%20template|!\[[^]]*\]\([^)]*thomastuul/CodexVorlage' README.md
}

evidence_ready() {
  local file=docs/PRUEFNACHWEIS.md
  document_ready "$file" &&
    grep -Eq '^Positiv: +[^ ].* Code 0$' "$file" &&
    grep -Eq '^Negativ: +[^ ].* Code [1-9][0-9]*$' "$file"
}

requirements() {
  local tool missing=0
  local tools=(bash grep dirname)
  if [[ ! -f .local-only || ${1:-} == --template ]]; then
    tools+=(ruby)
  fi
  if [[ ${1:-} == --template || ( -e .template-state && ! -f .local-only ) ]]; then
    tools+=(git ln sed sha256sum mktemp mkdir cp mv chmod touch rm)
  fi
  for tool in "${tools[@]}"; do
    if command -v "$tool" >/dev/null; then
      echo "[OK] $tool"
    else
      echo "[FEHLT] $tool"
      missing=1
    fi
  done
  if [[ " ${tools[*]} " == *" ruby "* ]]; then
    ruby -ryaml -e 'YAML.safe_load("ok")' 2>/dev/null || { echo "[FEHLT] Ruby YAML"; missing=1; }
  fi
  for tool in shellcheck gitleaks; do
    if command -v "$tool" >/dev/null; then echo "[OK] $tool"; else echo "[Optional fehlt] $tool"; fi
  done
  return "$missing"
}
