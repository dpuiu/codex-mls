# Phase 8 — Google Sheets import and refresh

## Goal
Implement a reliable, repeatable Google Sheets → JSON import.

## Tasks
- Implement `scripts/import_properties.py` accepting `--csv-url`, `--csv-file`, and `--output`.
- For a publicly published listing-only tab, support Google Sheets published CSV URL supplied by environment/configuration; do not invent IDs or hardcode a user-specific URL.
- For private Sheets, document authenticated Google Sheets API as a separate optional mode; do not publish credentials or silently make a private Sheet public.
- Validate HTTP errors, timeouts, empty responses, duplicate IDs, data types, dates, statuses, `publish`, image URLs, and coordinates.
- Reject malformed rows with row numbers and actionable errors; fail safely rather than replacing valid JSON with empty/broken data.
- Write normalized JSON atomically; optionally retain last-known-good output.
- Ensure `publish=FALSE` rows never reach public JSON.
- Document manual refresh and an optional GitHub Actions scheduled build, with a configurable cadence and explicit permission before enabling it.
- Explain that published CSV can expose the entire published tab; isolate public fields in a dedicated tab or spreadsheet.

## Acceptance
Tests cover valid CSV, missing columns, duplicate IDs, invalid numbers, network failures, and unpublished rows. No credentials are committed.
