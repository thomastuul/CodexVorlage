#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
project="$(mktemp -d)"
trap 'rm -rf -- "$project"' EXIT
mkdir "$project/scripts"
cp scripts/check.sh scripts/doctor.sh scripts/ci-check.awk "$project/scripts/"
cd "$project"
mkdir -p docs prompts .github/workflows
touch AGENTS.md README.md docs/ARCHITECTURE.md docs/PROJECT_PLAN.md
printf '%s\n' '#!/usr/bin/env bash' 'echo Projektcheck' > scripts/project-check.sh
chmod +x scripts/project-check.sh

check_workflow() {
  local expected_check="$1" expected_doctor="$2" check=0 doctor=0 output
  cat > .github/workflows/ci.yml
  output="$(./scripts/check.sh 2>&1)" || check=$?
  ./scripts/doctor.sh >/dev/null || doctor=$?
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
