#!/bin/bash
# csv-to-json.sh — Convert CSV from stdin to JSON array
# Usage: echo "csv data" | csv-to-json.sh
# Requires: python or python3

python -c "
import csv, json, sys
reader = csv.DictReader(sys.stdin)
print(json.dumps(list(reader), indent=2))
" 2>/dev/null || python3 -c "
import csv, json, sys
reader = csv.DictReader(sys.stdin)
print(json.dumps(list(reader), indent=2))
"
