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
touch AGENTS.md README.md
echo Architektur > docs/ARCHITECTURE.md
echo Plan > docs/PROJECT_PLAN.md
printf '%s\n' '#!/usr/bin/env bash' 'echo Projektcheck' > scripts/project-check.sh
chmod +x scripts/project-check.sh

check_workflow() {
  local expected_check="$1" expected_doctor="$2" check=0 doctor=0 output
  {
    printf '%s\n' 'on: [push, pull_request]' 'jobs:' '  verify:' '    runs-on: ubuntu-latest'
    sed 's/^/    /'
  } > .github/workflows/ci.yml
  output="$(./scripts/check.sh 2>&1)" || check=$?
  ./scripts/doctor.sh >/dev/null 2>&1 || doctor=$?
  if [[ "$check" != "$expected_check" || "$doctor" != "$expected_doctor" ||
        ( "$check" == 0 && "$output" != Projektcheck ) ]]; then
    cat .github/workflows/ci.yml >&2
    echo "check.sh: $check (erwartet $expected_check), doctor.sh: $doctor (erwartet $expected_doctor)" >&2
    echo "$output" >&2
    exit 1
  fi
}

check_workflow 0 0 <<'YAML'
steps:
  # ./scripts/check.sh --minimal
  - run: ./scripts/check.sh --structure-only
  - name: Verify
    run: ./scripts/check.sh
YAML

check_workflow 0 0 <<'YAML'
steps:
  - run: ./scripts/check.sh --minimal
  - run: "./scripts/check.sh" # Vollcheck
YAML

check_workflow 0 0 <<'YAML'
steps:
  - run: |
      ./scripts/check.sh --structure-only
      ./scripts/check.sh # Projektprüfung
YAML

check_workflow 2 1 <<'YAML'
steps:
  # - run: ./scripts/check.sh
  - name: ./scripts/check.sh
    run: echo ./scripts/check.sh
  - run: ./scripts/check.sh --template
  - run: ./scripts/check.sh --minimal
  - run: ./scripts/check.sh --structure-only
YAML

check_workflow 2 1 <<'YAML'
steps:
  # - run: ./scripts/check.sh
  - run: echo OK
YAML

check_workflow 2 1 <<'YAML'
steps:
  - run: >-
      ./scripts/check.sh
      --minimal
YAML

check_workflow 2 1 <<'YAML'
steps:
  - if: false
    run: ./scripts/check.sh
YAML

check_workflow 2 1 <<'YAML'
steps:
  - run: |
      cat <<EOF_TEXT
      ./scripts/check.sh
      EOF_TEXT
YAML

expect() {
  local expected=$1 actual=0
  shift
  "$@" >/dev/null 2>&1 || actual=$?
  if [[ $actual != "$expected" ]]; then
    echo "$*: erwartet $expected, erhalten $actual" >&2
    exit 1
  fi
}

mv .github/workflows/ci.yml workflow.saved
expect 2 ./scripts/check.sh
touch .local-only
expect 0 ./scripts/check.sh
before=$(sha256sum docs/* scripts/*)
expect 0 ./scripts/doctor.sh
[[ "$before" == "$(sha256sum docs/* scripts/*)" ]]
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
for content in '' '# Kommentar' 'if then'; do
  printf '%s' "$content" > "$script"
  chmod +x "$script"
  expect 2 ./scripts/check.sh
  expect 1 ./scripts/doctor.sh
done
printf '%s\n' '#!/usr/bin/env bash' 'exit 42' > "$script"
expect 42 ./scripts/check.sh
chmod -x "$script"
expect 2 ./scripts/check.sh
touch .template-state
mkdir examples
echo 'if then' > examples/error.sh
expect 2 ./scripts/check.sh --minimal
expect 2 ./scripts/check.sh --template
git init -q
printf 'Fehler  \n' > README.md
git add README.md
expect 2 ./scripts/check.sh --structure-only

# Auch den echten Vorlagenworkflow mit einer Gegenprobe absichern.
cd "$root"
ruby scripts/ci-check.rb --template
sed 's|run: ./scripts/check.sh --template|run: echo OK|' .github/workflows/ci.yml > "$project/.github/workflows/ci.yml"
cd "$project"
expect 1 ruby scripts/ci-check.rb --template
