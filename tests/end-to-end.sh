#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
for mode in local github; do
  mkdir "$project/Projekt für $mode"
  cd "$project/Projekt für $mode"
  while IFS= read -r file; do
    mkdir -p "$(dirname "$file")"
    cp -P "$root/$file" "$file"
  done < "$root/scripts/template-files.txt"
  [[ -L .agents/skills && .agents/skills -ef skills ]]
  expect 1 ./scripts/doctor.sh
  expect 1 ./scripts/doctor.sh --verbose
  overview=$(./scripts/doctor.sh || true)
  details=$(./scripts/doctor.sh --verbose || true)
  [[ $overview == *"EINSTEIGER.md"* && $overview == *"Projektstatus: Vorlage"* ]]
  [[ $details == *"docs/PRUEFNACHWEIS.md"* && $details != *"Willkommen"* ]]
  [[ $(grep -c '^\[ \]' <<< "$overview") == 7 ]]
  [[ $(grep -c '^\[OFFEN\]' <<< "$details") == 7 ]]
  # Beide Projektkopien behalten die Vorlagenhinweise getrennt.
  mkdir LICENSES
  mv LICENSE LICENSES/KI-Projektvorlage-Apache-2.0.txt
  mv AUTOR.md docs/HERKUNFT.md
  if [[ $mode == local ]]; then
    mv .github/workflows/ci.yml docs/ci.yml.example
    touch .local-only
  else
    echo "Eigene Lizenz für den Test" > LICENSE
    echo "Herausgeber Beispielteam" > AUTOR.md
    sed -i 's/check.sh --template/check.sh/' .github/workflows/ci.yml
  fi
  echo Gruß > README.md
  echo "Bestehende Architektur" > docs/ARCHITECTURE.md
  # Unterbrechung vor dem Projektplan und Wiederaufnahme aus einem anderen Verzeichnis.
  before=$(sha256sum README.md docs/ARCHITECTURE.md)
  (
    cd docs
    expect 1 ../scripts/doctor.sh
    expect 2 ../scripts/check.sh
    expect 0 ../scripts/check.sh --minimal
  )
  [[ "$before" == "$(sha256sum README.md docs/ARCHITECTURE.md)" ]]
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
  chmod a-w . docs README.md docs/ARCHITECTURE.md
  expect 0 ./scripts/doctor.sh
  [[ "$before" == "$(sha256sum README.md docs/ARCHITECTURE.md)" ]]
  chmod u+w . docs README.md docs/ARCHITECTURE.md
  expect 0 ./scripts/check.sh
  cmp "$root/LICENSE" LICENSES/KI-Projektvorlage-Apache-2.0.txt
  cmp "$root/AUTOR.md" docs/HERKUNFT.md
  if [[ $mode == local ]]; then
    [[ ! -e LICENSE && ! -e AUTOR.md ]]
  else
    [[ $(<LICENSE) == "Eigene Lizenz für den Test" && $(<AUTOR.md) == "Herausgeber Beispielteam" ]]
  fi
  sed -i 's/Hallo/Huhu/' "$example"
  expect 1 ./scripts/check.sh
done
