#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
touch .template-state
touch .local-only
expect 2 ./scripts/check.sh --template
mv .local-only local.saved
mkdir examples
echo 'if then' > examples/error.sh
expect 2 ./scripts/check.sh --minimal
expect 2 ./scripts/check.sh --template
git init -q
printf 'Fehler  \n' > README.md
git add README.md
expect 2 ./scripts/check.sh --structure-only

# Auch wenn alle übrigen Werkzeuge vorhanden sind, muss fehlendes Python
# vor dem ersten Aufruf eines Python-Skripts auffallen.
mkdir tools
for tool in bash grep dirname cksum cat ruby git ln sed sha256sum mktemp mkdir cp mv chmod touch rm cmp readlink; do
  ln -s "$(command -v "$tool")" "tools/$tool"
done
diagnosis=$(PATH="$PWD/tools" ./scripts/doctor.sh --requirements || true)
[[ $diagnosis == *"[FEHLT] python3"* ]]
PATH="$PWD/tools" expect 1 ./scripts/doctor.sh --requirements
