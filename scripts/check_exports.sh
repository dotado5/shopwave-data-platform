#!/usr/bin/env bash
# Check every raw export for a header and a minimum row count.
set -euo pipefail

DIR="${1:-data/raw}"
MIN_ROWS="${MIN_ROWS:-10}"
failed=0

for file in "$DIR"/*.csv; do
  header=$(head -1 "$file")
  rows=$(( $(wc -l < "$file") - 1 ))
  if [[ "$header" != *_id,* ]]; then
    echo "FAIL  $file  no header"
    failed=1
  elif (( rows < MIN_ROWS )); then
    echo "FAIL  $file  only $rows rows (need $MIN_ROWS)"
    failed=1
  else
    echo "OK    $file  $rows rows"
  fi
done

exit "$failed"
