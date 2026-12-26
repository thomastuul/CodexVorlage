#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
cp "$root/scripts/assistants.sh" scripts/
cp -R "$root/.codex" "$root/skills" .
all=(codex claude gemini copilot cursor opencode local)
./scripts/assistants.sh "${all[@]}"
[[ ! -e CLAUDE.md && ! -e GEMINI.md && ! -e .agents && ! -e .github/copilot-instructions.md ]]
expect 2 ./scripts/assistants.sh --apply claude unknown
echo privat > GEMINI.md
expect 1 ./scripts/assistants.sh --apply claude gemini
[[ ! -e CLAUDE.md && $(cat GEMINI.md) == privat ]]
mv GEMINI.md original.md
./scripts/assistants.sh --apply cursor opencode local
[[ ! -e CLAUDE.md && ! -e GEMINI.md && ! -e .agents ]]
./scripts/assistants.sh --apply "${all[@]}" claude
preview=$(./scripts/assistants.sh codex claude gemini copilot)
for file in .agents/skills CLAUDE.md GEMINI.md .github/copilot-instructions.md; do
  [[ $preview == *"Bereits eingerichtet: $file"* ]]
done
[[ $preview != *"Anlegen:"* ]]
./scripts/assistants.sh --apply "${all[@]}"
[[ $(cat CLAUDE.md) == @AGENTS.md && $(cat GEMINI.md) == @AGENTS.md ]]
grep -Fq AGENTS.md .github/copilot-instructions.md
for skill in skills/*/SKILL.md; do
  [[ $skill -ef .agents/$skill ]]
  grep -Fq "(${skill#*/})" skills/README.md
done
