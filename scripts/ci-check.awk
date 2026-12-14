function full_check(command) {
  sub(/[[:space:]]+#.*/, "", command)
  sub(/^[[:space:]]+/, "", command)
  sub(/[[:space:]]+$/, "", command)
  return command == "./scripts/check.sh" || command == "\"./scripts/check.sh\"" ||
         command == "'./scripts/check.sh'"
}

/^[[:space:]]*(#|$)/ { next }

# Bei run: | sind die Zeilen getrennt, bei run: > werden sie zusammengefügt.
in_run && match($0, /[^[:space:]]/) > run_column {
  if (literal) {
    if (full_check($0)) found = 1
  } else {
    command = command " " $0
  }
  next
}

{
  if (full_check(command)) found = 1
  command = ""
  in_run = match($0, /^[[:space:]]*(-[[:space:]]+)?run:[[:space:]]+/)
  if (!in_run) next
  run_column = index($0, "run:")
  command = substr($0, RLENGTH + 1)
  literal = command ~ /^\|/
  if (command ~ /^[|>]/) command = ""
}

END { exit !(found || full_check(command)) }
