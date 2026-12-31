#!/usr/bin/env bash
# Count complete lines in readable regular files. No expansion of input as code.
set -u
if (( $# == 0 )); then
  printf 'Usage: bash file-report.sh FILE...\n' >&2
  exit 2
fi
result=0
for path in "$@"; do
  if [[ -f "$path" && -r "$path" ]] && lines=$(wc -l < "$path"); then
    printf '%d\t%s\n' "$lines" "$path"
  else
    printf 'unreadable: %s\n' "$path" >&2
    result=1
  fi
done
exit "$result"
