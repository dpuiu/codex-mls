# Phase 6 — Search and filters

## Goal
Provide fast client-side search over the current Google Sheets snapshot.

## Tasks
- Filter by city, ZIP, price range, beds, baths, property type, area, and status.
- Sort by price, date, and square footage; display result count and reset control.
- Preserve filters in URL query parameters when practical.
- Use generated JSON as the only browser data source; explain that results update after import/build/deploy, not instantly after Sheet edits.
- Keep filtering accessible and responsive; avoid loading non-public records.

## Acceptance
Combined filters, sorting, empty results, and reset work with test fixtures.
