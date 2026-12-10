#!/usr/bin/env bash
set -euo pipefail

mkdir -p tasks

cat > tasks/01-project-setup.md <<'EOF'
# Phase 1: Project Setup

## Goal
Create a professional Quarto website for a residential real estate brokerage.

## Requirements
1. Initialize a Quarto website.
2. Configure a responsive Bootstrap theme.
3. Create index.qmd, listings.qmd, about.qmd, and contact.qmd.
4. Create styles.css.
5. Configure navigation and footer.
6. Create directories for data, images, scripts, js, and tests.
7. Create a README.md.
8. Use a professional design suitable for a Maryland real estate brokerage.

## Acceptance Criteria
- quarto render succeeds.
- Navigation links work.
- Website renders on desktop and mobile.
- No external credentials are required.
- No deployment occurs.
EOF

cat > tasks/02-property-data.md <<'EOF'
# Phase 2: Property Data Model

## Goal
Create a normalized property dataset.

## Requirements
1. Define a documented CSV/JSON schema.
2. Include property ID, MLS number, status, price, address, city,
   ZIP code, county, coordinates, bedrooms, bathrooms, square footage,
   lot size, year built, property type, description, and images.
3. Define appropriate data types and required fields.
4. Create 20 fictional sample listings in Howard County, Maryland.
5. Use stable property identifiers.
6. Create Python validation for required fields, duplicate IDs,
   prices, statuses, and geographic coordinates.
7. Generate normalized properties.json.

## Acceptance Criteria
- CSV can be parsed.
- JSON is valid.
- Validation reports malformed records.
- Sample listings are clearly marked as fictional.
- No invented MLS identifiers are presented as real.
EOF

cat > tasks/03-homepage.md <<'EOF'
# Phase 3: Homepage

## Goal
Create an attractive real estate homepage.

## Requirements
1. Create a hero section with the heading "Find Your Next Home".
2. Add a prominent property search interface.
3. Display six featured property cards from the sample dataset.
4. Include Browse by City links.
5. Include an About the Brokerage section.
6. Include a Contact call to action.
7. Use responsive layouts and accessible markup.
8. Avoid misleading claims about fictional listings.

## Acceptance Criteria
- Homepage renders successfully.
- Featured properties are generated from data.
- Search interface links to the listings page.
- Layout works on mobile and desktop.
EOF

cat > tasks/04-property-listings.md <<'EOF'
# Phase 4: Property Listings

## Goal
Display available properties in a responsive listing grid.

## Requirements
1. Create listings.qmd.
2. Load properties from normalized JSON.
3. Display photograph, price, address, city, bedrooms,
   bathrooms, living area, and status.
4. Link each card to a property detail page.
5. Display a fallback image when a photograph is missing.
6. Use pagination or incremental display for larger datasets.
7. Display the total number of properties.

## Acceptance Criteria
- All valid sample listings appear.
- Cards link to valid property pages.
- Missing images do not break the layout.
- Listing grid works on mobile.
EOF

cat > tasks/05-property-details.md <<'EOF'
# Phase 5: Individual Property Pages

## Goal
Generate a separate SEO-friendly page for every property.

## Requirements
1. Create scripts/generate_pages.py.
2. Generate stable URLs using property IDs.
3. Display property photographs and descriptions.
4. Display price, address, bedrooms, bathrooms, area,
   lot size, year built, and property type.
5. Display optional fields only when available.
6. Include a property inquiry link.
7. Add unique page titles and descriptions.
8. Safely escape untrusted content.
9. Handle inactive and removed listings explicitly.

## Acceptance Criteria
- Every valid property has a unique page.
- All listing links resolve.
- Missing optional fields are handled.
- Generated pages render with Quarto.
EOF

cat > tasks/06-property-search.md <<'EOF'
# Phase 6: Search and Filtering

## Goal
Implement interactive client-side property search.

## Requirements
1. Search by city and ZIP code.
2. Filter by minimum and maximum price.
3. Filter by bedrooms and bathrooms.
4. Filter by property type and listing status.
5. Filter by living area.
6. Sort by price, listing date, and square footage.
7. Update results without a page reload.
8. Show matching property count.
9. Provide Clear Filters.
10. Preserve filters in URL parameters where practical.

## Acceptance Criteria
- Multiple filters work together.
- Sorting works correctly.
- Empty results display a helpful message.
- Filtering is accessible by keyboard.
EOF

cat > tasks/07-interactive-map.md <<'EOF'
# Phase 7: Interactive Property Map

## Goal
Display listings on a Leaflet map.

## Requirements
1. Create a map page centered on Howard County, Maryland.
2. Read property coordinates from normalized JSON.
3. Display markers for properties with authorized coordinates.
4. Show price, address, and property link in marker popups.
5. Add marker clustering where appropriate.
6. Synchronize map markers with listing filters.
7. Fit map bounds to matching properties.
8. Handle missing coordinates.
9. Follow map tile provider usage policies.

## Acceptance Criteria
- Map loads without JavaScript errors.
- Markers link to correct properties.
- Filters update visible markers.
- Map works on mobile.
EOF

cat > tasks/08-data-import.md <<'EOF'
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
EOF

cat > tasks/09-seo.md <<'EOF'
# Phase 9: Search Engine Optimization

## Goal
Make the website search-engine-friendly.

## Requirements
1. Generate descriptive page titles.
2. Generate unique meta descriptions.
3. Configure canonical URLs when the production domain is known.
4. Generate a sitemap.
5. Configure robots.txt.
6. Add Open Graph metadata.
7. Add appropriate Schema.org JSON-LD.
8. Create useful city landing pages for Columbia, Ellicott City,
   Elkridge, Clarksville, Laurel, Jessup, Fulton, Highland,
   Glenelg, and Dayton.
9. Avoid duplicate or low-value generated content.
10. Avoid indexing fictional listings as real inventory.

## Acceptance Criteria
- Production pages have appropriate metadata.
- Internal links resolve.
- Sitemap contains intended public pages.
- Structured data reflects actual source fields.
EOF

cat > tasks/10-contact.md <<'EOF'
# Phase 10: Contact and Property Inquiries

## Goal
Allow potential buyers to contact the brokerage.

## Requirements
1. Create a contact page.
2. Include name, email, optional phone, and message.
3. Support inquiries referencing a specific property ID.
4. Integrate a configurable hosted form service.
5. Include form validation.
6. Provide success and error messages.
7. Add spam protection and privacy information.
8. Never expose credentials in frontend JavaScript.
9. Do not pretend a static form submits successfully without a backend.

## Acceptance Criteria
- Forms display correctly.
- Client-side validation works.
- Submission integration is documented and tested when configured.
- Property references are preserved.
EOF

cat > tasks/11-testing.md <<'EOF'
# Phase 11: Testing and Optimization

## Goal
Validate functionality, accessibility, and performance.

## Requirements
1. Test property import and validation.
2. Test page generation.
3. Test property URL uniqueness.
4. Test filtering and sorting.
5. Check navigation links.
6. Check mobile layouts.
7. Check keyboard accessibility.
8. Optimize image loading.
9. Review JavaScript and CSS for unnecessary complexity.
10. Run quarto render and automated tests.
11. Document unresolved problems.

## Acceptance Criteria
- Build succeeds.
- Automated tests pass.
- No known broken internal links.
- No critical accessibility issues found in performed checks.
- Testing results are documented.
EOF

cat > tasks/12-deployment.md <<'EOF'
# Phase 12: Deployment

## Goal
Prepare and publish the website using GitHub Pages.

## Requirements
1. Verify Quarto build configuration.
2. Configure correct relative links.
3. Document the GitHub Pages deployment process.
4. Support an optional custom domain.
5. Document the update workflow.
6. Ensure no credentials or private data are committed.
7. Confirm production data rights and MLS/IDX display requirements.
8. Do not publish fictional listings as genuine active listings.
9. Require explicit approval before deployment.

## Acceptance Criteria
- Production build succeeds.
- Deployment instructions are complete.
- Public URLs resolve after authorized publication.
- No credentials are exposed.
EOF

echo "Created 12 task files in tasks/"

