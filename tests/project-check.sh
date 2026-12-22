#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
touch .local-only
mv docs/ARCHITECTURE.md architecture.saved
expect 2 ./scripts/check.sh
expect 1 ./scripts/doctor.sh
mv architecture.saved docs/ARCHITECTURE.md
for content in '' '[…]'; do
  echo "$content" > docs/PROJECT_PLAN.md
  expect 2 ./scripts/check.sh
  expect 1 ./scripts/doctor.sh
done
echo Plan > docs/PROJECT_PLAN.md
script=scripts/project-check.sh
mv "$script" saved
expect 2 ./scripts/check.sh
for content in '' '# Kommentar' 'if then' 'set -euo pipefail' 'exit 0' 'true # Platzhalter' 'exit'; do
  printf '%s' "$content" > "$script"
  chmod +x "$script"
  expect 2 ./scripts/check.sh
  expect 1 ./scripts/doctor.sh
done
printf '%s\n' '#!/usr/bin/env bash' 'exit 42' > "$script"
expect 42 ./scripts/check.sh
chmod -x "$script"
expect 2 ./scripts/check.sh
