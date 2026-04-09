# Contributing

## Setup

```bash
git clone https://github.com/idan-yaron/claude-cowork-google-sheets.git
cd claude-cowork-google-sheets
python3 build.py          # produces dist/gsheets.zip
```

Upload `dist/gsheets.zip` to Cowork via **Customize > Personal Plugin (+) > Create plugin > Upload plugin** to test your changes.

## Project structure

```
.claude-plugin/plugin.json              # plugin manifest
skills/gsheets/SKILL.md                 # core skill (auto-detecting, not user-invocable)
skills/gsheets/scripts/
  parse-sheets-url.sh                   # URL parser — extracts spreadsheet ID, GID, export URLs
  csv-to-json.sh                        # CSV-to-JSON converter via Python
tests/
  test-parse-url.sh                     # URL parser test suite
  test-csv-to-json.sh                   # CSV converter test suite
build.py                                # packages everything into .zip
```

## Running tests

```bash
bash tests/test-parse-url.sh
bash tests/test-csv-to-json.sh
```

## Branches and commits

- Branch names are type-prefixed: `feature/`, `fix/`, `refactor/`, `docs/`
- Commits need a concise subject line + a short body (4-6 lines) explaining _why_
- Keep PRs focused on a single change

## Reporting issues

Use [GitHub Issues](https://github.com/idan-yaron/claude-cowork-google-sheets/issues). Bug reports and feature requests are both welcome.
