#!/usr/bin/env bash
# shellcheck source=tests/helpers.sh
source "$(dirname "$0")/helpers.sh"
expect 2 ./scripts/check.sh
touch .local-only
expect 0 ./scripts/check.sh
touch .github/workflows/other.yaml
expect 2 ./scripts/check.sh
mv .github/workflows/other.yaml saved
mv docs/PRUEFNACHWEIS.md proof
expect 2 ./scripts/check.sh
expect 1 ./scripts/doctor.sh
echo "Positiv: Fall Code 0" > docs/PRUEFNACHWEIS.md
echo "Negativ: Fall Code 0" >> docs/PRUEFNACHWEIS.md
expect 2 ./scripts/check.sh
mv proof docs/PRUEFNACHWEIS.md
echo "Negativ: Neu Code 0" >> docs/PRUEFNACHWEIS.md
expect 2 ./scripts/check.sh
sed -i '$d' docs/PRUEFNACHWEIS.md
touch .template-state
expect 2 ./scripts/check.sh
mv .template-state marker
expect 0 ./scripts/check.sh
mkdir bin
for tool in bash dirname grep cksum cat; do ln -s "$(command -v "$tool")" "bin/$tool"; done
PATH="$PWD/bin" expect 0 ./scripts/check.sh
PATH="$PWD/bin" expect 2 ./scripts/check.sh --secrets
mv .local-only local.saved
PATH="$PWD/bin" expect 2 ./scripts/check.sh
PATH="$PWD/bin" expect 1 ./scripts/doctor.sh --requirements
mv local.saved .local-only
git init -q -b fixture
git config core.hooksPath /dev/null
git -c user.name=Test -c user.email=test@example.invalid -c commit.gpgsign=false commit --allow-empty -qm Start
printf "TESTDETAIL  \n" >> README.md
git add README.md
cat > bin/gitleaks <<'MOCK'
#!/usr/bin/env bash
[[ $2 == --help ]] && exit 0
echo "$*" >> calls
echo "TESTDETAIL" >&2
[[ $1 == dir ]] || exit 23
MOCK
chmod +x bin/gitleaks
status=0
output=$(PATH="$PWD/bin:$PATH" ./scripts/check.sh --secrets 2>&1) || status=$?
[[ $status == 1 && $output != *TESTDETAIL* ]]
[[ $(<calls) == $'git . --log-opts=--all --full-history -m --redact --exit-code 23\ndir . --redact --exit-code 23' ]]
