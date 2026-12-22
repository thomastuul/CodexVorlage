#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
check_workflow() {
  local expected_check="$1" expected_doctor="$2" check=0 doctor=0 output
  {
    sed '/^      - name: Verify/,$d' "$root/.github/workflows/ci.yml"
    sed '1d; s/^/    /'
  } > .github/workflows/ci.yml
  output="$(./scripts/check.sh 2>diagnose.log)" || check=$?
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

check_workflow 2 1 <<'YAML'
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


check_workflow 2 1 <<'YAML'
steps:
  - run: ./scripts/check.sh
    shell: echo {0}
YAML
#
sed 's/  push:/  push: {branches: [unused]}/' "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
expect 1 ruby scripts/ci-check.rb --template
for change in 's/run: /working-directory: other\n        run: /' 's/jobs:/defaults: {run: {shell: bash}}\njobs:/' 's/run: /continue-on-error: true\n        run: /'; do
  sed "$change" "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
  expect 1 ruby scripts/ci-check.rb --template
done

for option in 'ref: master' 'path: other' 'repository: other/project'; do
  sed "/fetch-depth: 0/a\          $option" "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
  expect 1 ruby scripts/ci-check.rb --template
done
sed 's/fetch-depth: 0/fetch-depth: 1/' "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
expect 1 ruby scripts/ci-check.rb --template
sed 's/ci-diff.sh/missing.sh/' "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
expect 1 ruby scripts/ci-check.rb --template
sed -i 's/check.sh --template/check.sh/' .github/workflows/ci.yml
expect 1 ruby scripts/ci-check.rb --project

for field in PR_BASE PUSH_BEFORE; do
  sed "/$field:/d" "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
  expect 1 ruby scripts/ci-check.rb --template
done
check_workflow 2 1 <<'YAML'
steps:
  - run: |
      ./scripts/check.sh --template
      ./scripts/check.sh
YAML

git init -q -b fixture
git config core.hooksPath /dev/null
git config user.name Fixture
git config user.email test@example.invalid
git config commit.gpgsign false
git add README.md
git commit -qm Basis
base=$(git rev-parse HEAD)
printf 'Fehler  \n' >> README.md
git commit -qam Fehler
diff_script="$root/scripts/ci-diff.sh"
GITHUB_EVENT_NAME=pull_request PR_BASE="$base" PUSH_BEFORE=$(git rev-parse HEAD) expect 2 bash "$diff_script"
GITHUB_EVENT_NAME=push PUSH_BEFORE="$base" expect 2 bash "$diff_script"
GITHUB_EVENT_NAME=push PUSH_BEFORE=$(printf '%040d' 0) expect 2 bash "$diff_script"
GITHUB_EVENT_NAME=push PUSH_BEFORE=$(git rev-parse HEAD) expect 0 bash "$diff_script"
sed 's/ci-scanner.sh/skip.sh/' "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
expect 1 ruby scripts/ci-check.rb --template
