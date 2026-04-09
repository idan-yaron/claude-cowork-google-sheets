#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPT="$SCRIPT_DIR/skills/gsheets/scripts/csv-to-json.sh"
PASS=0
FAIL=0

assert_contains() {
  local label="$1" output="$2" expected="$3"
  if echo "$output" | grep -qF "$expected"; then
    PASS=$((PASS + 1))
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: $label"
    echo "  Expected to contain: $expected"
    echo "  Got: $output"
  fi
}

# Test 1: Simple CSV
OUT=$(printf 'Name,Age,City\nAlice,30,NYC\nBob,25,LA\n' | bash "$SCRIPT")
assert_contains "has Alice" "$OUT" '"Name": "Alice"'
assert_contains "has Age" "$OUT" '"Age": "30"'
assert_contains "has Bob" "$OUT" '"Name": "Bob"'

# Test 2: CSV with quoted fields containing commas
OUT=$(printf 'Name,Description\nAlice,"Likes cats, dogs"\n' | bash "$SCRIPT")
assert_contains "quoted comma" "$OUT" '"Description": "Likes cats, dogs"'

# Test 3: Empty CSV (headers only)
OUT=$(printf 'Name,Age\n' | bash "$SCRIPT")
assert_contains "empty result" "$OUT" '[]'

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
