#!/bin/sh
set -eu
sample=$(mktemp)
trap 'rm -f "$sample"' EXIT
printf '%s\n' 'DEMO-REFERENCE' > "$sample"
chmod 600 "$sample"
stat -c 'Payment sample: %A (%a)' "$sample"
printf 'Owner can read: '
cat "$sample"
