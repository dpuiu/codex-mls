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
