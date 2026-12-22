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
sed 's/git diff --check/echo/' "$root/.github/workflows/ci.yml" > .github/workflows/ci.yml
expect 1 ruby scripts/ci-check.rb --template
sed -i 's/check.sh --template/check.sh/' .github/workflows/ci.yml
expect 1 ruby scripts/ci-check.rb --project
