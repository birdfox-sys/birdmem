#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export BIRDMEM_HOME="$tmp"
B=./birdmem

"$B" add --project backups --tags fail the rsync died on a full disk
"$B" today | grep -q 'full disk'
"$B" today | grep -q '\[backups\]'
"$B" today | grep -q '#fail'
"$B" search 'full disk' | grep -q 'journal/'
"$B" project backups
test -f "$tmp/projects/backups.md"
"$B" project backups | grep -q 'already exists'
"$B" search backups | grep -q 'projects/backups.md'
"$B" index | grep -q 'indexed'
if "$B" project '../nope' >/dev/null 2>&1; then
  echo "path-like project name should fail" >&2
  exit 1
fi
# empty day on a fresh home
empty=$(BIRDMEM_HOME="$tmp/other" "$B" today)
printf '%s\n' "$empty" | grep -q 'nothing written today'

echo "ok"
