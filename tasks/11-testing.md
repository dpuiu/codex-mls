# Phase 11 — Testing and operations

## Goal
Verify that the Google Sheets-powered site builds reliably and stays accurate.

## Tasks
- Test importer, schema validation, public-field filtering, generated pages, links, filters, and map.
- Test changes to price/status, new rows, removed rows, unpublished rows, and Sheet unavailability.
- Confirm a failed import does not publish incomplete or stale-as-active data without warning.
- Run `python -m unittest discover -s tests` and `quarto render`.
- Check responsive layout, accessibility, and image performance.
- Document refresh latency and data timestamp displayed on site.

## Acceptance
Build and automated tests pass; failures are reported; no private columns appear in generated assets.
