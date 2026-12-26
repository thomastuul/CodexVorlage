#!/usr/bin/env bash
# Vorschau, sofern --apply nicht ausdrücklich vorangestellt wird.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
apply=false
if [[ ${1:-} == --apply ]]; then
  apply=true
  shift
fi
if (( !$# )); then
  echo "Aufruf: $0 [--apply] codex|claude|gemini|copilot|cursor|opencode|local ..." >&2
  exit 2
fi
[[ -s AGENTS.md && -s skills/README.md ]] || exit 1
declare -a paths=() contents=()
for assistant in "$@"; do
  case "$assistant" in
    cursor|opencode|local)
      echo "$assistant: AGENTS.md und skills/README.md verwenden."
      continue ;;
    claude|gemini)
      path=CLAUDE.md
      if [[ $assistant == gemini ]]; then path=GEMINI.md; fi
      content='@AGENTS.md' ;;
    copilot)
      path=.github/copilot-instructions.md
      content='Lies vor der Arbeit AGENTS.md im Projektstamm und folge den dortigen Regeln.' ;;
    codex)
      [[ -s .codex/config.toml && -d skills ]] || exit 1
      path=.agents/skills
      content=../skills ;;
    *) echo "Unbekannter Assistent: $assistant" >&2; exit 2 ;;
  esac
  if [[ $path == */* && -L ${path%/*} ]]; then
    echo "Verlinktes Zielverzeichnis: $path" >&2
    exit 1
  fi
  if [[ $path == .agents/skills && -L $path && $(readlink "$path") == "$content" ]]; then
    echo "Bereits eingerichtet: $path"
    continue
  fi
  if [[ -L $path || -e $path ]]; then
    if [[ $path != .agents/skills && -f $path && ! -L $path ]] &&
      printf '%s\n' "$content" | cmp -s - "$path"; then
      echo "Bereits eingerichtet: $path"
      continue
    fi
    echo "Konflikt: $path bleibt unverändert." >&2
    exit 1
  fi
  for existing in "${paths[@]}"; do
    [[ $path != "$existing" ]] || continue 2
  done
  paths+=("$path")
  contents+=("$content")
done
set -C
for i in "${!paths[@]}"; do
  path=${paths[i]}
  echo "Anlegen: $path"
  if $apply; then
    if [[ $path == */* ]]; then mkdir -p "${path%/*}"; fi
    if [[ $path == .agents/skills ]]; then
      ln -s "${contents[i]}" "$path"
    else
      printf '%s\n' "${contents[i]}" > "$path"
    fi
  fi
done
