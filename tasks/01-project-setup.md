# Phase 1 — Quarto project setup

## Goal
Create a responsive, accessible Maryland real-estate brokerage website. Google Sheets is the authoritative listing database; generated JSON is a build artifact, not an editable source.

## Tasks
- Initialize Quarto website with Home, Listings, Map, About, Contact navigation.
- Create `data/`, `scripts/`, `js/`, `images/`, `tests/` and `tasks/`.
- Add `config/sheets.example.env` documenting `GOOGLE_SHEET_ID`, `GOOGLE_SHEET_GID`, and `SHEET_CSV_URL` (no secrets or real IDs).
- Document data flow: Google Sheet → Python importer → validated JSON → Quarto pages → GitHub Pages.
- Use mock JSON only until the sheet is configured; clearly mark demo listings.
- Add `.gitignore` for `.env`, credentials, cache, and generated artifacts as appropriate.

## Acceptance
`quarto render` succeeds; navigation works; README explains how to connect the Sheet; no real listings or credentials are invented.
