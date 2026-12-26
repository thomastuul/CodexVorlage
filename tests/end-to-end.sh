#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
for mode in basis local github; do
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
  [[ $overview == *"Basisprojekt"* && $overview != *"Automatische Tests für dein Programm"* ]]
  [[ $details == *"docs/UEBERGABE.md"* && $details != *"Willkommen"* ]]
  [[ $(grep -c '^\[ \]' <<< "$overview") == 5 ]]
  [[ $(grep -c '^\[OFFEN\]' <<< "$details") == 5 ]]

  mkdir LICENSES
  mv LICENSE LICENSES/KI-Projektvorlage-Apache-2.0.txt
  mv AUTOR.md docs/HERKUNFT.md
  printf '\n[Vorlagenlizenz](../LICENSES/KI-Projektvorlage-Apache-2.0.txt)\n' >> docs/HERKUNFT.md
  cat > README.md <<'PROJECT'
# Mein Projekt

[Herkunft](docs/HERKUNFT.md) und [Vorlagenlizenz](LICENSES/KI-Projektvorlage-Apache-2.0.txt)
PROJECT
  if [[ $mode == github ]]; then
    echo "Eigene Lizenz für den Test" > LICENSE
    echo "Herausgeber Beispielteam" > AUTOR.md
    sed -i 's/check.sh --template/check.sh/' .github/workflows/ci.yml
  else
    echo "Für die eigenen Inhalte wurde noch keine Lizenz festgelegt." >> README.md
    mv .github/workflows/ci.yml docs/ci.yml.example
    if [[ $mode == basis ]]; then touch .basisprojekt; else touch .local-only; fi
  fi
  if [[ $mode != basis ]]; then echo "Begrüßung im Terminal mit Bash" > docs/ARCHITECTURE.md; fi
  # Unterbrechung vor dem Projektplan und Wiederaufnahme aus einem anderen Verzeichnis.
  before=$(sha256sum README.md docs/ARCHITECTURE.md)
  (
    cd docs
    expect 1 ../scripts/doctor.sh
    expect 2 ../scripts/check.sh
    expect 0 ../scripts/check.sh --minimal
  )
  [[ "$before" == "$(sha256sum README.md docs/ARCHITECTURE.md)" ]]
  if [[ $mode == basis ]]; then
    echo "Erste Fassung für ein Reisebuch. Eine Testperson soll die Route nacherzählen können." > docs/PROJECT_PLAN.md
  else
    echo "Begrüßung von Ada und Rückgabecode 2 bei fehlendem Namen prüfen." > docs/PROJECT_PLAN.md
    printf '%s\n' '#!/usr/bin/env bash' 'set -euo pipefail' './docs/examples/minimal/test.sh' > scripts/project-check.sh
    chmod +x scripts/project-check.sh
    example=docs/examples/minimal/gruss.sh
    cp "$example" original
    expect 0 ./scripts/project-check.sh
    sed -i 's/Hallo/Huhu/' "$example"
    expect 1 ./scripts/project-check.sh
    cp original "$example"
    printf '%s\n' 'Positiv: ./scripts/project-check.sh Gruß Code 0' 'Negativ: ./scripts/project-check.sh falscher Gruß Code 1' > docs/PRUEFNACHWEIS.md
    record_sum
  fi
  # Eine leere Übergabe bleibt auch nach verfrühtem Abschluss sichtbar.
  mv .template-state original-marker
  expect 1 ./scripts/doctor.sh
  expect 2 ./scripts/check.sh
  mv original-marker .template-state
  write_handoff
  if [[ $mode == basis ]]; then
    sed -i 's/Begrüßung entworfen/Route für das Buch geplant/' docs/UEBERGABE.md
  fi
  status=$(./scripts/doctor.sh || true)
  [[ "$status" == *"Offene Aufgaben: 1."* && "$status" == *".template-state"* ]] || { echo "$status"; exit 1; }
  mv .template-state original-marker
  chmod a-w . docs README.md docs/ARCHITECTURE.md
  expect 0 ./scripts/doctor.sh
  [[ "$before" == "$(sha256sum README.md docs/ARCHITECTURE.md)" ]]
  chmod u+w . docs README.md docs/ARCHITECTURE.md
  expect 0 ./scripts/check.sh
  cmp "$root/LICENSE" LICENSES/KI-Projektvorlage-Apache-2.0.txt
  [[ $(<docs/HERKUNFT.md) == "$(<"$root/AUTOR.md")"* ]]
  grep -Fq 'Vorlagenlizenz' docs/HERKUNFT.md
  if [[ $mode != github ]]; then
    [[ ! -e LICENSE && ! -e AUTOR.md ]]
  else
    [[ $(<LICENSE) == "Eigene Lizenz für den Test" && $(<AUTOR.md) == "Herausgeber Beispielteam" ]]
  fi
  if [[ $mode == basis ]]; then
    [[ ! -e scripts/project-check.sh && ! -e docs/PRUEFNACHWEIS.md ]]
    cmp "$root/docs/ARCHITECTURE.md" docs/ARCHITECTURE.md
  else
    sed -i 's/Hallo/Huhu/' "$example"
    expect 1 ./scripts/check.sh
  fi
done
