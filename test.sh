#!/bin/sh
set -eu
file="${1:-build}/index.html"
test -s "$file"
for token in '<title>WarehouseHub</title>' '<h1>WarehouseHub</h1>' 'SKU WH-008' 'id="available">7</strong>' '</html>'; do
  grep -Fq "$token" "$file" || { echo "FAIL: missing $token" >&2; exit 1; }
done
echo "PASS: $file contains all five expected fragments"
