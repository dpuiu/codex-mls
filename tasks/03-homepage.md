# Phase 3 — Homepage from Google Sheets data

## Goal
Build an attractive homepage with featured properties derived from imported Sheet records.

## Tasks
- Add hero, search entry point, featured properties, browse-by-city, brokerage intro, and contact CTA.
- Read featured listings from generated `data/properties.json`; do not hardcode property details in QMD.
- Only show `publish=TRUE` records with permitted public status; prioritize Active listings.
- Handle empty dataset and missing images gracefully.
- Clearly label demo data and avoid claiming fictional properties are for sale.

## Acceptance
`quarto render` succeeds; featured cards match JSON; mobile layout works; no live Sheet fetch is required in the browser.
