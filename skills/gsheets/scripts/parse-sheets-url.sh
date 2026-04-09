#!/bin/bash
# parse-sheets-url.sh — Extract spreadsheet ID and GID from a Google Sheets URL
# Usage: parse-sheets-url.sh <sheets-url> [range]
# Output: JSON with spreadsheet_id, gid, export_url

URL="$1"
RANGE="$2"

SPREADSHEET_ID=$(echo "$URL" | sed -n 's|.*docs\.google\.com/spreadsheets/d/\([^/?#]*\).*|\1|p')

if [ -z "$SPREADSHEET_ID" ]; then
  echo '{"error": "Could not parse spreadsheet ID from URL"}' >&2
  exit 1
fi

GID=$(echo "$URL" | sed -n 's|.*[?&#]gid=\([0-9]*\).*|\1|p')
GID="${GID:-0}"

EXPORT_URL="https://docs.google.com/spreadsheets/d/${SPREADSHEET_ID}/export?format=csv&gid=${GID}"
HTMLEMBED_URL="https://docs.google.com/spreadsheets/d/${SPREADSHEET_ID}/htmlembed/sheet?gid=${GID}"

if [ -n "$RANGE" ]; then
  EXPORT_URL="${EXPORT_URL}&range=${RANGE}"
  HTMLEMBED_URL="${HTMLEMBED_URL}&range=${RANGE}"
fi

cat <<EOF
{
  "spreadsheet_id": "${SPREADSHEET_ID}",
  "gid": "${GID}",
  "export_url": "${EXPORT_URL}",
  "htmlembed_url": "${HTMLEMBED_URL}"
}
EOF
