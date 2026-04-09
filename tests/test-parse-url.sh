#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPT="$SCRIPT_DIR/skills/gsheets/scripts/parse-sheets-url.sh"
PASS=0
FAIL=0

assert_contains() {
  local label="$1" output="$2" expected="$3"
  if echo "$output" | grep -q "$expected"; then
    PASS=$((PASS + 1))
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: $label"
    echo "  Expected to contain: $expected"
    echo "  Got: $output"
  fi
}

# Test 1: Standard edit URL with gid in hash
OUT=$(bash "$SCRIPT" "https://docs.google.com/spreadsheets/d/1BxiMVs0XRA5nFMdKvBdBZjgmUUqptlbs74OgVE2upms/edit#gid=123")
assert_contains "spreadsheet_id from edit URL" "$OUT" '"spreadsheet_id": "1BxiMVs0XRA5nFMdKvBdBZjgmUUqptlbs74OgVE2upms"'
assert_contains "gid from hash" "$OUT" '"gid": "123"'
assert_contains "export_url" "$OUT" 'export?format=csv&gid=123'
assert_contains "htmlembed_url" "$OUT" 'htmlembed/sheet?gid=123'

# Test 2: URL with no gid (defaults to 0)
OUT=$(bash "$SCRIPT" "https://docs.google.com/spreadsheets/d/ABC123/edit")
assert_contains "spreadsheet_id simple" "$OUT" '"spreadsheet_id": "ABC123"'
assert_contains "default gid=0" "$OUT" '"gid": "0"'

# Test 3: URL with gid in query params
OUT=$(bash "$SCRIPT" "https://docs.google.com/spreadsheets/d/ABC123/edit?gid=456")
assert_contains "gid from query" "$OUT" '"gid": "456"'

# Test 4: With range argument
OUT=$(bash "$SCRIPT" "https://docs.google.com/spreadsheets/d/ABC123/edit#gid=0" "A1:D10")
assert_contains "range in export URL" "$OUT" 'range=A1:D10'
assert_contains "range in htmlembed URL" "$OUT" 'htmlembed/sheet?gid=0&range=A1:D10'

# Test 5: Invalid URL
OUT=$(bash "$SCRIPT" "https://example.com/not-a-sheet" 2>&1)
assert_contains "error on invalid URL" "$OUT" 'error'

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
