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
  local inert='^[[:space:]]*(#.*|(set([[:space:]][^;&|]*)?|echo([[:space:]][^;&|]*)?|true|:|exit([[:space:]]+0)?)[[:space:]]*(#.*)?)?[[:space:]]*$'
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
    if [[ ! -f "$path" || ! -r "$path" ]] || ! grep -q "[^[:space:]]" "$path"; then
      echo "$path fehlt oder ist leer." >&2
      return 1
    fi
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
  local line positive=0 negative=0 fingerprint=0 sum
  document_ready "$file" && [[ -f scripts/project-check.sh ]] || return 1
  sum=$(cksum < scripts/project-check.sh) || return 1
  while IFS= read -r line || [[ -n "$line" ]]; do
    case "$line" in
      Positiv:*) [[ $line =~ ^Positiv:\ +[^[:space:]].*\ Code\ 0$ ]] || return 1; ((++positive)) ;;
      Negativ:*) [[ $line =~ ^Negativ:\ +[^[:space:]].*\ Code\ [1-9][0-9]*$ ]] || return 1; ((++negative)) ;;
      Prüfsumme:*) [[ "$line" == "Prüfsumme: $sum" ]] || return 1; ((++fingerprint)) ;;
    esac
  done < "$file"
  (( positive == 1 && negative == 1 && fingerprint == 1 ))
}

requirements() {
  local tool missing=0
  local tools=(bash grep dirname cksum cat)
  if [[ ! -f .local-only || ${1:-} == --template ]]; then
    tools+=(ruby git)
  fi
  if [[ ${1:-} == --template || ( -e .template-state && ! -f .local-only ) ]]; then
    tools+=(ln sed sha256sum mktemp mkdir cp mv chmod touch rm)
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
