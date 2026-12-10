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
