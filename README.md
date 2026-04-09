# Google Sheets Skill for Claude Cowork

A skill that lets Claude read and write Google Sheets automatically through the [Claude in Chrome](https://chromewebstore.google.com/detail/claude/danfokhikbboemcalggbfamncjpofkmn) extension. No API keys, no OAuth, no service accounts — it uses your browser's existing Google login.

## Why

Google Sheets renders on HTML canvas. Claude can work with it through screenshots and trial-and-error navigation, but it's slow, error-prone, and burns through tool calls. This skill replaces all of that with direct paths: reading goes through a lightweight HTML version of the sheet, writing uses synthetic paste events that fill entire cell blocks in one call. What normally takes 10+ tool calls and several minutes finishes in 2-3 calls.

## Quick start

1. **Download** `gsheets.zip` from the [latest release](https://github.com/idan-yaron/claude-cowork-google-sheets/releases/latest)
2. **Upload** to Cowork: **Customize > Personal Plugin (+) > Create plugin > Upload plugin**
3. Share a Google Sheets URL in conversation — the skill triggers automatically

Or build from source:

```bash
python build.py
# Output: dist/gsheets.zip
```

## How it works

The skill auto-detects Google Sheets URLs (or mentions of "spreadsheet" / "gsheet") and takes over.

### Reading

1. **Parse** — extracts the spreadsheet ID and tab GID from the URL
2. **Navigate** — opens the sheet's `htmlembed` view in Chrome (a static HTML table, not the canvas editor)
3. **Extract** — JavaScript reads the HTML table into a row array, auto-calculating chunk sizes to fit Chrome's output limits
4. **Parse** — converts the CSV rows to a JSON array with headers as keys

### Writing

1. **Navigate** — opens the sheet's edit URL and jumps to the target cell via the Name Box
2. **Write** — dispatches a synthetic paste event with tab-separated data. Google Sheets parses it natively, filling an entire block of cells in one call. For single-cell edits, falls back to keyboard navigation (type + Tab/Enter)
3. **Verify** — re-reads the sheet via htmlembed to confirm the write

The entire flow runs through Claude in Chrome — the same browser where you're already logged into Google. Private sheets just work.

## Known limitations

**URLs are replaced with `[url]`.** Chrome's MCP layer has a security filter that blocks any response containing URL patterns, base64, or encoded data. There's no workaround — we replace URLs with placeholders to get the rest of the data through. If you need exact URLs from cells, paste them directly.

**~3400 chars per Chrome response.** Large sheets are read in multiple passes. The skill handles this automatically with adaptive chunk sizing — small sheets return in a single call.

**Writes are text and numbers only.** No formatting (bold, colors, merged cells), no formulas, no data validation. The paste approach writes plain values — existing formatting in target cells is preserved, but new formatting can't be applied.

**Requires Claude in Chrome.** The extension must be active and signed into a browser session with Google access to the target sheet.

## License

MIT
