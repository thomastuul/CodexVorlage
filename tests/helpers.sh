#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
root=$PWD
project="$(mktemp -d)"
trap 'rm -rf -- "$project"' EXIT
mkdir "$project/scripts"
cp scripts/check.sh scripts/doctor.sh scripts/ci-check.rb scripts/validation.sh "$project/scripts/"
cd "$project"
cp "$root/scripts/template-check.sh" scripts/
mkdir -p docs prompts .github/workflows
echo Regeln > AGENTS.md
echo Projekt > README.md
echo Architektur > docs/ARCHITECTURE.md
echo Plan > docs/PROJECT_PLAN.md
printf "Positiv: Beispiel Code 0\nNegativ: Fehler erkannt Code 1\n" > docs/PRUEFNACHWEIS.md
printf '%s\n' '#!/usr/bin/env bash' 'echo Projektcheck' > scripts/project-check.sh
chmod +x scripts/project-check.sh

expect() {
  local expected=$1 actual=0
  shift
  "$@" >/dev/null 2>&1 || actual=$?
  if [[ $actual != "$expected" ]]; then
    echo "$*: erwartet $expected, erhalten $actual" >&2
    exit 1
  fi
}
