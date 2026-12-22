#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
actual=$(./gruss.sh Ada)
[[ "$actual" == "${1-Hallo, Ada!}" ]] || { echo "Unerwartete Ausgabe: $actual" >&2; exit 1; }
status=0
./gruss.sh 2>/dev/null || status=$?
[[ $status == 2 ]]
echo "Beide Fälle erfolgreich."
