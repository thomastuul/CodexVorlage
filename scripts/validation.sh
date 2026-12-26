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

handoff_ready() {
  local file=docs/UEBERGABE.md line prompt="" in_prompt=0 status=0 next=0
  document_ready "$file" || return 1
  while IFS= read -r line || [[ -n "$line" ]]; do
    case "${line%$'\r'}" in
      '## Neuer Chat'|'## New chat') in_prompt=1 ;;
      '## '*) in_prompt=0 ;;
      *)
        if (( in_prompt )); then
          prompt+=" $line"
        elif [[ $line =~ ^-[[:space:]]+(Stand|Status):[[:space:]]+[^[:space:]] ]]; then
          status=1
        elif [[ $line =~ ^-[[:space:]]+(Nächster\ Schritt|Next\ step):[[:space:]]+[^[:space:]] ]]; then
          next=1
        fi ;;
    esac
  done < "$file"
  (( status && next )) && [[ $prompt == *AGENTS.md* &&
    $prompt == *docs/PROJECT_PLAN.md* && $prompt == *docs/UEBERGABE.md* ]]
}

# Einfache relative Markdown-Dateilinks in den übernommenen Anleitungen prüfen.
# Nur Bash, ohne Netzwerkzugriff.
project_links_ready() {
  local file line target fenced count failed=0
  local inline='\]\(([^()[:space:]]+)\)' fence='^[[:space:]]*(```|~~~)'
  for file in ./*.md docs/*.md docs/decisions/*.md prompts/*.md skills/README.md skills/*/SKILL.md; do
    [[ -f $file && ! -L $file ]] || continue
    count=0
    fenced=""
    while IFS= read -r line || [[ -n "$line" ]]; do
      ((++count))
      if [[ $line =~ $fence ]]; then
        if [[ -z $fenced ]]; then fenced=${BASH_REMATCH[1]}
        elif [[ $fenced == "${BASH_REMATCH[1]}" ]]; then fenced=""; fi
        continue
      fi
      [[ -z $fenced ]] || continue
      while [[ $line =~ $inline ]]; do
        target=${BASH_REMATCH[1]}
        line=${line#*"${BASH_REMATCH[0]}"}
        target=${target%%[?#]*}
        case "$target" in ""|/*|*:*) continue ;; esac
        if [[ ! -e ${file%/*}/$target ]]; then
          echo "$file:$count – Lokales Linkziel fehlt." >&2
          failed=1
        fi
      done
    done < "$file" || return 1
  done
  return "$failed"
}

project_ready() {
  local script=scripts/project-check.sh
  local inert='^[[:space:]]*(#.*|(set([[:space:]][^;&|]*)?|(echo|printf)([[:space:]][^;&|]*)?|true|:|exit([[:space:]]+0)?)[[:space:]]*(#.*)?)?[[:space:]]*$'
  [[ -x "$script" ]] && has_content "$script" && bash -n "$script" &&
    ! grep -Eq '^[[:space:]]*set[[:space:]]+([+][a-zA-Z]*e|[+]o[[:space:]]+(errexit|pipefail))([[:space:];]|$)' "$script" &&
    grep -Ev "$inert" "$script" | grep '[^[:space:]]' >/dev/null &&
    ! grep -Fq 'Keine projektspezifische Prüfung konfiguriert.' "$script"
}

workflow_ready() {
  if [[ -f .local-only && $1 == --project ]]; then
    [[ $(project_state 0) != invalid ]] || { echo ".local-only und Workflow widersprechen sich." >&2; return 1; }
    return 0
  fi
  command -v ruby >/dev/null || { echo "Ruby mit YAML fehlt." >&2; return 1; }
  ruby scripts/ci-check.rb "$@"
}

structure_ready() {
  local path
  if [[ -L .git ]]; then
    echo ".git ist ein symbolischer Link. Prüfe den Projektordner." >&2
    return 1
  fi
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
  ! grep -Eq 'type-project%20template|!\[[^]]*\]\([^)]*thomastuul/(KI-Projektvorlage|CodexVorlage)' README.md
}

evidence_ready() {
  local file=docs/PRUEFNACHWEIS.md line sum number=0 positive=0 negative=0 fingerprint=0
  [[ -f "$file" && -r "$file" && -f scripts/project-check.sh ]] || return 1
  sum=$(cksum < scripts/project-check.sh) || return 1
  while IFS= read -r line || [[ -n "$line" ]]; do
    ((++number))
    line="${line#"${line%%[![:space:]]*}"}"
    line="${line%"${line##*[![:space:]]}"}"
    case "$line" in
      *'[…]'*) ;;
      Positiv:*)
        if (( ++positive == 1 )) && [[ $line =~ ^Positiv:\ +[^[:space:]].*\ Code\ 0$ ]]; then continue; fi ;;
      Negativ:*)
        if (( ++negative == 1 )) && [[ $line =~ ^Negativ:\ +[^[:space:]].*\ Code\ ([1-9][0-9]{0,2})$ ]] &&
          (( BASH_REMATCH[1] <= 255 )); then continue; fi ;;
      Prüfsumme:*)
        if (( ++fingerprint == 1 )) && [[ "$line" == "Prüfsumme: $sum" ]]; then continue; fi ;;
      *) continue ;;
    esac
    echo "$file:$number – Eintrag ungültig, doppelt oder veraltet." >&2
    return 1
  done < "$file"
  (( positive == 1 && negative == 1 && fingerprint == 1 ))
}

project_state() {
  local workflow
  if [[ -e .basisprojekt && ( ! -f .basisprojekt || -e .local-only ||
       -e scripts/project-check.sh || -e docs/PRUEFNACHWEIS.md ) ]]; then
    echo invalid
    return
  fi
  if [[ -e .local-only || -e .basisprojekt ]]; then
    for workflow in .github/workflows/{*,.*}.{yml,yaml}; do
      if [[ -f "$workflow" ]]; then echo invalid; return; fi
    done
  fi
  if [[ -e .template-state ]]; then
    if [[ -e .local-only || -e .basisprojekt || -f scripts/project-check.sh || -f docs/PRUEFNACHWEIS.md ]] ||
       document_ready docs/ARCHITECTURE.md || document_ready docs/PROJECT_PLAN.md || readme_ready; then
      echo preparing
    else
      echo template
    fi
  elif (( $1 )); then
    echo incomplete
  else
    echo initialized
  fi
}

docker_scanner_enabled() {
  [[ -e .git && ! -L .git ]] && [[ $(git config --local --bool checks.gitleaksDocker 2>/dev/null) == true ]]
}

requirements() {
  local tool missing=0
  local tools=(bash grep dirname cat)
  if [[ ${1:-} == --template || ( -e .template-state && ! -f .local-only && ! -f .basisprojekt ) ]]; then
    echo "Vollständige Vorlagenprüfung (für ein Basisprojekt entbehrlich):"
    tools+=(cksum ruby git python3 ln sed sha256sum mktemp mkdir cp mv chmod touch rm cmp readlink)
  elif [[ ! -f .basisprojekt ]]; then
    tools+=(cksum)
    if [[ ! -f .local-only ]]; then tools+=(ruby git); fi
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
    if [[ $tool == gitleaks ]] && docker_scanner_enabled; then
      echo "[Konfiguriert] Gitleaks über Docker"
    elif command -v "$tool" >/dev/null; then echo "[OK] $tool"; else echo "[Optional fehlt] $tool"; fi
  done
  return "$missing"
}
