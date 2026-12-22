#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
cd "$root"
ruby scripts/docs-check.rb
cd "$project"
cp "$root/scripts/docs-check.rb" scripts/
echo docs/INITIALISIERUNG.md > scripts/template-files.txt
expect 1 ruby scripts/docs-check.rb
echo .codex/skills/missing/SKILL.md > scripts/template-files.txt
expect 1 ruby scripts/docs-check.rb
echo README.md > scripts/template-files.txt
echo '[Link](missing.md)' > README.md
expect 1 ruby scripts/docs-check.rb
mkdir -p .codex/skills/demo
echo .codex/skills/demo/SKILL.md > scripts/template-files.txt
printf '%s\n' --- 'name: falscher-name' 'description: Beispiel' --- > .codex/skills/demo/SKILL.md
expect 1 ruby scripts/docs-check.rb
git init -q
git add AGENTS.md
echo AGENTS.md > scripts/template-files.txt
expect 0 ruby scripts/docs-check.rb
git add README.md
expect 1 ruby scripts/docs-check.rb
