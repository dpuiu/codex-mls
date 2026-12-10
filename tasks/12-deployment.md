# Phase 12 — GitHub Pages deployment and updates

## Goal
Publish a reproducible Google Sheets-backed Quarto site with controlled refreshes.

## Tasks
- Document build sequence: fetch published Sheet CSV → validate → generate JSON/pages → `quarto render` → deploy.
- Prepare GitHub Pages workflow with optional manual and scheduled triggers; do not enable automation or deploy without approval.
- Keep Sheet IDs/URLs configurable and secrets in GitHub Actions secrets when applicable.
- Use a production domain only when supplied; check links, sitemap, and canonical URLs.
- Require verification of MLS/IDX permissions, brokerage attribution, image rights, refresh rules, and listing status policies before using live data.
- Document how staff edit the Sheet, publish changes, and recover from import failures.

## Acceptance
Deployment procedure is documented and reproducible; no demo listings are misrepresented; publication requires explicit approval.
