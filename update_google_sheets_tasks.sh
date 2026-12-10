#!/usr/bin/env bash
set -euo pipefail
mkdir -p tasks
cat > tasks/01-project-setup.md <<'EOF'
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
EOF
cat > tasks/02-property-data.md <<'EOF'
# Phase 2 — Google Sheets property schema

## Goal
Design a Google Sheet named `Properties` as the single source of truth for listing records.

## Tasks
- Create `docs/google-sheets-schema.md` and `data/properties-template.csv` suitable for importing into Google Sheets.
- One row per property. Required columns: `property_id`, `status`, `address`, `city`, `state`, `zip_code`, `price`, `bedrooms`, `bathrooms`, `living_area_sqft`, `property_type`, `description`, `latitude`, `longitude`, `primary_image_url`, `updated_at`, `publish`.
- Optional: `mls_number`, `listing_date`, `county`, `lot_size_sqft`, `year_built`, `gallery_image_urls`, `agent_name`, `brokerage_name`, `hoa_fee`, `property_tax`, `garage_spaces`.
- Use stable unique `property_id` values, ISO dates, numeric prices, decimal coordinates, and TRUE/FALSE `publish`.
- Define permitted statuses (Active, Coming Soon, Pending, Under Contract, Sold, Withdrawn).
- Document Google Sheets data validation/dropdowns, protected header row, frozen header, and filters.
- Make a small set of explicitly fictional demo records; do not invent authentic MLS numbers.
- Never store customer inquiries, personal contact data, API tokens, or private brokerage notes in a publicly published sheet.

## Acceptance
Schema and importable template exist; types, required fields, status meanings, and public/private field boundaries are documented.
EOF
cat > tasks/03-homepage.md <<'EOF'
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
EOF
cat > tasks/04-property-listings.md <<'EOF'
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
EOF
cat > tasks/05-property-details.md <<'EOF'
# Phase 5 — Individual property pages

## Goal
Generate a Quarto page for each published property from Google Sheets data.

## Tasks
- Implement `scripts/generate_pages.py` reading validated JSON.
- Use stable `property_id` slugs and HTML escaping; generate unique metadata.
- Render image gallery, description, property attributes, map when coordinates are allowed, and inquiry link carrying property ID.
- Specify explicit behavior for `publish=FALSE`, Withdrawn, and removed rows; prevent stale active pages and stale sitemap entries.
- Do not delete hand-authored content; confine generated-page cleanup to a documented generated directory.

## Acceptance
Generated pages render; IDs are stable; unpublished/removed listings are not advertised as active.
EOF
cat > tasks/06-property-search.md <<'EOF'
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
EOF
cat > tasks/07-interactive-map.md <<'EOF'
# Phase 7 — Leaflet map

## Goal
Show published properties with authorized coordinates on a Howard County map.

## Tasks
- Build Leaflet map with marker popups linking to property pages.
- Consume the same normalized JSON as the listing search; synchronize filters.
- Handle missing or restricted coordinates and cluster markers if useful.
- Follow tile-provider usage terms; no unauthorized geocoding or scraping.

## Acceptance
Only eligible listings appear; popups and filters work; mobile map is usable.
EOF
cat > tasks/08-data-import.md <<'EOF'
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
EOF
cat > tasks/09-seo.md <<'EOF'
# Phase 9 — SEO and structured data

## Goal
Create indexable, useful pages for real published properties.

## Tasks
- Generate page titles, descriptions, canonical URLs, sitemap, and Open Graph tags.
- Add appropriate Schema.org structured data based only on validated Sheet fields.
- Create useful Howard County city landing pages with filtered listings.
- Exclude unpublished, withdrawn, removed, and fictional demo listings from production indexing.
- Avoid repetitive automatically generated city copy and inaccurate price/status claims.

## Acceptance
Metadata matches current imported data; sitemap and internal links contain only intended public pages.
EOF
cat > tasks/10-contact.md <<'EOF'
# Phase 10 — Buyer inquiries

## Goal
Provide working contact and property-inquiry forms without storing leads in the public property Sheet.

## Tasks
- Add contact and property inquiry forms with name, email, optional phone, message, and property ID.
- Use an explicitly configured hosted form endpoint or backend; static Quarto alone cannot receive submissions.
- Keep inquiry data in a separate private service or Sheet with restricted access, not in the published Properties tab.
- Add validation, spam mitigation, privacy notice, and success/error feedback.
- Never expose secrets in JavaScript or claim unconfigured forms work.

## Acceptance
Forms validate; property ID is preserved; configured submissions can be tested safely.
EOF
cat > tasks/11-testing.md <<'EOF'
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
EOF
cat > tasks/12-deployment.md <<'EOF'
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
EOF
printf 'Updated %s task files for Google Sheets.\n' "$(find tasks -maxdepth 1 -name '*.md' | wc -l)"
