#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"

# Eine vollständige Projektprüfung braucht einen verwertbaren Arbeitsstand.
touch .local-only
expect 0 ./scripts/check.sh
for problem in missing template no_step no_status no_prompt empty_step; do
  write_handoff
  case $problem in
    missing) mv docs/UEBERGABE.md handoff.saved ;;
    template) cp "$root/docs/UEBERGABE.md" docs/UEBERGABE.md ;;
    no_step) sed -i '/^- Nächster Schritt:/d' docs/UEBERGABE.md ;;
    no_status) sed -i '/^- Stand:/d' docs/UEBERGABE.md ;;
    no_prompt) sed -i '/^Lies /d' docs/UEBERGABE.md ;;
    empty_step) sed -i 's/^- Nächster Schritt:.*/- Nächster Schritt:   /' docs/UEBERGABE.md ;;
  esac
  expect 1 ./scripts/doctor.sh
  expect 2 ./scripts/check.sh
done
write_handoff
# Eine versehentliche Profiländerung darf keine Tests deaktivieren.
touch .basisprojekt
expect 2 ./scripts/check.sh
expect 1 ./scripts/doctor.sh
mv .local-only local.saved
expect 2 ./scripts/check.sh
mv scripts/project-check.sh check.saved
mv docs/PRUEFNACHWEIS.md proof.saved
mv docs/ARCHITECTURE.md architecture.saved
expect 0 ./scripts/check.sh
expect 0 ./scripts/doctor.sh
touch .github/workflows/other.yaml
expect 2 ./scripts/check.sh
expect 1 ./scripts/doctor.sh
mv .github/workflows/other.yaml workflow.saved
touch .template-state
expect 2 ./scripts/check.sh
expect 1 ./scripts/doctor.sh
mv .template-state marker.saved
sed -i 's/Stand:/Status:/;s/Nächster Schritt:/Next step:/;s/## Neuer Chat/## New chat/' docs/UEBERGABE.md
expect 0 ./scripts/check.sh
mkdir bin
for tool in bash dirname grep cat; do ln -s "$(command -v "$tool")" "bin/$tool"; done
PATH="$PWD/bin" expect 0 ./scripts/doctor.sh --requirements
PATH="$PWD/bin" expect 0 ./scripts/check.sh
# Verweise nach der Trennung der Lizenz und beim Wechsel ins lokale Profil.
echo '[Workflow](../.github/workflows/ci.yml)' > docs/RELEASE.md
expect 2 ./scripts/check.sh
expect 2 ./scripts/check.sh --structure-only
expect 1 ./scripts/doctor.sh
echo '[Beispiel](ci.yml.example)' > docs/RELEASE.md
mv workflow.saved docs/ci.yml.example
echo '[License](../LICENSE)' > docs/English.md
expect 2 ./scripts/check.sh
echo '[License](../LICENSES/Vorlage.txt#text)' > docs/English.md
mkdir LICENSES
touch LICENSES/Vorlage.txt
expect 0 ./scripts/check.sh
# Kein Git des Elternordners und keine implizite Docker-Einstellung übernehmen.
git init -q -b fixture
git config --local checks.gitleaksDocker true
mkdir copy
cp -R .basisprojekt README.md AGENTS.md docs scripts prompts LICENSES copy/
cd copy
echo 'Hinweis  ' >> ../README.md
git -C .. add README.md
expect 0 ./scripts/check.sh
expect 0 ./scripts/check.sh --structure-only
ln -s ../.git .git
expect 1 ./scripts/check.sh
expect 1 ./scripts/doctor.sh

# Eine begonnene Planung allein entscheidet nicht über spätere Technik.
cd "$project"
mv .basisprojekt basis.saved
touch .template-state
diagnosis=$(./scripts/doctor.sh || true)
[[ $diagnosis == *"Profil wählen"* && $diagnosis != *"ARCHITECTURE.md ausfüllen"* ]]
