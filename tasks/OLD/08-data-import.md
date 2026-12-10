# Phase 8: Data Import Pipeline

## Goal
Build a reproducible property data import pipeline.

## Requirements
1. Create scripts/import_properties.py.
2. Support CSV input.
3. Normalize fields into the documented property schema.
4. Validate required fields and data types.
5. Detect duplicate property IDs.
6. Generate properties.json.
7. Produce a readable error report.
8. Add support for importing a Google Sheets CSV export.
9. Document how an authorized MLS/IDX feed could be integrated.
10. Do not scrape MLS sites or bypass access restrictions.

## Acceptance Criteria
- Valid CSV records import successfully.
- Invalid records are reported.
- Import process is reproducible.
- Existing property IDs remain stable.
