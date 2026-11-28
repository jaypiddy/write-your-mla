# Write Your MLA

A one-page site that helps people in British Columbia find their MLA and email them from their own email account.

Independent tool. Not run by or affiliated with the Legislative Assembly of British Columbia.

## How it works

- `index.html` is the whole site: page, styles and script.
- `mla-data.js` is a saved copy of the MLA list (ridings, communities, MLA emails, constituency offices).
- On every page load the site re-checks the list against the Legislative Assembly's public data service and falls back to the saved copy if that fails.
- Postal code searches use the Assembly's lookup service. Nothing a visitor writes is stored or sent anywhere by this site.

## Refreshing the saved MLA list

```bash
./refresh-data.sh
```

Run it after an election or by-election, then commit the updated `mla-data.js`.

## Running locally

```bash
python3 -m http.server 8765
```

Then open http://localhost:8765.

## Hosting

Static files only. No build step.
