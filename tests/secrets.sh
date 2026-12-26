#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
git init -q -b fixture
if [[ -e "$root/.git" ]] && [[ $(git -C "$root" config --local --bool checks.gitleaksDocker 2>/dev/null) == true ]]; then
  git config --local checks.gitleaksDocker true
elif ! command -v gitleaks >/dev/null; then
  if [[ ${REQUIRE_GITLEAKS:-0} == 1 ]]; then echo "Gitleaks fehlt." >&2; exit 1; fi
  echo "Optionaler Gitleaks-Test entfällt."
  exit 0
fi
git config core.hooksPath /dev/null
git config user.name Test
git config user.email test@example.invalid
git config commit.gpgsign false
cat > .gitleaks.toml <<'CONFIG'
[[rules]]
id = "fixture"
description = "synthetic marker"
regex = 'SYNTHETIC_[0-9]{10}'
CONFIG
git add .gitleaks.toml
git commit -qm Start
expect 0 ./scripts/check.sh --secrets
marker="SYNTHETIC_1234567890"
echo "$marker" > sample.txt
verify_hit() {
  local status=0 output
  output=$(./scripts/check.sh --secrets 2>&1) || status=$?
  [[ $status == 1 && $output != *"$marker"* && $output == *"[Treffer] $1"* &&
    $output == *"[OK] $2"* ]] || { echo "Scanner-Abnahme fehlgeschlagen: $1" >&2; exit 1; }
}
verify_hit Arbeitsverzeichnis Historie
git switch -qc secondary
git add sample.txt
git commit -qm Beispiel
echo clean > sample.txt
git commit -qam Bereinigt
verify_hit Historie Arbeitsverzeichnis
git switch -q fixture
verify_hit Historie Arbeitsverzeichnis
echo 'invalid = [' > .gitleaks.toml
expect 2 ./scripts/check.sh --secrets
