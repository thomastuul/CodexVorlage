#!/usr/bin/env bash
set -euo pipefail

# Nur die Vorlage benötigt die Scanner-Abnahme.
[[ -f .template-state ]] || exit 0
version=8.30.1
digest=551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb
archive="gitleaks_${version}_linux_x64.tar.gz"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
if [[ $# == 1 ]]; then
  cp "$1" "$work/$archive"
else
  curl -fsSL --retry 3 "https://github.com/gitleaks/gitleaks/releases/download/v$version/$archive" -o "$work/$archive"
fi
(
  cd "$work"
  echo "$digest  $archive" | sha256sum -c -
  tar xzf "$archive" gitleaks
  [[ $(./gitleaks version) == "$version" ]]
)
PATH="$work:$PATH" REQUIRE_GITLEAKS=1 bash tests/secrets.sh
