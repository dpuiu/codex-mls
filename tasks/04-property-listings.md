# Phase 4 — Listing cards

## Goal
Display all published, eligible listings imported from Google Sheets.

## Tasks
- Build responsive listings grid showing image, price, address, beds, baths, area, and status.
- Consume normalized JSON only; never maintain a second manual property list.
- Link cards to stable property URLs based on `property_id`.
- Support missing fields, empty results, and efficient thumbnail loading.
- Do not expose unpublished rows or internal Sheet columns.

## Acceptance
All and only publishable records display; links work; card fields match imported data.
