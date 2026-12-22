#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
for mode in local github; do
  mkdir "$project/$mode"
  cd "$project/$mode"
  while IFS= read -r file; do
    mkdir -p "$(dirname "$file")"
    cp "$root/$file" "$file"
  done < "$root/scripts/template-files.txt"
  expect 1 ./scripts/doctor.sh
  if [[ $mode == local ]]; then
    mv .github/workflows/ci.yml docs/ci.yml.example
    touch .local-only
  else
    sed -i 's/check.sh --template/check.sh/' .github/workflows/ci.yml
  fi
  echo Gruß > README.md
  echo Bash > docs/ARCHITECTURE.md
  echo Begrüßung > docs/PROJECT_PLAN.md
  printf '%s\n' '#!/usr/bin/env bash' 'set -euo pipefail' './docs/examples/minimal/test.sh' > scripts/project-check.sh
  chmod +x scripts/project-check.sh
  example=docs/examples/minimal/gruss.sh
  cp "$example" original
  expect 0 ./scripts/project-check.sh
  sed -i 's/Hallo/Huhu/' "$example"
  expect 1 ./scripts/project-check.sh
  cp original "$example"
  printf '%s\n' 'Positiv: Gruß Code 0' 'Negativ: falscher Gruß Code 1' > docs/PRUEFNACHWEIS.md
  record_sum
  mv .template-state original-marker
  expect 0 ./scripts/doctor.sh
  expect 0 ./scripts/check.sh
  sed -i 's/Hallo/Huhu/' "$example"
  expect 1 ./scripts/check.sh
done
