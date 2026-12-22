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
