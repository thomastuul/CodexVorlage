#!/usr/bin/env bash
set -euo pipefail
[[ -n ${1:-} ]] || { echo "Name fehlt" >&2; exit 2; }
printf 'Hallo, %s!\n' "$1"
