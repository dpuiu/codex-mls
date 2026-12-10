# TASK: Build a Real Estate Listings Website

## TASK_ID
real_estate_website_v1

## PROJECT
Real Estate Listings Platform

## OBJECTIVE

Build a professional, responsive, SEO-friendly real estate website for a real estate brokerage displaying residential properties for sale.

The website should resemble a modern MLS/IDX property search platform, with searchable listings, interactive maps, individual property pages, and customer inquiry functionality.

The initial geographic focus is Howard County, Maryland.

The architecture must support expansion to additional Maryland counties and potentially other states.

## TECHNOLOGY STACK

Use:

- Quarto for static website generation.
- Python 3 for data processing.
- CSV for initial property data.
- JSON for structured data exchange.
- Vanilla JavaScript for client-side interactions.
- CSS for responsive styling.
- Leaflet for interactive maps.
- OpenStreetMap-based mapping, subject to tile usage policies.
- Schema.org JSON-LD for structured metadata.
- Git for version control.
- GitHub Pages for deployment.

Avoid unnecessary frameworks and dependencies.

Do not introduce React, Angular, Vue, or a database server without explaining why they are needed.

## PHASE 1: PROJECT INITIALIZATION

Create the following structure:

    real-estate/
    ├── AGENTS.md
    ├── _quarto.yml
    ├── index.qmd
    ├── listings.qmd
    ├── about.qmd
    ├── contact.qmd
    ├── styles.css
    ├── data/
    │   ├── properties.csv
    │   └── properties.json
    ├── listings/
    ├── images/
    │   └── properties/
    ├── scripts/
    │   ├── import_properties.py
    │   ├── validate_properties.py
    │   └── generate_pages.py
    ├── js/
    │   ├── search.js
    │   ├── filters.js
    │   └── map.js
    ├── tasks/
    └── tests/

Create a working Quarto configuration.

Use a clean, professional visual design appropriate for a residential real estate brokerage.

## PHASE 2: PROPERTY DATA MODEL

Define a normalized property data schema.

Required fields:

- property_id
- mls_number
- listing_status
- listing_date
- last_updated
- street_address
- city
- state
- zip_code
- county
- latitude
- longitude
- asking_price
- bedrooms
- bathrooms
- living_area_sqft
- lot_size_sqft
- year_built
- property_type
- description
- primary_image
- image_gallery
- listing_agent
- brokerage_name

Supported listing statuses:

- Active
- Coming Soon
- Pending
- Under Contract
- Sold

Provide optional fields for:

- Garage spaces
- Basement
- Heating
- Cooling
- HOA fees
- Property taxes
- School district
- Construction type
- Architectural style
- Days on market

Define appropriate data types and validation rules.

Use stable property IDs.

Do not use street addresses as database identifiers.

Create 20 fictional example properties located in Howard County, Maryland.

Clearly label all example listings as demonstration data.

Do not invent real MLS identifiers or imply that fictional properties are actually for sale.

## PHASE 3: HOMEPAGE

Create a modern homepage containing:

### Navigation

- Home
- Properties
- Map
- About
- Contact

### Hero Section

Include:

- Large background image.
- Headline: "Find Your Next Home"
- Supporting description.
- Property search interface.

### Search Interface

Allow visitors to search by:

- City
- ZIP code
- Minimum price
- Maximum price
- Minimum bedrooms
- Property type

Include a prominent "Search Homes" button.

### Featured Properties

Display six featured properties.

Each card should show:

- Primary photograph
- Asking price
- Address
- Bedrooms
- Bathrooms
- Living area
- Listing status

### Additional Sections

Include:

- Browse by city.
- About the brokerage.
- Contact call to action.
- Footer with navigation and brokerage information.

## PHASE 4: PROPERTY LISTINGS PAGE

Create a searchable listings page.

### Listing Cards

Each card must display:

- Property photograph
- Price
- Street address
- City and ZIP code
- Bedrooms
- Bathrooms
- Square footage
- Property type
- Listing status

Each card must link to its individual property page.

### Filtering

Implement client-side filters for:

- City
- ZIP code
- Minimum price
- Maximum price
- Bedrooms
- Bathrooms
- Property type
- Listing status
- Minimum square footage
- Maximum square footage

Filters must work together.

### Sorting

Support:

- Price: Low to High
- Price: High to Low
- Newest Listings
- Largest Living Area
- Oldest Listings

### Search Behavior

- Update results without reloading the page.
- Display the number of matching properties.
- Show a helpful message when no properties match.
- Provide a "Clear Filters" button.
- Support keyboard navigation.
- Preserve filters in URL query parameters when practical.

## PHASE 5: INDIVIDUAL PROPERTY PAGES

Generate a separate HTML page for every property.

Example URL:

    /listings/prop-000123/

Each property page must contain:

### Property Header

- Asking price
- Full address
- Listing status
- MLS number, if authorized for display

### Photo Gallery

- Main photograph
- Additional photographs
- Responsive layout
- Accessible image descriptions
- Lazy loading for noncritical images

### Property Summary

- Bedrooms
- Bathrooms
- Living area
- Lot size
- Year built
- Property type

### Detailed Description

Display the complete property description.

### Property Features

Display available information about:

- Interior
- Exterior
- Parking
- Heating and cooling
- Basement
- HOA
- Property taxes

### Location

Display the property's location using Leaflet.

Use exact coordinates only when authorized.

### Contact Section

Provide a form allowing visitors to inquire about the property.

Include the property ID in the inquiry.

### SEO

Generate:

- Unique page title
- Meta description
- Canonical URL when configured
- Open Graph metadata
- Appropriate Schema.org JSON-LD

Only publish structured data supported by the source records.

## PHASE 6: INTERACTIVE PROPERTY MAP

Create a map page using Leaflet.

Initial map center:

Howard County, Maryland.

Display markers for properties with valid, display-authorized coordinates.

Marker popups should include:

- Price
- Address
- Bedrooms
- Bathrooms
- Link to property page

Requirements:

- Marker clustering when appropriate.
- Responsive map layout.
- Fit map bounds to matching properties.
- Synchronize map markers with listing filters.
- Handle missing coordinates gracefully.
- Use an appropriate tile provider and follow its usage policies.

## PHASE 7: DATA IMPORT

Create a Python script:

    scripts/import_properties.py

Requirements:

1. Read property records from CSV.
2. Validate column names.
3. Normalize property types and statuses.
4. Convert prices to numeric values.
5. Validate latitude and longitude.
6. Detect duplicate property IDs.
7. Handle missing optional fields.
8. Generate normalized JSON.
9. Produce an import summary.

Do not silently discard invalid records.

Generate an error report identifying problematic rows.

Design the importer so a future Google Sheets export or authorized MLS feed can use the same normalized schema.

## PHASE 8: AUTOMATIC PAGE GENERATION

Create:

    scripts/generate_pages.py

The script must:

1. Read validated property data.
2. Generate one Quarto page per property.
3. Use a consistent page template.
4. Generate unique URLs.
5. Escape untrusted text safely.
6. Handle missing photographs.
7. Generate metadata.
8. Avoid rewriting unchanged pages unnecessarily.
9. Detect removed or inactive listings.
10. Prevent stale properties from appearing as active.

Do not automatically delete existing pages without an explicit cleanup policy.

## PHASE 9: SEO

Implement:

- Search-engine-friendly URLs.
- Unique page titles.
- Meta descriptions.
- XML sitemap.
- robots.txt.
- Canonical URLs.
- Open Graph metadata.
- Appropriate Schema.org structured data.
- Internal links between property and city pages.

Create city landing pages for:

- Columbia
- Ellicott City
- Elkridge
- Clarksville
- Laurel
- Jessup
- Fulton
- Highland
- Glenelg
- Dayton

Each city page should display matching properties and a useful introduction.

Do not generate repetitive, low-value text solely for search engine indexing.

## PHASE 10: CONTACT AND INQUIRIES

Create a contact page.

Include:

- Name
- Email
- Phone (optional)
- Message
- Property reference (optional)

Use a hosted form service or another explicitly configured backend.

A static Quarto website cannot independently process form submissions.

Do not expose API keys or private credentials in frontend JavaScript.

Include appropriate privacy information and spam protection.

## PHASE 11: MOBILE DESIGN

Optimize for:

- Desktop
- Tablet
- Mobile

Requirements:

- Responsive navigation.
- Mobile-friendly filters.
- Responsive property cards.
- Accessible buttons.
- Readable typography.
- Optimized photographs.
- Responsive maps.
- No unnecessary horizontal scrolling.

## PHASE 12: PERFORMANCE

Optimize for:

- Fast initial loading.
- Compressed photographs.
- Lazy-loaded images.
- Minimal JavaScript.
- Efficient filtering.
- Small CSS bundles.
- Browser caching where supported.

Avoid loading every full-resolution property photograph on the listings page.

## PHASE 13: TESTING

Create automated tests for:

- CSV validation.
- Missing required fields.
- Invalid prices.
- Invalid coordinates.
- Duplicate property IDs.
- Page generation.
- Property URL uniqueness.
- Filtering logic.
- Sorting logic.

Run:

    python -m unittest discover -s tests
    quarto render

Report all errors.

Do not claim that browser interactions were tested unless an actual browser test was performed.

## PHASE 14: DEPLOYMENT

Prepare the website for GitHub Pages.

Requirements:

- Correct relative URLs.
- Configurable production domain.
- Reproducible build process.
- Documentation for deployment.
- No credentials committed to Git.

Do not publish without explicit approval.

## PHASE 15: MLS/IDX COMPLIANCE

The website must distinguish demonstration data from real listings.

Before integrating live MLS data:

1. Confirm authorized data access.
2. Document the permitted fields.
3. Respect display and attribution requirements.
4. Respect image licensing.
5. Implement required listing refresh intervals.
6. Handle sold, expired, withdrawn, and removed listings.
7. Display brokerage and listing attribution when required.
8. Follow applicable MLS/IDX rules and brokerage requirements.

Do not scrape MLS websites or bypass access restrictions.

## DELIVERABLES

Provide:

1. Working Quarto website.
2. Responsive homepage.
3. Searchable property listings.
4. Individual property pages.
5. Interactive map.
6. Python import pipeline.
7. Example property dataset.
8. Automated tests.
9. Deployment instructions.
10. README.md documenting the project.

## IMPLEMENTATION STRATEGY

Do not implement all phases at once.

First:

1. Inspect the project.
2. Create an implementation plan.
3. Identify dependencies.
4. Implement Phases 1–3.
5. Run tests and build.
6. Summarize results.

Wait for the next task before implementing subsequent phases.

## SUCCESS CRITERIA

The initial milestone is complete when:

- Quarto renders successfully.
- The homepage displays correctly.
- Fictional property data is available.
- Featured property cards render.
- Navigation works.
- No external credentials are required.
- No live MLS data is used without authorization.
