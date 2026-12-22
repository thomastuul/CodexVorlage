#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
touch .local-only
before=$(sha256sum docs/* scripts/*)
expect 0 ./scripts/doctor.sh
expect 0 ./scripts/check.sh
[[ "$before" == "$(sha256sum docs/* scripts/*)" ]]
echo 'Quelle https://github.com/thomastuul/KI-Projektvorlage' > README.md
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
echo Projekt > README.md
cp docs/PRUEFNACHWEIS.md proof
for entry in '  Negativ: Neu Code 0' ' Positiv: Test Code 0'; do
  cp proof docs/PRUEFNACHWEIS.md
  echo "$entry" >> docs/PRUEFNACHWEIS.md
  output=$(./scripts/doctor.sh 2>&1 || true)
  [[ $output == *'PRUEFNACHWEIS.md:4'* ]]
done
sed 's/Code 1$/Code 256/' proof > docs/PRUEFNACHWEIS.md
expect 1 ./scripts/doctor.sh
sed 's/Code 1$/Code 255/' proof > docs/PRUEFNACHWEIS.md
expect 0 ./scripts/doctor.sh
