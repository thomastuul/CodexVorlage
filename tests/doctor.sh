#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
touch .local-only
before=$(sha256sum docs/* scripts/*)
expect 0 ./scripts/doctor.sh
expect 0 ./scripts/check.sh
[[ "$before" == "$(sha256sum docs/* scripts/*)" ]]
echo 'Quelle https://github.com/thomastuul/CodexVorlage' > README.md
expect 0 ./scripts/doctor.sh
expect 0 ./scripts/check.sh
mv README.md saved
expect 1 ./scripts/doctor.sh
output=$(./scripts/doctor.sh 2>&1 || true)
[[ "$output" == *"Projektstatus: Unvollständig"* ]]
printf '  \n' > README.md
expect 1 ./scripts/doctor.sh
expect 1 ./scripts/check.sh
expect 0 ./scripts/doctor.sh --help
expect 0 ./scripts/check.sh --help
expect 2 ./scripts/doctor.sh --unknown
