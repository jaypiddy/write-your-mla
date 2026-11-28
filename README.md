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

## Build one for your jurisdiction

This was made so people elsewhere can do the same for their own representatives. To adapt it:

1. Replace the data. `mla-data.js` and the queries in `index.html` and `refresh-data.sh` are specific to BC's Legislative Assembly. You need a list of districts, the places in each, and each representative's public email. A postal-code lookup is optional.
2. Rewrite the words for your place: the headline, the "MLA" wording, the disclaimer and the privacy note.
3. Make it clear the site is independent and not run by the government body it points to.

## Licence

- Code: [MIT](LICENSE). Use it, change it, ship it.
- Words and visual design: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Reuse and adapt with credit to POWER SHIFTER Digital.
- The MLA and riding data belongs to the Legislative Assembly of British Columbia and is not covered by these licences.
- The typefaces (Anton, Archivo) are loaded from Google Fonts under the SIL Open Font License.

Made with love by the pro-democracy agency [POWER SHIFTER Digital](https://powershifter.com).

## Live site

https://mailmymla.org
