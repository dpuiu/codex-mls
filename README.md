# Maryland Home Collective website

A responsive Quarto website starter for a residential real estate brokerage serving Maryland. The site uses Quarto's built-in Bootstrap-based Cosmo theme, Markdown content, and a small custom stylesheet.

## Requirements

- [Quarto](https://quarto.org/docs/get-started/)

No external credentials or additional packages are needed to render the site.

## Preview locally

From the project directory, run:

```sh
quarto preview
```

To build the static site into `_site/`, run:

```sh
quarto render
```

## Pages

- `index.qmd` — homepage
- `listings.qmd` — listings landing page
- `map.qmd` — map landing page
- `about.qmd` — brokerage overview
- `contact.qmd` — contact information and inquiry guidance

Update the brokerage name and contact details to match the business before publishing. The listings and map pages are setup placeholders. No real properties or credentials are included.

## Connect the listings Google Sheet

The Google Sheet is the authoritative listing database. Copy `config/sheets.example.env` to a local `config/sheets.env` and fill in the Sheet ID and GID, or provide the published CSV URL. Keep the local file and any service account credentials private; they are ignored by Git. Do not put credentials in site content or generated files.

The intended build flow is:

```text
Google Sheet → Python importer → validated JSON → Quarto pages → GitHub Pages
```

The importer and listing data are not part of this setup phase. Until a Sheet is configured, use clearly labeled mock data only; never treat mock data as actual listings. The site currently displays no property records.

## Project directories

- `data/` — future site data
- `images/` — image assets
- `scripts/` — utility scripts
- `js/` — browser-side JavaScript
- `tests/` — future checks

The site is configured in `_quarto.yml`; shared responsive styling lives in `styles.css`.
